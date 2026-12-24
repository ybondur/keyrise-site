---
title: Privacy Policy
lang: en
permalink: /en/privacy/
alt_url: ../../uk/privacy/
alt_lang: uk
alt_label: Українська
---

# Keyrise Privacy Policy

Version of {{ site.privacy_version_date.en }} (`{{ site.privacy_version }}`)

---

## In short

- **We keep what you put into Keyrise**: your account, areas, goals, OKRs and check-ins. Only to show them to you, to your widgets and to the assistants you connected.
- **The server is in the EU** (Hetzner). We do not transfer your account's data outside the EU.
- **No ads, no analytics, no trackers.** The app contains no third-party SDKs for analytics, advertising or crash reports. We do not sell or share your data with anyone.
- **Only you can connect an AI assistant.** It then reads your goals and progress and can change them: log check-ins, approve the plans it proposed, create and change goals. Its provider (for example Anthropic or OpenAI) processes what it reads under its own rules. You can disconnect it at any time.
- **You can sign in with Apple or Google** instead of a password. We then get that company's identifier for you and an email address from it, and send it nothing from your account.
- **You can delete your account in the app**: the data is gone from the server at once and from the backups within 16 days at the latest.

---

## 1. Who we are and who is responsible for your data

Keyrise is made and maintained by **Yaroslav Bondur** (Бондур Ярослав Андрійович), a private individual ("we"). He is the controller of your personal data, that is, the one responsible for it.

For any question about your data, write to **{{ site.support_email }}**. We reply within 30 days.

## 2. How Keyrise works

Keyrise is a personal OKR tracker. An area of life holds annual goals, a goal holds quarterly Objectives with 2–4 Key Results, and check-ins move the Key Results.

- **The iPhone app** shows your goals and progress and lets you log check-ins.
- **The server** stores your data and works out progress, statuses and charts. Without it, the app shows only what it has already kept on the phone.
- **Widgets** on the Home Screen and the Lock Screen show the progress the server prepares for them.
- **AI assistants** (Claude, ChatGPT, Claude Code and others) can connect to the server as an MCP server — only if you connected them yourself (section 5).

## 3. What data we process

### 3.1. Your account

| Data | Why | Legal basis |
| --- | --- | --- |
| **Email** | Signing in | Performance of a contract (the [terms of use](../terms/)) |
| **Password** | Signing in. We keep only an irreversible hash (scrypt) and never see the password itself. An account opened with Apple or Google has no password until you set one | Performance of a contract |
| **Sign in with Apple or Google**, if you use it: which of the two it is, the identifier that company gives us for you, and the email address it gave us (from Apple this can be a relay address that hides your own) | Signing in without a password, and showing you in the app which Apple or Google account is connected. We never look an account up by this address | Performance of a contract |
| **The name** you gave | Shown in the app. An account opened with Apple or Google starts with the name that came with that sign-in; you can change it | Performance of a contract |
| **Time zone and first day of the week** | To know which day is today for you and where your week ends | Performance of a contract |

### 3.2. Your goals and progress

| Data | Why | Legal basis |
| --- | --- | --- |
| **Areas of life**: name, colour, icon | Grouping goals | Performance of a contract |
| **Annual goals**: title, description, dates, a metric of their own, the result | Planning the year and working out progress | Performance of a contract |
| **Objectives and Key Results**: titles, descriptions, units, start and target values, weights, dates, scores after a quarter is closed, and the name of the assistant that usually keeps a Key Result, if one does | Planning the quarter and working out progress | Performance of a contract |
| **Check-ins**: day, value, comment, who logged it (you or an assistant, and the name it gave itself) | History, progress, the plan-versus-actual chart | Performance of a contract |
| **Assistants' proposals**: the proposed Objectives and Key Results, the assistant's reasoning, your comment when you reject one, the reason an assistant gave when it took one back | So that a plan an assistant drafted waits as a draft until it is approved: by you in the app or, when you ask it to, by the assistant | Performance of a contract |

### 3.3. Connections, keys and security

| Data | Why | Legal basis |
| --- | --- | --- |
| **App sessions**: records of sign-in tokens | Keeping you signed in, and signing out everywhere | Performance of a contract |
| **Connected assistants**: the name the assistant gave itself, when it connected and when it last called; hashes of its tokens | Letting in the assistant you connected, and showing you the list of connections | Performance of a contract |
| **Access keys**: the name you gave the key, when it was created, last used and until when it is valid; the key's hash | The same for Claude Code and scripts | Performance of a contract |
| **The widgets' token**: its hash and a device name ("iPhone") | Widgets see only their snapshot of progress and can add a "+1" | Performance of a contract |
| **The assistants' activity log**: which tool was called, when, through which connection, what name the assistant gave itself, how it ended, and a few words the server wrote itself (for example a Key Result's code and a number) | So you can see what your assistants did | Legitimate interest (control over access to your account) |

