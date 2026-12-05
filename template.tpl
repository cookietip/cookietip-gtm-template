___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "CookieTip CMP",
  "categories": [
    "TAG_MANAGEMENT",
    "PERSONALIZATION"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "CookieTip"
  },
  "description": "CookieTip CMP makes your website compliant with GDPR, ePrivacy, CCPA, LGPD and more. Supports 16 privacy regulations across 79+ countries. Visit cookietip.com to learn more.",
  "containerContexts": [
    "WEB"
  ]
}

___VENDOR_DETAILS___
{
  "preview": [],
  "vendorName": "CookieTip",
  "description": "<p><b>CookieTip</b> is a cookie consent management platform that helps websites comply with global data privacy laws including the <b>GDPR</b>, <b>CCPA/CPRA</b>, and <b>LGPD</b>.</p>",
  "homepageUrl": "https://cookietip.com",
  "termsAndConditionsUrl": "https://cookietip.com/terms",
  "freeTier": "Free plan available (25,000 pageviews/month, 1 website)",
  "price": "<p><b>Free</b> plan available.</p><p>Premium plan: <b>Go: $9/month</b> with 200,000 pageviews, unlimited websites, advanced customization, geo-targeting, and priority support.</p>",
  "countries": "No limitations",
  "languages": [
    "en",
    "pl"
  ],
  "platforms": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "websiteToken",
    "displayName": "Website Token",
    "simpleValueType": true,
    "help": "Log in to your CookieTip account at <a href=\"https://cookietip.com/panel\">cookietip.com/panel</a> > Copy your <b>website token</b> from the installation code (e.g. src=\"https://cookietip.com/js/<b>your_token</b>/cookies.js\").",
    "notSetText": "This field is required.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ],
    "valueHint": "Your website token"
  },
  {
    "type": "TEXT",
    "name": "countryCode",
    "displayName": "Visitor Country (optional)",
    "simpleValueType": true,
    "help": "The visitor's two-letter ISO country code (e.g. DE), usually a variable filled from your server or CDN. CookieTip then applies that country's regulation instead of detecting the country from the IP address. Leave empty to keep IP detection; invalid values are ignored.",
    "valueHint": "e.g. {{Visitor Country}}"
  },
  {
    "type": "TEXT",
    "name": "languageCode",
    "displayName": "Visitor Language (optional)",
    "simpleValueType": true,
    "help": "The language to show the consent banner in, as a language code (e.g. de or de-AT), usually your page's language. CookieTip then shows the banner in that language when it has copy for it, before the visitor's browser languages and the country's language. Leave empty to keep the automatic choice; unsupported or invalid values are ignored.",
    "valueHint": "e.g. {{Page Language}}"
  },
  {
    "type": "GROUP",
    "name": "group1",
    "displayName": "Default Consent Settings",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "PARAM_TABLE",
        "name": "regionSettings",
        "paramTableColumns": [
          {
            "param": {
              "type": "SELECT",
              "name": "analytics_storage",
              "defaultValue": "denied",
              "displayName": "Analytics Storage",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "ad_storage",
              "defaultValue": "denied",
              "displayName": "Ad Storage",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "functionality_storage",
              "defaultValue": "denied",
              "displayName": "Functionality Storage",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "personalization_storage",
              "defaultValue": "denied",
              "displayName": "Personalization Storage",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "security_storage",
              "defaultValue": "granted",
              "displayName": "Security Storage",
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true,
              "macrosInSelect": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "ad_user_data",
              "defaultValue": "denied",
              "displayName": "Ad User Data",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "ad_personalization",
              "defaultValue": "denied",
              "displayName": "Ad Personalization",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "granted",
                  "displayValue": "Granted"
                },
                {
                  "value": "denied",
                  "displayValue": "Denied"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "TEXT",
              "name": "regions",
              "displayName": "Regions",
              "simpleValueType": true,
              "defaultValue": "All",
              "help": "Specify a comma-separated list of <a href=\"https://en.wikipedia.org/wiki/ISO_3166-2\">regions</a> for which you want to apply this setting. If you specify All, the setting will be applied to all users."
            },
            "isUnique": false
          }
        ],
        "newRowButtonText": "Add Setting",
        "help": "By default every consent type except Security Storage is denied until the visitor makes a choice. Leave the table empty to keep that default for all regions, or add rows to override it for specific regions."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "cookieClassification",
    "displayName": "Cookie Classification (optional)",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "PARAM_TABLE",
        "name": "cookieCategories",
        "paramTableColumns": [
          {
            "param": {
              "type": "TEXT",
              "name": "cookieName",
              "displayName": "Cookie Name or Prefix",
              "simpleValueType": true,
              "valueValidators": [{"type": "NON_EMPTY"}],
              "valueHint": "e.g. site_preferences or visit_*"
            },
            "isUnique": false
          },
          {
            "param": {
              "type": "SELECT",
              "name": "category",
              "displayName": "Category",
              "simpleValueType": true,
              "selectItems": [
                {"value": "necessary", "displayValue": "Necessary"},
                {"value": "functional", "displayValue": "Functional"},
                {"value": "analytics", "displayValue": "Analytics"},
                {"value": "performance", "displayValue": "Performance"},
                {"value": "advertisement", "displayValue": "Advertisement"}
              ]
            },
            "isUnique": false
          }
        ],
        "newRowButtonText": "Add Cookie",
        "help": "Assign categories to up to 100 distinct exact names or prefixes. A prefix ends in * and has at least three characters before it, for example visit_*. Each entry can be up to 255 characters including *. Exact names take precedence, then the longest matching prefix. Use one category per name or prefix."
      },
      {
        "type": "TEXT",
        "name": "necessaryCookies",
        "displayName": "Necessary Cookies",
        "simpleValueType": true,
        "help": "Comma-separated necessary cookie names. Use exact names or prefixes ending in * with at least three characters before the *. A matching category table entry takes precedence."
      },
      {
        "type": "TEXT",
        "name": "necessaryStorage",
        "displayName": "Necessary Storage",
        "simpleValueType": true,
        "help": "Comma-separated necessary local storage keys. Use exact keys or prefixes ending in * with at least three characters before the *."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "otherSettings",
    "displayName": "Other Settings",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "TEXT",
        "name": "waitForTime",
        "displayName": "Wait for update",
        "simpleValueType": true,
        "help": "Set the number of milliseconds to wait before firing tags waiting for consent.",
        "valueValidators": [
          {
            "type": "POSITIVE_NUMBER",
            "enablingConditions": []
          },
          {
            "type": "NON_EMPTY"
          }
        ],
        "defaultValue": 2000,
        "valueUnit": "milliseconds"
      },
      {
        "type": "CHECKBOX",
        "name": "urlPassThrough",
        "checkboxText": "Pass ad click information through URLs",
        "simpleValueType": true,
        "help": "Check this option if you would like internal links to include advertising identifiers (such as gclid, dclid, gclsrc, and _gl) in their URLs while waiting for consent to be granted."
      },
      {
        "type": "CHECKBOX",
        "name": "adsRedaction",
        "checkboxText": "Redact ads data",
        "simpleValueType": true,
        "help": "When this option is checked and the default consent state of \"Advertisement Cookies\" is disabled, Google's advertising tags will remove all advertising identifiers from the requests, and route the traffic through domains that do not use cookies."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const injectScript = require("injectScript");
const queryPermission = require("queryPermission");
const setDefaultConsentState = require("setDefaultConsentState");
const encodeUri = require("encodeUri");
const encodeUriComponent = require("encodeUriComponent");
const makeString = require("makeString");
const getType = require("getType");
const JSON = require("JSON");
const gtagSet = require("gtagSet");

const consentKey = "cookietip-consent";
const consentFields = ["consent", "decision_version", "advertisement",
  "analytics", "functional", "performance"];
const optionalConsentFields = ["expires_at", "google_signals", "tcf_storage"];
const googleSignalTypes = ["ad_storage", "ad_user_data", "ad_personalization", "analytics_storage",
  "functionality_storage", "personalization_storage"];
const maxSafeInteger = 9007199254740991;
const regionSettings = data.regionSettings || [];
const waitForTime = data.waitForTime;
let setDefaultSetting = true;

function consentState(granted) {
  return granted ? "granted" : "denied";
}

function parseConsent(value) {
  if (typeof value !== "string") return null;

  const consent = {};
  value.split(",").forEach(function (pair) {
    const parts = pair.split(":");
    const key = parts[0].trim();
    if (optionalConsentFields.indexOf(key) !== -1) {
      const field = parts.length === 2 && consent[key] === undefined ? parts[1].trim() : null;
      consent[key] = key === "tcf_storage" ? field === "yes" : field;
      return;
    }
    if (parts.length !== 2 || consentFields.indexOf(key) === -1) return;
    const flag = parts[1].trim();
    consent[key] = flag === "yes" ? true : (flag === "no" ? false : flag);
  });
  return consent.consent === true ? consent : null;
}

function decisionVersion(consent, latest) {
  const makeNumber = require("makeNumber");
  const version = makeNumber(consent.decision_version);
  return version >= 0 && version <= maxSafeInteger && version <= latest && version % 1 === 0
    ? version : 0;
}

function hasLiveExpiry(consent, now) {
  const value = consent.expires_at;
  if (value === undefined) return true;
  if (typeof value !== "string" || !value.length) return false;
  for (let i = 0; i < value.length; i++) {
    if ("0123456789".indexOf(value.charAt(i)) === -1) return false;
  }
  const makeNumber = require("makeNumber");
  const expiry = makeNumber(value);
  return expiry > 0 && expiry <= maxSafeInteger && expiry > now;
}

function googleSignals(consent) {
  const encoded = consent.google_signals;
  if (encoded === undefined && consent.tcf_storage === undefined) {
    const advertisement = consent.advertisement === true;
    return [advertisement, advertisement, advertisement, consent.analytics === true,
      consent.functional === true, consent.performance === true];
  }

  const denied = [false, false, false, false, false, false];
  if (typeof encoded !== "string" || encoded.length !== googleSignalTypes.length) return denied;
  const bits = encoded.split("");
  if (bits.some(function (bit) { return bit !== "0" && bit !== "1"; })) return denied;
  const storageAllowed = consent.tcf_storage !== false;
  return bits.map(function (bit, index) {
    return bit === "1" && (storageAllowed || index === 1 || index === 2);
  });
}

function restoreConsent() {
  let cookie = null;
  if (queryPermission("get_cookies", consentKey)) {
    const getCookieValues = require("getCookieValues");
    const values = getCookieValues(consentKey, false);
    if (values && values[0]) {
      const decodeUriComponent = require("decodeUriComponent");
      cookie = parseConsent(decodeUriComponent(values[0]));
    }
  }
  let stored = null;
  if (queryPermission("access_local_storage", "read", consentKey)) {
    const localStorage = require("localStorage");
    if (localStorage) stored = parseConsent(localStorage.getItem(consentKey));
  }

  // Match cookies.js for the shared records. Inspect expiry after ranking to
  // avoid restoring an older grant when a newer decision is no longer valid.
  const getTimestampMillis = require("getTimestampMillis");
  const now = getTimestampMillis();
  const latest = now + 60000;
  const cookieVersion = cookie ? decisionVersion(cookie, latest) : -1;
  const storedVersion = stored ? decisionVersion(stored, latest) : -1;
  const useCookie = cookieVersion >= storedVersion;
  const consent = useCookie ? cookie : stored;
  if (!consent || !hasLiveExpiry(consent, now)) return;
  if (useCookie && stored && storedVersion === cookieVersion && !hasLiveExpiry(stored, now)) return;

  const restrictToCookie = !useCookie && consent.expires_at === undefined;
  if (restrictToCookie && (!cookie || !hasLiveExpiry(cookie, now))) return;

  const signals = googleSignals(consent);
  const cookieSignals = restrictToCookie ? googleSignals(cookie) : null;
  const update = {security_storage: "granted"};
  googleSignalTypes.forEach(function (type, index) {
    update[type] = consentState(signals[index] && (!cookieSignals || cookieSignals[index]));
  });
  const updateConsentState = require("updateConsentState");
  updateConsentState(update);
}

function cookiePatternName(row) {
  return getType(row) === "object" && typeof row.cookieName === "string" ? row.cookieName.trim() : "";
}

function validCookiePattern(name) {
  if (!name.length || name.length > 255) return false;
  const isPrefix = name.charAt(name.length - 1) === "*";
  const tokenLength = isPrefix ? name.length - 1 : name.length;
  if (isPrefix && tokenLength < 3) return false;
  const tokenCharacters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!#$%&'+-.^`_|~";
  for (let i = 0; i < tokenLength; i++) {
    if (tokenCharacters.indexOf(name.charAt(i)) === -1) return false;
  }
  const reserved = [consentKey, "euconsent-v2", "addtl_consent", "__tc_domain_test"];
  return reserved.indexOf(name) === -1 && name.indexOf("cookie_consent_") !== 0;
}

function isKnownTracker(name) {
  // Match cookies.js's NEVER_NECESSARY policy in the GTM sandbox, which lacks regular expressions.
  const names = ["_ga", "_gid", "_gat", "_fbp", "_fbc", "_ttp", "_clck", "_clsk",
    "cto_bundle", "FPID", "FPLC", "FPGSID", "IDE", "NID", "CLID", "MUID"];
  const prefixes = ["_ga_", "_gat_", "_gac_", "_gcl_", "_tt_", "_uet", "_hj", "_pin_", "_scid",
    "_sctr", "ph_", "mp_", "AMP_", "ajs_"];
  return names.indexOf(name) !== -1 || prefixes.some(function (prefix) {
    return name.indexOf(prefix) === 0;
  }) || (name.length === 6 && name.indexOf("__utm") === 0
    && "abcdefghijklmnopqrstuvwxyz".indexOf(name.charAt(5)) !== -1);
}

function encodedCookieCategories(rows) {
  if (getType(rows) !== "array" || !rows.length) return "";
  const categories = ["necessary", "functional", "analytics", "performance", "advertisement"];
  const names = [];
  // JSON parsing creates an own property for this valid cookie name even on ordinary objects.
  const hasProtoName = rows.some(function (row) { return cookiePatternName(row) === "__proto__"; });
  const map = hasProtoName ? JSON.parse('{"__proto__":null}') : {};
  for (let i = 0; i < rows.length; i++) {
    const row = rows[i];
    const name = cookiePatternName(row);
    if (!validCookiePattern(name)
      || categories.indexOf(row.category) === -1
      || (row.category === "necessary" && isKnownTracker(name))) return "";
    if (names.indexOf(name) === -1) {
      if (names.length === 100) return "";
      names.push(name);
      map[name] = row.category;
    } else if (map[name] !== row.category) {
      return "";
    }
  }
  const encoded = encodeUriComponent(JSON.stringify(map));
  if (!encoded) return "";
  // HTTPS script URLs percent-encode apostrophes in the query.
  const urlLength = encoded.split("'").join("%27").length;
  return urlLength <= 8192 ? encoded : "";
}

gtagSet({
  url_passthrough: !!data.urlPassThrough,
  ads_data_redaction: !!data.adsRedaction,
});

regionSettings.forEach(function (regionSetting) {
  const consentRegionData = {
    ad_storage: regionSetting.ad_storage,
    ad_user_data: regionSetting.ad_user_data,
    ad_personalization: regionSetting.ad_personalization,
    analytics_storage: regionSetting.analytics_storage,
    functionality_storage: regionSetting.functionality_storage,
    personalization_storage: regionSetting.personalization_storage,
    security_storage: regionSetting.security_storage,
  };
  const regions = regionSetting.regions
    .split(",")
    .map(function (r) { return r.trim(); })
    .filter(function (r) { return r; });
  if (regions.length > 0 && regions[0].toLowerCase() !== "all")
    consentRegionData.region = regions;
  else setDefaultSetting = false;
  if (waitForTime > 0) consentRegionData.wait_for_update = waitForTime;
  setDefaultConsentState(consentRegionData);
});

if (setDefaultSetting) {
  const defaults = {
    ad_storage: "denied",
    ad_user_data: "denied",
    ad_personalization: "denied",
    analytics_storage: "denied",
    functionality_storage: "denied",
    personalization_storage: "denied",
    security_storage: "granted",
  };
  if (waitForTime > 0) defaults.wait_for_update = waitForTime;
  setDefaultConsentState(defaults);
}

// gtm=1 tells cookies.js that this tag already set the consent defaults, so it does
// not push a second, late gtag('consent', 'default') after Consent Initialization.
// country=XX passes the visitor's country and language=xx the banner language from the
// publisher; cookies.js ignores invalid values.
let scriptURL = "https://cookietip.com/js/" + encodeUri(data.websiteToken + "/cookies.js") + "?gtm=1";
const countryCode = data.countryCode ? makeString(data.countryCode).trim().toUpperCase() : "";
if (countryCode.length === 2) scriptURL += "&country=" + encodeUriComponent(countryCode);
const languageCode = data.languageCode ? makeString(data.languageCode).trim() : "";
if (languageCode.length >= 2) scriptURL += "&language=" + encodeUriComponent(languageCode);
const cookieCategories = encodedCookieCategories(data.cookieCategories);
if (cookieCategories) scriptURL += "&cookie_categories=" + cookieCategories;
if (data.necessaryCookies) scriptURL += "&necessary_cookies=" + encodeUriComponent(makeString(data.necessaryCookies));
if (data.necessaryStorage) scriptURL += "&necessary_storage=" + encodeUriComponent(makeString(data.necessaryStorage));
if (!queryPermission("inject_script", scriptURL)) return data.gtmOnFailure();
injectScript(scriptURL, data.gtmOnSuccess, data.gtmOnFailure);

// Queue the asynchronous load first so a restore error cannot prevent it. The restore
// still runs synchronously, before cookies.js executes.
const previewQueryKey = "display_tip_cookies";
if (queryPermission("get_url", "query", previewQueryKey)) {
  const getQueryParameters = require("getQueryParameters");
  if (getQueryParameters && getQueryParameters(previewQueryKey) !== "1") restoreConsent();
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cookietip.com/js/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functional_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "wait_for_update"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "write_data_layer",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "ads_data_redaction"
              },
              {
                "type": 1,
                "string": "url_passthrough"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "cookieNames",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "cookietip-consent"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_url",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urlParts",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "query",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "queriesAllowed",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "queryKeys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "display_tip_cookies"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_local_storage",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "cookietip-consent"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: First visit keeps defaults and loads the runtime
  code: |-
    runCode({websiteToken: 'site-token', waitForTime: 500});

    assertThat(calls).isEqualTo(['default', 'inject']);
    assertThat(defaults).isEqualTo({
      ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied',
      analytics_storage: 'denied', functionality_storage: 'denied',
      personalization_storage: 'denied', security_storage: 'granted', wait_for_update: 500
    });
    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1');

- name: Newer local rejection supersedes an older cookie grant
  code: |-
    cookie = 'consent:yes,analytics:yes,advertisement:yes,decision_version:100';
    stored = 'consent:yes,decision_version:101';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject', 'update']);
    assertThat(update).isEqualTo({
      ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied',
      analytics_storage: 'denied', functionality_storage: 'denied',
      personalization_storage: 'denied', security_storage: 'granted'
    });

- name: Banner preview keeps defaults and skips stored consent
  code: |-
    preview = '1';
    cookie = 'consent:yes,analytics:yes';
    stored = 'consent:yes,advertisement:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject']);
    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1');
    assertThat(queryReads).isEqualTo(['display_tip_cookies']);
    assertThat(cookieReads).isEqualTo([]);
    assertThat(storageReads).isEqualTo([]);

