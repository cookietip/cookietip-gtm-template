import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {test} from 'node:test';

const template = readFileSync(new URL('../template.tpl', import.meta.url), 'utf8');

function section(name) {
  const content = template.split('___' + name + '___\n')[1];
  assert.ok(content, 'Missing template section ' + name);
  return content.split(/^___[A-Z_]+___$/m)[0].trim();
}

const runTemplate = new Function('require', 'data', section('SANDBOXED_JS_FOR_WEB_TEMPLATE'));
const [scenarioList, setup] = section('TESTS').split('\nsetup: |-\n');
const scenarios = scenarioList.split(/^- name: /m).slice(1);
assert.ok(setup && scenarios.length, 'Expected GTM scenarios and setup');

function sandboxApis() {
  return new Map([
    ['decodeUriComponent', (value) => {
      try {
        return decodeURIComponent(value);
      } catch {
        return undefined;
      }
    }],
    ['encodeUri', encodeURI],
    ['encodeUriComponent', encodeURIComponent],
    ['getType', (value) => Array.isArray(value) ? 'array' : (value === null ? 'null' : typeof value)],
    ['JSON', JSON],
    ['makeNumber', Number],
    ['makeString', String],
  ]);
}

// Run the same scenarios as GTM with local mocks for its sandbox APIs.
for (const scenario of scenarios) {
  const [name, code] = scenario.split('\n  code: |-\n');
  assert.ok(code, 'Expected a code block for ' + name);
  test(name, () => {
    const apis = sandboxApis();
    function requireApi(api) {
      assert.ok(apis.has(api), 'Unexpected GTM API ' + api);
      return apis.get(api);
    }

    function mock(name, value) {
      apis.set(name, typeof value === 'function' ? value : () => value);
    }

    const mockObject = (name, value) => apis.set(name, value);
    const runCode = (data) => runTemplate(requireApi, {
      gtmOnSuccess() {},
      gtmOnFailure: () => assert.fail('Unexpected tag failure'),
      ...data,
    });
    const assertThat = (actual) => ({isEqualTo: (expected) => assert.deepEqual(actual, expected)});
    new Function('require', 'mock', 'mockObject', 'runCode', 'assertThat', setup + '\n' + code)(
      requireApi, mock, mockObject, runCode, assertThat,
    );
  });
}

for (const failingApi of ['getQueryParameters', 'getCookieValues', 'localStorage', 'updateConsentState']) {
  test('The CMP still loads when early restoration fails in ' + failingApi, async () => {
    const calls = [];
    const apis = sandboxApis();
    const fault = new Error(failingApi + ' failed');
    const fail = () => { throw fault; };
    apis.set('queryPermission', () => true);
    apis.set('gtagSet', () => {});
    apis.set('setDefaultConsentState', () => calls.push('default'));
    apis.set('injectScript', (url, onSuccess) => {
      assert.equal(url, 'https://cookietip.com/js/site-token/cookies.js?gtm=1');
      calls.push('inject');
      queueMicrotask(onSuccess);
    });
    apis.set('getQueryParameters', () => undefined);
    apis.set('getCookieValues', () => [encodeURIComponent('consent:yes,analytics:yes')]);
    apis.set('localStorage', {getItem: () => null});
    apis.set('getTimestampMillis', Date.now);
    apis.set(failingApi, failingApi === 'localStorage' ? {getItem: fail} : fail);

    assert.throws(() => runTemplate((name) => apis.get(name), {
      websiteToken: 'site-token',
      gtmOnSuccess: () => calls.push('success'),
      gtmOnFailure: () => assert.fail('Unexpected script load failure'),
    }), (error) => error === fault);
    assert.deepEqual(calls, ['default', 'inject']);
    await Promise.resolve();
    assert.deepEqual(calls, ['default', 'inject', 'success']);
  });
}

test('Template manifest scopes both consent reads to the shared key', () => {
  JSON.parse(section('INFO'));
  JSON.parse(section('VENDOR_DETAILS'));
  const permissions = JSON.parse(section('WEB_PERMISSIONS'));
  const params = (id) => permissions.find(({instance}) => instance.key.publicId === id).instance.param;
  assert.deepEqual(params('get_cookies').map(({key, value}) => [key, value.string ?? value.listItem.map((item) => item.string)]), [
    ['cookieAccess', 'specific'],
    ['cookieNames', ['cookietip-consent']],
  ]);
  const [storageKeys] = params('access_local_storage');
  assert.equal(storageKeys.key, 'keys');
  assert.equal(storageKeys.value.listItem.length, 1);
  const [key] = storageKeys.value.listItem;
  assert.deepEqual(key.mapKey.map(({string}) => string), ['key', 'read', 'write']);
  assert.deepEqual(key.mapValue.map((value) => value.string ?? value.boolean), ['cookietip-consent', true, false]);
  assert.deepEqual(params('get_url').map(({key, value}) => [
    key, value.string ?? value.boolean ?? value.listItem.map((item) => item.string),
  ]), [
    ['urlParts', 'specific'],
    ['query', true],
    ['queriesAllowed', 'specific'],
    ['queryKeys', ['display_tip_cookies']],
  ]);
});

test('Classification fields use the inputs and category values accepted by the tag', () => {
  const parameters = JSON.parse(section('TEMPLATE_PARAMETERS'));
  const {subParams} = parameters.find(({name}) => name === 'cookieClassification');
  const [table, necessaryCookies, necessaryStorage] = subParams;
  assert.equal(table.name, 'cookieCategories');
  assert.equal(table.type, 'PARAM_TABLE');
  const [nameColumn, categoryColumn] = table.paramTableColumns;
  assert.equal(nameColumn.param.name, 'cookieName');
  assert.equal(categoryColumn.param.name, 'category');
  assert.deepEqual(categoryColumn.param.selectItems.map(({value}) => value), [
    'necessary', 'functional', 'analytics', 'performance', 'advertisement',
  ]);
  assert.equal(necessaryCookies.name, 'necessaryCookies');
  assert.equal(necessaryStorage.name, 'necessaryStorage');
});
