# Keyrise — public pages

The Keyrise privacy policy, terms of use and support page, in Ukrainian and English. GitHub Pages builds it straight from `main` with Jekyll; there is no build step of our own. The app and its code are in the private repository `ybondur/keyrise`; this one holds only what has to be public.

| Page | Source |
| --- | --- |
| `/uk/privacy/`, `/en/privacy/` | `uk/privacy.md`, `en/privacy.md` |
| `/uk/terms/`, `/en/terms/` | `uk/terms.md`, `en/terms.md` |
| `/uk/support/`, `/en/support/` | `uk/support.md`, `en/support.md` |
| `/uk/privacy/2026-12-17/` and the like | `uk/privacy/2026-12-17.md`: an earlier version, kept as it was ("Changing a document") |

Links between pages are relative, so the site works on `ybondur.github.io/keyrise-site/` now and on our own domain later without changes. The app links to the privacy, terms and support pages of `/uk/` or `/en/` (keyrise `keyrise-mobile-app/src/environments/environment.ts`, `legal`: Ukrainian for a phone in Ukrainian, English for the other eight languages), and App Store Connect has the privacy and support addresses: a page that moves breaks both.

## Changing a document

- Both languages change together, section for section. The Ukrainian text prevails. Each language names the app's buttons as the app shows them in that language (`uk.ts`, `en.ts`): the app speaks nine languages, and a phone in any of them but Ukrainian opens the English pages.
- The version is the date under the heading, written once in `_config.yml` (`privacy_version` / `terms_version`, and the `*_version_date` words in each language).
- Before changing a published version, copy it to `uk/privacy/<old version>.md` (and `en/…`, and the same for `terms`) with `permalink: /uk/privacy/<old version>/` and `home: ../../../`. The archive sits one level deeper, so a relative link in the text (`../terms/`) and `alt_url` need one more `../`. In the copy, write the version and its date out in place of `{{ site.privacy_version }}` and `{{ site.privacy_version_date.uk }}`, which from then on mean the new version, and add the line under the heading that says until when it applied and links to the current one (`../`). The new version's last section ("Changes") links to every earlier one.
- A version applies from its date. One published before that date says so by the date itself; the version it replaces applies until the day before.
- Section 6 of the policy lists every service that receives data. When the server's services change, it changes with them.
- A significant change is announced in the app or by email before it takes effect (both documents promise that). Version `2026-12-31` was not announced: on 2026-12-24 the only account on the server was the owner's own. With anybody else's account, the announcement comes first.

## The support address

`support_email` in `_config.yml`; every page and the footer read it from there.

## Before a release: what the pages promise

The pages describe the app and the server as they are. Before each release of either, check every line below; a promise the release does not keep is changed here first (in the policy and the terms, under a new version).