- name: Other preview flag values allow restoration
  code: |-
    preview = '0';
    cookie = 'consent:yes,analytics:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject', 'update']);
    assertThat(update.analytics_storage).isEqualTo('granted');

- name: Denied preview query permission leaves early consent at the defaults
  code: |-
    allowPreviewQuery = false;
    cookie = 'consent:yes,analytics:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject']);
    assertThat(queryReads).isEqualTo([]);
    assertThat(cookieReads).isEqualTo([]);
    assertThat(storageReads).isEqualTo([]);

- name: Preview preserves the configured global defaults and wait time
  code: |-
    preview = '1';
    runCode({
      websiteToken: 'site-token',
      waitForTime: 450,
      regionSettings: [{
        regions: 'All', ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied',
        analytics_storage: 'granted', functionality_storage: 'granted',
        personalization_storage: 'denied', security_storage: 'granted'
      }]
    });

    assertThat(calls).isEqualTo(['default', 'inject']);
    assertThat(defaults.analytics_storage).isEqualTo('granted');
    assertThat(defaults.wait_for_update).isEqualTo(450);

- name: Newer cookie supersedes local storage
  code: |-
    cookie = 'consent:yes,analytics:no,decision_version:101';
    stored = 'consent:yes,analytics:yes,decision_version:100';
    runCode({websiteToken: 'site-token'});

    assertThat(update.analytics_storage).isEqualTo('denied');