We do not keep the keys and tokens themselves — only their hashes.

### 3.4. Personal things in your own words

Keyrise does not ask for data about your health, family, finances or other sensitive data. But life goals can be personal: in titles, descriptions and comments you may mention sleep, weight, training, the people close to you or money.

We store such text like the rest of your data and use it only to show it to you, to your widgets and to the assistants you connected. We do not analyse it, profile you with it or pass it to anyone. By entering it, you agree to this processing. You can change or remove it in the app, and all of it by deleting your account.

Do not write anything you do not want kept on the server or shown to your assistants.

### 3.5. IP address and server logs

The server keeps no log of requests. It holds your IP address in memory only, to limit how many requests come from one address and to protect against password guessing.

The server's technical log records errors and service messages without IP addresses, passwords or tokens. It is limited in size (30 MB) and overwritten automatically.

### 3.6. What we do not collect

- phone number, address, date of birth;
- location, contacts, photos, Apple Health data;
- advertising identifiers and data about how you use the app.

The app contains no third-party SDKs for analytics, advertising or crash reporting.

## 4. Data on your phone

- **The sign-in token** is kept in the iPhone's Keychain. Your password is not stored on the phone.
- **The server's latest answers** are kept in the app's own storage so that it opens at once and without the internet. So are **check-ins that have not reached the server yet**.
- **Widgets** get their own token and a snapshot of progress (titles of goals and Key Results, numbers, statuses) from the app, through the storage the app and its widgets share (an App Group).
- When you **sign out**, the app removes the server's kept answers, the tokens and the widgets' data from the phone. It first offers to send check-ins that have not reached the server.

**Widgets on the Lock Screen.** A widget shows the titles of your goals and your progress even when the phone is locked. If you do not want others to see them, do not put Keyrise widgets on the Lock Screen.

## 5. AI assistants you connect

An assistant can only be connected from your account: by signing in to Keyrise with your email and password on the page the assistant opens, or by creating an access key in the app. We never connect assistants ourselves.

A connected assistant acts on your behalf. The server lets it:

- read your areas, goals, Objectives, Key Results, check-ins, quarters, proposals and your time zone;
- log check-ins, and change or void the check-ins that assistants logged (a check-in you entered in the app is yours alone to change);
- propose a plan as drafts, approve a proposal that is waiting — its Objectives and Key Results become active — or take one back;
- create, change and archive areas, goals, Objectives and Key Results: this includes making them active, and closing a goal or an Objective, which fixes its score for good.

**What an assistant cannot do.** It does not see your email, name or password. It has no tool to delete your account, to connect another assistant, to create an access key or to change how you sign in. It has no tool that deletes an area, a goal, an Objective, a Key Result or a check-in: they are archived, dropped or voided and stay in your history. But a change it makes replaces what was there (a title, a target), and only the drafts of a proposal that was not approved are discarded.

**"When you ask" is an instruction to the assistant, not a lock on the server.** The assistant is told to change things only when you ask for or agree to the change, and to approve a proposal only when you ask it to. The server cannot know what you said in a conversation: it carries out any of the actions above that a connected assistant sends. So connect only assistants you trust, and look at the activity log in the app (section 3.3): it records every call an assistant made.

Everything an assistant reads goes to **the assistant's provider** (for example Anthropic for Claude or OpenAI for ChatGPT). There it is processed under your agreement with that provider and its privacy policy, not this one. We do not choose these providers, send them nothing on our own initiative and are not responsible for how they handle data. Before connecting an assistant, check its privacy settings — in particular, whether your conversations are used to train models.

You can disconnect an assistant at any time: Profile → Connected assistants → Disconnect for a connection, or Revoke the key for an access key. Sign out on all devices disconnects every assistant at once. (Buttons are named here as the English app shows them.)

## 6. Who we share data with

We do not sell, rent or share your data with advertisers or data brokers.

Data goes only to services that do a specific job for us:

| Service | What it does | What it receives |
| --- | --- | --- |
| **Hetzner Online GmbH** (Germany) | A server in a data centre in the EU that runs the API, the database and the backups | Stores all the data in section 3 |
| **Google** (Gmail) | The mailbox {{ site.support_email }} you write to | Your email and the address you sent it from |
| **Apple** | The App Store and TestFlight; crash reports, only if you allowed "Share With App Developers" in iOS | What Apple collects under its own policy. Apple receives none of your goals or check-ins from us |
| **Apple** (Sign in with Apple) and **Google** (Sign in with Google), only if you choose to sign in this way | Confirms to us that it is you | You sign in at Apple or Google yourself, in your own account there and under its policy, so it learns that you signed in to Keyrise and when. We send it nothing from your Keyrise account. From it we receive its identifier for you, an email address and, when an account is opened this way, your name (section 3.1) |
| **GitHub** (USA) | Hosts this site with the policy, the terms and support | Your IP address and browser data when you open these pages, under GitHub's own policy |