| The pages say | Where | In keyrise |
| --- | --- | --- |
| No analytics, ads or crash-report SDKs in the app | policy 3.6, in short | `keyrise-mobile-app/package.json`; `ios/Keyrise/PrivacyInfo.xcprivacy` |
| No request log; IP only in memory, for rate limits; the technical log has no IPs, passwords or tokens and is capped at 30 MB | policy 3.5, 7 | `keyrise-BE/src/app.module.ts` (`ThrottlerModule`, in-memory); `deploy/docker-compose.yml` (`x-logging`, 3 × 10 MB); `deploy/keyrise.caddy` has no `log` |
| Passwords hashed with scrypt; keys and tokens stored as hashes | policy 3.1, 3.3, 8 | `keyrise-BE/src/auth`, `agent/access-key.service.ts`, `widget/widget-token.service.ts`, `oauth/oauth-grant.service.ts` |
| Sign-in attempts are limited | policy 8 | `@Throttle` on `AuthController` and the OAuth sign-in |
| App session: 60 days from last use, a year at most | policy 7 | `refreshToken: { ttl: '60d', absoluteTtl: '365d' }` in `keyrise-BE/src/app.module.ts` |
| Assistant connection: a year; its token stops after 60 unused days; access keys and the widgets' token: a year | policy 7; support | `GRANT_TTL_MS`, `REFRESH_TTL_MS` in `oauth/oauth-grant.service.ts`; `access-key.service.ts`; `TOKEN_TTL_MS` in `widget/widget-token.service.ts` |
| The activity log is kept 90 days | policy 7 | `JOURNAL_DAYS` in `keyrise-BE/src/agent/agent-journal.service.ts` |
| What an assistant can do: read areas, goals, OKRs, check-ins, quarters, proposals, the time zone; log check-ins, change and void the ones assistants logged, not the person's own; propose, approve and withdraw plans; create, change and archive areas, goals, Objectives and Key Results, activate them, close a goal or an Objective for good | policy in short, 5; terms in short, 6; support | the 32 tools in `keyrise-BE/src/agent/tools/*.ts` (`get_context` gives the time zone; `HumanCheckin` in `checkin.tools.ts`). A new tool that does something this list does not say is a new version |
| What an assistant cannot do: see the email, name or password; delete the account; connect an assistant, create a key or change a way to sign in; delete an area, goal, Objective, Key Result or check-in (only a proposal's unapproved drafts are discarded) | policy 5; terms 6; support | no tool returns `user.email` or `displayName`; no tool reaches `account`, `auth`, `oauth` or `access-key`; the `remove` of goals, Objectives and Key Results is called by the app's controllers only |
| A plan from an assistant stays a draft until it is approved in the app or, when asked, by the assistant; an assistant can also create active Objectives directly. "Only when the user asks" is an instruction to the model, which the server does not enforce, and the pages say so | policy 3.2, 5; terms in short, 6; support | `approve_proposal` in `agent/tools/proposal.tools.ts`, `create_objective` in `objective.tools.ts`, `agent/instructions.ts`, `keyrise-BE/src/proposal` |
| Sign in with Apple and Google: connected in the profile; the server keeps the provider, its id for the person and the email it gave; nothing is looked up by that email; an account opened this way has no password and starts with the provider's name; the token's signature and audience are checked; assistants sign in with email and password only | policy in short, 3.1, 6, 7, 8, 9; terms 5; support | `keyrise-BE/src/auth` (`identity-token.service.ts`, `user-identities.ts`), `entities/user_identity.entity.ts`, `oauth/oauth-authorize.controller.ts`; `APPLE_CLIENT_IDS`, `GOOGLE_CLIENT_IDS` in `deploy/.env.template` and on the host (both on since 2026-12-19); keyrise README, "Sign in with Apple and Google". The app has no Apple or Google SDK beyond `expo-apple-authentication` and a browser page (`expo-auth-session`) |
| Connecting or removing a way to sign in, setting a password and deleting the account ask for the password or a fresh sign-in with the provider; signing out everywhere leaves the ways to sign in; the only way in is not removed | policy 8; terms 5; support | `AccountService.confirm`, `LastSignInMethod` in `keyrise-BE/src/account` |
| Backups: daily, on the same server, kept 14 days, gone within 16; nothing leaves the host | policy 6, 7, 9; terms 5; support | `BACKUP_KEEP_DAYS` in `deploy/.env.template` and `deploy/backup.sh`; `BACKUP_OFFSITE_REPOSITORY` unset on the host. **When off-host copies are turned on**, section 6 gets the destination's provider and section 7 its retention (up to 12 months, as the app's deletion sheet already says) |
| Deleting the account in the app removes everything from the server at once | policy 9; terms 5; support | `DELETE /api/me` (`keyrise-BE/src/account`) |
| Signing out clears the kept cache, tokens and the widgets' data | policy 4 | `signOut` in `keyrise-mobile-app/src/libs/authentication` |
| Changing the password ends other devices' sessions; "Sign out on all devices" ends assistants, keys and widget tokens too | policy 8; support | `keyrise-BE/src/account` (`POST /api/me/sign-out-everywhere`) |
| No sign-up in the app: we open accounts | terms 5; support | `REGISTRATION_MODE` (`closed`), `LoginScreen` has no sign-up; closed, a sign-in with Apple or Google the server has not seen is refused too (`RegistrationClosed`). When registration opens, both change, and the app should record which versions a person accepted |
| The server is Hetzner, in the EU; the only other recipients are Gmail, Apple (the App Store and TestFlight) and GitHub; Apple and Google as the companies a person signs in with get nothing from the account, and the server only downloads their public keys | policy 6 | the host; `support_email`; `identity-token.service.ts` (`createRemoteJWKSet`) |
| Button and screen names, Ukrainian in the Ukrainian pages (Профіль → Акаунт → Видалити акаунт, Задати пароль, Вхід через Apple і Google, Підключити, Відключити, Використати Apple, Продовжити з Google, Підключені асистенти, Розірвати, Відкликати ключ, Вийти на всіх пристроях, Журнал дій, Не надіслано, Увійдіть у Keyrise, the statuses) and English in the English ones (Profile → Account → Delete account, Set a password, Sign in with Apple and Google, Connect, Disconnect, Continue with Apple, Continue with Google, Connected assistants, Revoke the key, Sign out on all devices, Activity log, Not sent, Sign in to Keyrise, On track, At risk, Off track) | policy, terms, support | `keyrise-mobile-app/src/libs/localization/uk.ts`, `en.ts`, `ios/Shared/WordTables.swift` |
| The app speaks nine languages and follows the phone's | support | `LANGUAGES` in `keyrise-mobile-app/src/libs/localization/languages.ts` |