- name: Cookie wins equal versions and legacy ties
  code: |-
    ['', ',decision_version:100'].forEach(function(version) {
      cookie = 'consent : yes,analytics: yes,necessary:no' + version;
      stored = 'consent:yes,analytics:no' + version;
      runCode({websiteToken: 'site-token'});

      assertThat(update.analytics_storage).isEqualTo('granted');
      assertThat(update.security_storage).isEqualTo('granted');
    });

- name: Invalid versions sort as zero
  code: |-
    ['-1', '1.5', '1060001', '9007199254740992', '200junk'].forEach(function(version) {
      cookie = 'consent:yes,analytics:yes,decision_version:' + version;
      stored = 'consent:yes,analytics:no,decision_version:1';
      runCode({websiteToken: 'site-token'});

      assertThat(update.analytics_storage).isEqualTo('denied');
    });

- name: Future clock skew up to one minute is accepted
  code: |-
    cookie = 'consent:yes,analytics:no,decision_version:1000000';
    stored = 'consent:yes,analytics:yes,decision_version:1060000,expires_at:2000000';
    runCode({websiteToken: 'site-token'});

    assertThat(update.analytics_storage).isEqualTo('granted');

- name: Both stores require the consent marker
  code: |-
    cookie = 'analytics:yes,decision_version:100';
    stored = 'consent:no,advertisement:yes,decision_version:101';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject']);

