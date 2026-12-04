# CookieTip CMP - Google Tag Manager Template

Use [CookieTip](https://cookietip.com) with Google Tag Manager.

## Overview

This is a Google Tag Manager Community Template for integrating the CookieTip consent management platform. It supports Google Consent Mode v2 with the following consent categories:

- **Analytics Cookies** (`analytics_storage`)
- **Advertisement Cookies** (`ad_storage`, `ad_user_data`, `ad_personalization`)
- **Functional Cookies** (`functionality_storage`)
- **Performance Cookies** (`personalization_storage`)
- **Necessary Cookies** (`security_storage`)

## Features

- Google Consent Mode v2 support
- Region-specific default consent settings
- Early restoration of a returning visitor's saved consent
- Configurable wait time for consent updates
- Ad data redaction option
- URL passthrough for ad click information
- Optional visitor country from your own variable, used instead of IP geolocation
- Optional banner language from your own variable, used before the visitor's browser languages
- Optional classification for cookie names and prefixes, plus legacy lists for necessary cookies and storage keys

## Setup

1. Import this template into your GTM container
2. Create a new tag using the **CookieTip CMP** template
3. Enter your **Website Token** (found in your [CookieTip dashboard](https://cookietip.com/panel))
4. Optionally set **Visitor Country** to a variable holding the visitor's two-letter ISO country code (for example from your server or CDN); leave it empty to let CookieTip detect the country from the IP address
5. Optionally set **Visitor Language** to a variable holding the language code for the banner (for example `de` or `de-AT`, usually your page's language); leave it empty to let CookieTip pick the visitor's browser language, then the country's language
6. Optionally override the default consent settings per region (by default every consent type except Security Storage is denied until the visitor decides)
7. Set the tag to fire on **Consent Initialization - All Pages**

## Returning visitors

On Consent Initialization the tag sets the configured defaults and queues the
CookieTip script to load asynchronously. It then reads the shared
`cookietip-consent` cookie and local storage key before the script executes.
A saved choice must contain `consent:yes`. The higher `decision_version` wins, with the cookie
winning ties. Missing or invalid versions count as zero. If neither source has a
valid choice, the defaults stay in effect. The tag requests read-only local
storage access for the shared key. The CookieTip script handles older
token-specific records and later preference changes.

On pages with `?display_tip_cookies=1`, the tag keeps the configured defaults
and lets CookieTip run the banner preview. The tag requests access only to
that query parameter. If access is blocked, the CookieTip script handles
restoration itself.

A saved TCF storage denial denies ad, analytics, functionality and
personalization storage. The advertising category still controls
`ad_user_data` and `ad_personalization`. Security storage is granted on restore.

## Cookie classification

Under **Cookie Classification**, enter a cookie name or prefix and choose
**Necessary**, **Functional**, **Analytics**, **Performance**, or
**Advertisement**. A prefix ends with `*` after at least three characters,
like `visit_*`. For each cookie, the exact name wins, followed by the longest
matching prefix. The table supports up to 100 distinct entries, up to 255
characters each including the optional `*`. Names and literal prefixes use
ASCII cookie-token characters.

The tag sends the table as one URL-encoded `cookie_categories` JSON object,
for example `{"site_preferences":"functional","visit_*":"analytics"}`
before encoding. An invalid row, two categories for the same entry, or an
encoded value longer than 8192 characters discards the entire table. CookieTip
protects its internal names and checks actual tracker names before applying a
Necessary rule. For example, `_ga*` can match `_gateway`, while `_ga_123` is
protected from a Necessary assignment.

Enter comma-separated lists in **Necessary Cookies** and **Necessary Storage**
to pass `necessary_cookies` and `necessary_storage`. These lists accept exact
names and prefixes with a trailing `*` after at least three characters. A
matching category takes precedence over a legacy cookie exemption. A page
declaration in `window.__cookietipCookieCategories` takes precedence over the
full tag table, including when the page supplies an empty map. The global
accepts exact names only. CookieTip's runtime applies the declaration when it
loads.

## Testing

Run `node --test` from this repository to execute the exported scenarios with
mocked GTM APIs and check the permission declarations. You can also import
`template.tpl` into the GTM Template Editor and select **Tests → Run Tests**.

## License

Apache License 2.0
