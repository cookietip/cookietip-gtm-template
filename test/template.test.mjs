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

// Run the same scenarios as GTM with local mocks for its sandbox APIs.
for (const scenario of scenarios) {
  const [name, code] = scenario.split('\n  code: |-\n');
  assert.ok(code, 'Expected a code block for ' + name);
  test(name, () => {
    const apis = new Map([
      ['encodeUri', encodeURI],
      ['encodeUriComponent', encodeURIComponent],
      ['makeNumber', Number],
      ['makeString', String],
    ]);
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
    new Function('mock', 'mockObject', 'runCode', 'assertThat', setup + '\n' + code)(
      mock, mockObject, runCode, assertThat,
    );
  });
}

test('Template manifest scopes both consent reads to the shared key', () => {
  JSON.parse(section('INFO'));
  JSON.parse(section('VENDOR_DETAILS'));
  JSON.parse(section('TEMPLATE_PARAMETERS'));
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
});