- name: A malformed cookie leaves a valid local choice in control
  code: |-
    cookie = 'consent:yes:extra,analytics:yes,decision_version:1000';
    stored = 'consent:yes,analytics:no,performance:yes,decision_version:100,expires_at:2000000';
    runCode({websiteToken: 'site-token'});

    assertThat(update.analytics_storage).isEqualTo('denied');
    assertThat(update.personalization_storage).isEqualTo('granted');

- name: Invalid percent encoding in the first cookie leaves storage in control
  code: |-
    rawCookie = 'consent%3Ayes%2Canalytics%3Ayes%ZZ';
    stored = 'consent:yes,performance:yes,expires_at:2000000';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject', 'update']);
    assertThat(update.analytics_storage).isEqualTo('denied');
    assertThat(update.personalization_storage).isEqualTo('granted');

- name: Local choice can restore when cookie access is denied
  code: |-
    allowCookie = false;
    stored = 'consent:yes,functional:yes,expires_at:2000000';
    runCode({websiteToken: 'site-token'});

    assertThat(cookieReads).isEqualTo([]);
    assertThat(storageReads).isEqualTo(['cookietip-consent']);
    assertThat(update.functionality_storage).isEqualTo('granted');

- name: Cookie choice can restore when local storage access is denied
  code: |-
    allowStorage = false;
    cookie = 'consent:yes,advertisement:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(cookieReads).isEqualTo([['cookietip-consent', false]]);
    assertThat(storageReads).isEqualTo([]);
    assertThat(update.ad_storage).isEqualTo('granted');