If you use TestFlight, Apple shows us your name and tester email, and the feedback and crash reports you choose to send from TestFlight.

To check a sign-in with Apple or Google, the server downloads that company's public keys. That request says nothing about you.

We will disclose data to public authorities only when the law requires it, and only as far as it requires.

**Where the data is kept.** The server and the backups are in the European Union. EU countries are parties to the Council of Europe's Convention 108 on data protection, so Ukrainian law recognises them as providing an adequate level of protection. We do not transfer your account's data outside the EU.

The exceptions, which do not concern your goals or progress:

- emails you send us at {{ site.support_email }}: they are stored by Google, including on servers in the USA;
- visits to this site: it is served by GitHub, including from servers in the USA.

For these, the basis is Article 29 of the Law of Ukraine "On Personal Data Protection": the transfer is needed to perform our contract with you (to reply to your email, to show you these pages). Google LLC and GitHub, Inc. take part in the EU-U.S. Data Privacy Framework, for which the European Commission has found the level of protection in the USA adequate (Article 45 GDPR).

Signing in with Apple or Google, if you choose it, takes place between you and that company, which may process it outside the EU, including in the USA, under its own policy. We do not transfer your account's data to it.

We do not transfer the data an assistant you connected reads — the assistant receives it at your request (section 5).

## 7. How long we keep data

| Data | Period |
| --- | --- |
| Account, goals, OKRs, check-ins, proposals (sections 3.1, 3.2) | Until you delete your account. A check-in does not disappear when you void it: it stays in the history, struck through, and stops counting |
| A connected Apple or Google sign-in | Until you disconnect it in the app or delete your account |
| An app session | 60 days from its last use, and no longer than a year from signing in |
| An assistant's connection | A year from connecting, until you end it; a token the assistant has not used for 60 days stops working |
| An access key, the widgets' token | A year from creation, until you revoke them |
| Records of sessions, keys and tokens that no longer work | May remain until the account is deleted. They are hashes that open nothing |
| The assistants' activity log | 90 days |
| IP address | In memory only, for the length of a request counter: from a minute to a day |
| The server's technical log | Overwritten when it reaches 30 MB |
| Database backups | Made daily on the same server and kept for 14 days. Deleted data is gone from the backups within 16 days at the latest |

## 8. How we protect data

- The connection to the server is HTTPS (TLS) only.
- Passwords, access keys and tokens are stored only as hashes. Passwords are hashed with scrypt, which is slow on purpose.
- Sign-in attempts are limited so that a password cannot be guessed.
- The database is not reachable from the internet: only our API talks to it.
- Only the person who maintains the server has access to it.
- On the phone, the sign-in token is in the Keychain. The app does not let iOS cache the server's answers on disk.
- A sign-in with Apple or Google is accepted only after the server has checked that company's signature on it and that it was issued for Keyrise.
- Changing the password ends the sessions on other devices, and Sign out on all devices also ends every assistant's connection, access key and widget token. Neither removes a way to sign in: a connected Apple or Google account stays, as the password does.
- Connecting or removing a way to sign in, setting a password and deleting the account each ask you to confirm that it is you: with your password or, if the account has none, with a fresh sign-in through Apple or Google.

No system is completely secure. If a breach puts your rights at risk, we will notify you and the supervisory authority within the time the law sets.

## 9. Your rights

| Right | How to use it |
| --- | --- |
| **Access** — to know what data we hold | Everything we store is visible in the app: goals, OKRs, check-ins, the ways you sign in, connections, keys and the assistants' activity log. We will send a full copy on request |
| **Rectification** | Change the data in the app or write to us |
| **Erasure** | In the app: Profile → Account → Delete account. The data is gone from the server at once and from the backups within 16 days at the latest. Without the app, write to us from the account's address: we delete it within 7 days. If you signed in with Apple or Google, that company keeps its own record that you used it for Keyrise; you can remove it in the settings of your Apple or Google account |
| **Portability** — to get your data in a machine-readable format | Write to us — we will send a JSON file |
| **Restriction and objection** | Write to us |
| **Withdrawing consent** to the processing of personal things in your own words (section 3.4) | Change or delete that text, or delete your account |
| **Complaint** | In Ukraine — the Ukrainian Parliament Commissioner for Human Rights (ombudsman.gov.ua). In the EU — your country's data protection authority |

We reply to email requests within 30 days. We may ask you to confirm the account is yours, for example by writing from the address it is registered to.

## 10. Children

Keyrise is not meant for children under 16. We do not knowingly collect their data. If a child has been given an account, write to us and we will delete it.

## 11. Changes to this policy

Each version has a date (now `{{ site.privacy_version }}`) and applies from that date. We will tell you about significant changes in the app or by email before they take effect.

Earlier versions remain available on this site: [17 December 2026](2026-12-17/).

The Ukrainian version of this policy prevails if the two differ.
