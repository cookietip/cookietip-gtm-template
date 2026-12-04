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
const updateConsentState = require("updateConsentState");
const getCookieValues = require("getCookieValues");
const localStorage = require("localStorage");
const getTimestampMillis = require("getTimestampMillis");
const encodeUri = require("encodeUri");
const encodeUriComponent = require("encodeUriComponent");
const makeNumber = require("makeNumber");
const makeString = require("makeString");
const gtagSet = require("gtagSet");

const consentKey = "cookietip-consent";
const consentFields = ["consent", "decision_version", "tcf_storage", "advertisement",
  "analytics", "functional", "performance"];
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
    if (parts.length !== 2) return;
    const key = parts[0].trim();
    if (consentFields.indexOf(key) === -1) return;
    const flag = parts[1].trim();
    consent[key] = flag === "yes" ? true : (flag === "no" ? false : flag);
  });
  return consent.consent === true ? consent : null;
}

function decisionVersion(consent, latest) {
  const version = makeNumber(consent.decision_version);
  return version >= 0 && version <= 9007199254740991 && version <= latest && version % 1 === 0
    ? version : 0;
}

function restoreConsent() {
  let cookie = null;
  if (queryPermission("get_cookies", consentKey)) {
    const values = getCookieValues(consentKey, true);
    if (values) cookie = parseConsent(values[0]);
  }
  let stored = null;
  if (localStorage && queryPermission("access_local_storage", "read", consentKey)) {
    stored = parseConsent(localStorage.getItem(consentKey));
  }

  // Match cookies.js for the shared records. The cookie wins ties, including legacy records.
  const latest = getTimestampMillis() + 60000;
  const consent = stored && (!cookie || decisionVersion(stored, latest) > decisionVersion(cookie, latest))
    ? stored : cookie;
  if (!consent) return;

  const storageAllowed = consent.tcf_storage === undefined || consent.tcf_storage === true;
  const advertisement = consent.advertisement === true;
  updateConsentState({
    ad_storage: consentState(advertisement && storageAllowed),
    ad_user_data: consentState(advertisement),
    ad_personalization: consentState(advertisement),
    analytics_storage: consentState(consent.analytics === true && storageAllowed),
    functionality_storage: consentState(consent.functional === true && storageAllowed),
    personalization_storage: consentState(consent.performance === true && storageAllowed),
    security_storage: "granted",
  });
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

// Returning visitors: apply the stored choice right after the defaults. Later choices
// arrive as gtag('consent', 'update') commands pushed by cookies.js itself.
restoreConsent();

// gtm=1 tells cookies.js that this tag already set the consent defaults, so it does
// not push a second, late gtag('consent', 'default') after Consent Initialization.
// country=XX passes the visitor's country and language=xx the banner language from the
// publisher; cookies.js ignores invalid values.
let scriptURL = "https://cookietip.com/js/" + encodeUri(data.websiteToken + "/cookies.js") + "?gtm=1";
const countryCode = data.countryCode ? makeString(data.countryCode).trim().toUpperCase() : "";
if (countryCode.length === 2) scriptURL += "&country=" + encodeUriComponent(countryCode);
const languageCode = data.languageCode ? makeString(data.languageCode).trim() : "";
if (languageCode.length >= 2) scriptURL += "&language=" + encodeUriComponent(languageCode);
if (!queryPermission("inject_script", scriptURL)) return data.gtmOnFailure();
injectScript(scriptURL, data.gtmOnSuccess, data.gtmOnFailure);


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

    assertThat(calls).isEqualTo(['default', 'inject', 'success']);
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

    assertThat(calls).isEqualTo(['default', 'update', 'inject', 'success']);
    assertThat(update).isEqualTo({
      ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied',
      analytics_storage: 'denied', functionality_storage: 'denied',
      personalization_storage: 'denied', security_storage: 'granted'
    });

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
    stored = 'consent:yes,analytics:yes,decision_version:1060000';
    runCode({websiteToken: 'site-token'});

    assertThat(update.analytics_storage).isEqualTo('granted');

- name: Both stores require the consent marker
  code: |-
    cookie = 'analytics:yes,decision_version:100';
    stored = 'consent:no,advertisement:yes,decision_version:101';
    runCode({websiteToken: 'site-token'});

    assertThat(calls).isEqualTo(['default', 'inject', 'success']);

- name: A malformed cookie leaves a valid local choice in control
  code: |-
    cookie = 'consent:yes:extra,analytics:yes,decision_version:1000';
    stored = 'consent:yes,analytics:no,performance:yes,decision_version:100';
    runCode({websiteToken: 'site-token'});

    assertThat(update.analytics_storage).isEqualTo('denied');
    assertThat(update.personalization_storage).isEqualTo('granted');

- name: Local choice can restore when cookie access is denied
  code: |-
    allowCookie = false;
    stored = 'consent:yes,functional:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(cookieReads).isEqualTo([]);
    assertThat(storageReads).isEqualTo(['cookietip-consent']);
    assertThat(update.functionality_storage).isEqualTo('granted');

- name: Cookie choice can restore when local storage access is denied
  code: |-
    allowStorage = false;
    cookie = 'consent:yes,advertisement:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(cookieReads).isEqualTo([['cookietip-consent', true]]);
    assertThat(storageReads).isEqualTo([]);
    assertThat(update.ad_storage).isEqualTo('granted');

- name: Explicit TCF denial masks storage while preserving advertising choices
  code: |-
    stored = 'consent:yes,tcf_storage:no,advertisement:yes,analytics:yes,functional:yes,performance:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(update).isEqualTo({
      ad_storage: 'denied', ad_user_data: 'granted', ad_personalization: 'granted',
      analytics_storage: 'denied', functionality_storage: 'denied',
      personalization_storage: 'denied', security_storage: 'granted'
    });

- name: TCF grant permits storage for categories the visitor granted
  code: |-
    stored = 'consent:yes,tcf_storage:yes,advertisement:no,analytics:yes,functional:no,performance:yes';
    runCode({websiteToken: 'site-token'});

    assertThat(update).isEqualTo({
      ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied',
      analytics_storage: 'granted', functionality_storage: 'denied',
      personalization_storage: 'granted', security_storage: 'granted'
    });

setup: |-
  let cookie;
  let stored;
  let allowCookie = true;
  let allowStorage = true;
  let defaults;
  let update;
  let scriptUrl;
  const calls = [];
  const cookieReads = [];
  const storageReads = [];

  mock('getTimestampMillis', 1000000);
  mock('getCookieValues', function(key, decode) {
    cookieReads.push([key, decode]);
    return cookie ? [cookie] : [];
  });
  mockObject('localStorage', {
    getItem: function(key) {
      storageReads.push(key);
      return stored || null;
    }
  });
  mock('queryPermission', function(permission, access, key) {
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
  mock('injectScript', function(url, onSuccess) {
    calls.push('inject');
    scriptUrl = url;
    onSuccess();
    calls.push('success');
  });


___NOTES___

Created on 05/03/2026