- name: Expiry at or before now blocks an older grant
  code: |-
    cookie = 'consent:yes,analytics:yes,decision_version:100,expires_at:2000000';
    ['999999', '1000000'].forEach(function(expiry) {
      stored = 'consent:yes,analytics:no,decision_version:101,expires_at:' + expiry;
      runCode({websiteToken: 'site-token'});

      assertThat(update).isEqualTo(undefined);
    });

- name: A malformed explicit expiry blocks an older grant
  code: |-
    cookie = 'consent:yes,analytics:yes,decision_version:100,expires_at:2000000';
    [
      'expires_at', 'expires_at:', 'expires_at:0', 'expires_at:-2000000', 'expires_at:+2000000',
      'expires_at:2e6', 'expires_at:2000000.1', 'expires_at:２００００００', 'expires_at:9007199254740992',
      'expires_at:2000000:extra', 'expires_at:2000000,expires_at:2000000'
    ].forEach(function(field) {
      stored = 'consent:yes,decision_version:101,' + field;
      runCode({websiteToken: 'site-token'});

      assertThat(update).isEqualTo(undefined);
    });

- name: Invalid expiry on an equal-version mirror blocks the cookie
  code: |-
    cookie = 'consent:yes,analytics:yes,decision_version:100,expires_at:2000000';
    stored = 'consent:yes,decision_version:100,expires_at:1000000';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject']);