## The landing page (being made, not on the site yet)

A page that says what Keyrise is, to become the site's home page in each of the app's nine languages. It collects nothing: no form, no analytics, no cookies, no request to anybody else's server (the one web font is in `assets/fonts`).

- **The words** are in `_data/landing/<language>.yml`, one file a language with the same keys; `uk.yml` is the one the others are written from, and `ruby tools/check_landing.rb` names a key that is missing, extra, repeated or empty, a number that differs from the Ukrainian, and a text left in Ukrainian. Ukrainian and English are written; the other seven are not yet. The words for things are the app's own (keyrise `keyrise-mobile-app/src/libs/localization`, `GLOSSARY.md`).
- **The design** is in [`design`](design/README.md): mock-ups to open in a browser, excluded from the site.
- **The heading font** is Fixel Display by MacPaw, under the SIL Open Font License (`assets/fonts/OFL.txt`).

What the landing page says, to be checked before a release like the table above:

| The page says | In keyrise |
| --- | --- |
| "Coming soon to the App Store", closed testing, no sign-up; no date and no price anywhere | `REGISTRATION_MODE` (`closed`); TestFlight only. When the app is on the App Store, the label becomes the button |
| Five types of Key Result, in the app's words | `krKind`, `krKindHint` in `keyrise-mobile-app/src/libs/localization/uk.ts` |
| Three statuses, "on track" from close to the plan (85% of what is expected); the pace that catching up takes, for cumulative and gauge KRs; the server does the arithmetic | `health` in `uk.ts`; `thresholds.ts` and `requiredPerWeek` in `keyrise-BE/src/progress` |
| A quarter is closed with a final score, unfinished KRs are carried over | `quarters` in `uk.ts`; `keyrise-mobile-app/src/features/quarters` |
| An assistant logs check-ins and runs the weekly review; proposes a plan that stays a draft until it is approved in the app or, when asked to, by the assistant; creates and changes areas, goals, Objectives and Key Results when asked; never sees email, name or password; the activity log; disconnecting | `keyrise-BE/src/agent/tools/*.ts` (`approve_proposal`, `create_*`, `update_*`), `agent/instructions.ts`, `keyrise-BE/src/proposal` |
| Claude, ChatGPT and other assistants that work with MCP; access keys for Claude Code and scripts | the support page says the same |
| Three widgets, Home Screen and Lock Screen; "+1" without opening the app, on the Home Screen's Key Result widget only, for a cumulative KR or a habit the person chose; iOS 17 | `keyrise-mobile-app/ios/KeyriseWidget`; `PlusOnes.offered` in `ios/Shared/PlusOne.swift` |
| iPhone with iOS 16.4 or later; no Android or web version | `IPHONEOS_DEPLOYMENT_TARGET` in `ios/Keyrise.xcodeproj` |
| No advertising or analytics SDKs; a server in the EU; deleted at once, from backups within 16 days; works offline | the rows above |
| Nine languages | `LANGUAGES` in `keyrise-mobile-app/src/libs/localization/languages.ts` |