- name: A newer live decision supersedes an expired record
  code: |-
    cookie = 'consent:yes,analytics:no,decision_version:100,expires_at:1000000';
    stored = 'consent:yes,analytics:yes,decision_version:101,expires_at:1000001';
    runCode({websiteToken: 'site-token'});

    assertThat(update.analytics_storage).isEqualTo('granted');

- name: Legacy storage alone cannot restore a choice
  code: |-
    ['', ',decision_version:101'].forEach(function(version) {
      stored = 'consent:yes,analytics:yes' + version;
      runCode({websiteToken: 'site-token'});

      assertThat(update).isEqualTo(undefined);
    });

- name: Newer undated storage cannot use an expired cookie as its grant basis
  code: |-
    cookie = 'consent:yes,analytics:yes,decision_version:100,expires_at:1000000';
    stored = 'consent:yes,analytics:yes,decision_version:101';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject']);

- name: Newer undated storage can restrict a legacy cookie without widening it
  code: |-
    cookie = 'consent:yes,analytics:yes,functional:yes,decision_version:100';
    stored = 'consent:yes,analytics:yes,advertisement:yes,decision_version:101';
    runCode({websiteToken: 'site-token'});

    assertSignals('000100');

- name: Restore decision-time TCF signals without deriving grants from coarse categories
  code: |-
    [
      ['yes', '100100'],
      ['no', '000000'],
      ['no', '001000'],
      ['yes', '110100']
    ].forEach(function(example) {
      update = undefined;
      stored = 'consent:yes,expires_at:2000000,functional:yes,performance:yes,advertisement:yes,tcf_storage:'
        + example[0] + ',google_signals:' + example[1];
      runCode({websiteToken: 'site-token'});

      assertSignals(example[1]);
    });

- name: Explicit TCF denial masks the four storage signals
  code: |-
    stored = 'consent:yes,tcf_storage:no,google_signals:111111,expires_at:2000000';
    runCode({websiteToken: 'site-token'});

    assertSignals('011000');

- name: Keep a TCF storage veto when newer undated storage disagrees
  code: |-
    cookie = 'consent:yes,tcf_storage:no,google_signals:111111,decision_version:100,expires_at:2000000';
    stored = 'consent:yes,tcf_storage:yes,google_signals:110111,decision_version:101';
    runCode({websiteToken: 'site-token'});

    assertSignals('010000');

- name: A legacy TCF cookie restores no Google grants from coarse categories
  code: |-
    ['yes', 'no'].forEach(function(storageFlag) {
      update = undefined;
      cookie = 'consent:yes,tcf_storage:' + storageFlag + ',analytics:yes,advertisement:yes,functional:yes,performance:yes';
      runCode({websiteToken: 'site-token'});

      assertSignals('000000');
    });

- name: Malformed signals deny all six signals even without a TCF marker
  code: |-
    [
      'google_signals', 'google_signals:', 'google_signals:11111', 'google_signals:1111111',
      'google_signals:111112', 'google_signals:111111:extra', 'google_signals:111111,google_signals:111111'
    ].forEach(function(field) {
      update = undefined;
      cookie = 'consent:yes,analytics:yes,advertisement:yes,' + field;
      runCode({websiteToken: 'site-token'});

      assertSignals('000000');
    });

- name: A malformed TCF storage flag is treated as an explicit denial
  code: |-
    ['tcf_storage', 'tcf_storage:other', 'tcf_storage:yes:extra', 'tcf_storage:yes,tcf_storage:yes'].forEach(function(field) {
      update = undefined;
      cookie = 'consent:yes,google_signals:111111,' + field;
      runCode({websiteToken: 'site-token'});

      assertSignals('011000');
    });

- name: Encode exact categories and legacy lists alongside visitor settings
  code: |-
    runCode({
      websiteToken: 'site-token',
      countryCode: ' de ',
      languageCode: ' de-AT ',
      cookieCategories: [
        {cookieName: 'prefs#x&y', category: 'functional'},
        {cookieName: '_ga', category: 'analytics'}
      ],
      necessaryCookies: 'prefs*, other',
      necessaryStorage: 'cart, account*'
    });

    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1&country=DE&language=de-AT'
      + '&cookie_categories=%7B%22prefs%23x%26y%22%3A%22functional%22%2C%22_ga%22%3A%22analytics%22%7D'
      + '&necessary_cookies=prefs*%2C%20other&necessary_storage=cart%2C%20account*');

- name: Encode cookie names that match object property names
  code: |-
    runCode({
      websiteToken: 'site-token',
      cookieCategories: [
        {cookieName: '__proto__', category: 'analytics'},
        {cookieName: 'constructor', category: 'functional'}
      ]
    });

    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1'
      + '&cookie_categories=%7B%22__proto__%22%3A%22analytics%22%2C%22constructor%22%3A%22functional%22%7D');

- name: Encode exact and prefix rules together for runtime matching
  code: |-
    runCode({
      websiteToken: 'site-token',
      cookieCategories: [
        {cookieName: ' visit_* ', category: 'analytics'},
        {cookieName: 'visit_special*', category: 'advertisement'},
        {cookieName: 'visit_special', category: 'functional'},
        {cookieName: '_ga*', category: 'necessary'},
        {cookieName: 'cookie_*', category: 'necessary'}
      ]
    });

    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1'
      + '&cookie_categories=%7B%22visit_*%22%3A%22analytics%22%2C%22visit_special*%22%3A%22advertisement%22'
      + '%2C%22visit_special%22%3A%22functional%22%2C%22_ga*%22%3A%22necessary%22%2C%22cookie_*%22%3A%22necessary%22%7D');

- name: Collapse identical rows but discard conflicting rows
  code: |-
    const rows = [
      {cookieName: 'visit_*', category: 'analytics'},
      {cookieName: ' visit_* ', category: 'analytics'}
    ];
    runCode({websiteToken: 'site-token', cookieCategories: rows});

    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1'
      + '&cookie_categories=%7B%22visit_*%22%3A%22analytics%22%7D');

    rows[1].category = 'necessary';
    runCode({websiteToken: 'site-token', cookieCategories: rows, necessaryCookies: 'cart'});

    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1&necessary_cookies=cart');

- name: Empty category table omits its query parameter
  code: |-
    runCode({websiteToken: 'site-token', cookieCategories: [], necessaryStorage: 'cart'});

    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1&necessary_storage=cart');

- name: Any invalid row drops the complete table and retains the legacy lists
  code: |-
    const invalidRows = [
      {cookieName: 'ab*', category: 'functional'},
      {cookieName: 'abc**', category: 'functional'},
      {cookieName: 'ab*cd', category: 'functional'},
      {cookieName: 'name=1', category: 'functional'},
      {cookieName: 'café', category: 'functional'},
      {cookieName: '', category: 'functional'},
      {cookieName: 'prefs', category: 'functional'},
      {cookieName: 'cookietip-consent', category: 'analytics'},
      {cookieName: 'euconsent-v2', category: 'analytics'},
      {cookieName: 'addtl_consent', category: 'analytics'},
      {cookieName: '__tc_domain_test', category: 'analytics'},
      {cookieName: 'cookie_consent_old', category: 'analytics'},
      {cookieName: 'cookie_consent_*', category: 'analytics'},
      {cookieName: '_ga', category: 'necessary'},
      {cookieName: '_ga_*', category: 'necessary'},
      {cookieName: '_scid_r', category: 'necessary'},
      {cookieName: '__utma', category: 'necessary'},
      {cookieName: 'unknown', category: 'bogus'}
    ];
    invalidRows.forEach(function(row) {
      runCode({
        websiteToken: 'site-token',
        cookieCategories: [{cookieName: 'prefs', category: 'necessary'}, row],
        necessaryCookies: 'cart'
      });

      assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1&necessary_cookies=cart');
    });

- name: Accept 100 distinct patterns and reject the entire table at 101
  code: |-
    const rows = [];
    for (let i = 0; i < 100; i++) rows.push({cookieName: 'cookie_' + i + '*', category: 'analytics'});
    rows.push({cookieName: 'cookie_99*', category: 'analytics'});

    runCode({websiteToken: 'site-token', cookieCategories: rows});
    assertThat(scriptUrl.indexOf('&cookie_categories=') > 0).isEqualTo(true);

    rows.push({cookieName: 'cookie_100', category: 'analytics'});
    runCode({websiteToken: 'site-token', cookieCategories: rows});
    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1');

- name: Accept 255 cookie name characters and reject 256
  code: |-
    let name = 'cookie';
    while (name.length < 255) name += 'x';
    runCode({websiteToken: 'site-token', cookieCategories: [{cookieName: name, category: 'functional'}]});
    assertThat(scriptUrl.indexOf('&cookie_categories=') > 0).isEqualTo(true);

    runCode({websiteToken: 'site-token', cookieCategories: [{cookieName: name + 'x', category: 'functional'}]});
    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1');

- name: Count the trailing wildcard as part of the 255 character limit
  code: |-
    let prefix = 'cookie';
    while (prefix.length < 254) prefix += 'x';
    runCode({websiteToken: 'site-token', cookieCategories: [{cookieName: prefix + '*', category: 'functional'}]});
    assertThat(scriptUrl.indexOf('&cookie_categories=') > 0).isEqualTo(true);

    runCode({websiteToken: 'site-token', cookieCategories: [{cookieName: prefix + 'x*', category: 'functional'}]});
    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1');

- name: Reject the entire table above 8192 encoded characters
  code: |-
    const rows = [];
    for (let i = 0; i < 29; i++) {
      let name = 'cookie_' + i;
      while (name.length < 255) name += 'x';
      rows.push({cookieName: name, category: 'analytics'});
    }
    rows[0].cookieName = '%%%%%' + rows[0].cookieName.slice(5);
    rows[0].category = 'functional';

    runCode({websiteToken: 'site-token', cookieCategories: rows});
    assertThat(scriptUrl.split('&cookie_categories=')[1].length).isEqualTo(8192);

    rows[0].cookieName = "''''''" + rows[0].cookieName.slice(6);
    runCode({websiteToken: 'site-token', cookieCategories: rows});
    assertThat(scriptUrl).isEqualTo('https://cookietip.com/js/site-token/cookies.js?gtm=1');

setup: |-
  const encodeUriComponent = require('encodeUriComponent');
  let preview;
  let allowPreviewQuery = true;
  let cookie;
  let rawCookie;
  let stored;
  let allowCookie = true;
  let allowStorage = true;
  let defaults;
  let update;
  let scriptUrl;
  const calls = [];
  const queryReads = [];
  const cookieReads = [];
  const storageReads = [];

  function assertSignals(bits) {
    const types = ['ad_storage', 'ad_user_data', 'ad_personalization', 'analytics_storage',
      'functionality_storage', 'personalization_storage'];
    const expected = {security_storage: 'granted'};
    types.forEach(function(type, index) {
      expected[type] = bits.charAt(index) === '1' ? 'granted' : 'denied';
    });
    assertThat(update).isEqualTo(expected);
  }

  mock('getTimestampMillis', 1000000);
  mock('getQueryParameters', function(key) {
    queryReads.push(key);
    return preview;
  });
  mock('getCookieValues', function(key, decode) {
    cookieReads.push([key, decode]);
    if (rawCookie) return [rawCookie];
    return cookie ? [encodeUriComponent(cookie)] : [];
  });
  mockObject('localStorage', {
    getItem: function(key) {
      storageReads.push(key);
      return stored || null;
    }
  });
  mock('queryPermission', function(permission, access, key) {
    if (permission === 'get_url') return allowPreviewQuery && access === 'query' && key === 'display_tip_cookies';
    if (permission === 'get_cookies') return allowCookie && access === 'cookietip-consent';
    if (permission === 'access_local_storage') return allowStorage && access === 'read' && key === 'cookietip-consent';
    return permission === 'inject_script';
  });
  mock('gtagSet', function() {});
  mock('setDefaultConsentState', function(value) {
    calls.push('default');
    defaults = value;
  });
  mock('updateConsentState', function(value) {
    calls.push('update');
    update = value;
  });
  mock('injectScript', function(url) {
    calls.push('inject');
    scriptUrl = url;
  });


___NOTES___

Created on 05/03/2026
