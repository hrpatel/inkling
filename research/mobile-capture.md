# Research: quick mobile capture into a private vault

Ticket: hrpatel/inkling#3. Researched 2026-12-06 against Obsidian's help site, changelog,
pricing pages and official plugin repos. Facts can change; prices are "as of 2026-12-06".

Question: how can a private Obsidian vault sync between a Mac and a phone (iOS or Android),
and which capture aids let a parent jot a note during or after reading, to expand later on
the Mac?

Context that shapes the answer: the private vault holds family discussions and must never be
public. The repo `hrpatel/inkling` is public and holds only the template vault.

Claims marked **(forum)** come from user reports on forum.obsidian.md, not official docs.

## 1. Sync options

Obsidian's own guidance on all methods: [Sync your notes across devices][sync-notes]. It
warns: "Avoid syncing the same vault across multiple services" (for example Obsidian Sync
and iCloud together) to prevent conflicts or corruption.

### Obsidian Sync (first party)

- **Platforms:** macOS, Windows, Linux, iOS, Android, all officially supported
  ([sync-notes]).
- **Cost (as of 2026-12-06):** Standard $4/user/month billed annually ($48/yr) or $5
  monthly; Plus $8/month annually or $10 monthly ([obsidian.md/sync][sync-page]).
- **Plan limits** ([Sync plans][plans]): Standard has 1 GB storage, 5 MB max file, 1 month
  version history, 1 synced vault. Plus has 10 GB (up to 100 GB), 200 MB max file, 12 months
  history, 10 vaults. Both have unlimited devices.
- **Privacy** ([Security and privacy][security]): end-to-end encryption is the default
  (AES-256-GCM, scrypt key derivation). Obsidian cannot read notes and cannot recover a lost
  encryption password. A "standard encryption" mode lets Obsidian hold the key. Caveat:
  some metadata is not end-to-end encrypted, including file paths, timestamps and which
  device made a change.
- **Conflict handling** ([Troubleshoot Sync][troubleshoot]): the default merges changes
  from different devices into one file, which "may sometimes create duplicate text or
  formatting problems". From Obsidian 1.9.7 you can instead create a conflict file named
  `note (Conflicted copy device-name YYYYMMDDHHMM).md`. The setting is per device.
  Settings JSON is merged with local keys winning. Version history allows rollback.
  **(forum)** Some users report merges overwriting newer text or duplicating sections
  ([thread][forum-sync-loss]).
- **Android storage:** works with either "Device storage" or "App storage" ([Android
  help][android]).

### iCloud Drive

- **Platforms:** macOS and iOS/iPadOS only. iCloud on Windows "may lead to file duplication
  or corruption". Not an option for Android ([sync-notes]).
- **Cost:** free tier is 5 GB; a text vault fits easily. (Apple pricing not re-verified
  here.)
- **Setup requirements** ([sync-notes]): on iOS the vault must sit inside the **Obsidian**
  folder in iCloud Drive. On the Mac, mark that folder **Keep Downloaded** (macOS 15+) or
  turn off **Optimize Mac Storage** (macOS 14 and earlier), because Obsidian cannot read
  offloaded files.
- **Privacy** ([Apple: iCloud data security][apple-adp]): with Standard Data Protection,
  iCloud Drive is encrypted in transit and on server but Apple holds the keys. With
  **Advanced Data Protection** turned on, iCloud Drive is end-to-end encrypted (some
  metadata such as file size and dates stays under standard protection).
- **Conflict handling:** no Obsidian-level merge. iCloud keeps both versions as numbered
  copies such as `Note 2.md` **(forum)** ([thread][forum-icloud]). Most duplicate reports
  involve Windows. No version history inside Obsidian beyond the core File recovery plugin.

### Git (Obsidian Git plugin or a separate Git app)

- **Obsidian Git on mobile** ([README][git-readme], manifest v2.44.0 with
  `isDesktopOnly: false`): the author says "The Git implementation on mobile is **very
  unstable**!" and "I would not recommend using this plugin on mobile". Mobile uses
  isomorphic-git, so: no SSH auth, limited repo size from memory limits, no rebase, no
  submodules, possible crashes on clone or pull. The README points mobile users to
  **GitSync**.
- **GitSync** ([README][gitsync]): open-source Git client for Android 5+ and iOS 13+.
  Syncs on a schedule, from an Android tile or widget, an iOS Shortcut or automation, or an
  intent. Supports HTTPS, SSH and OAuth, and resolves merge conflicts on the phone.
- **Working Copy (iOS):** Obsidian's guide says it "works well for syncing Obsidian vaults
  via Git" but is not officially supported; some features need a paid in-app purchase
  ([sync-notes]).
- **On the Mac:** Obsidian Git works well; Git is otherwise manual push/pull
  ([sync-notes]).
- **Privacy:** the Git host stores plaintext (unless self-hosted). The private vault needs
  its own **private** remote. It must never point at the public `hrpatel/inkling` repo;
  that is the easiest way to leak family notes.
- **Conflict handling:** standard Git merge conflicts, resolved by hand. Full version
  history comes free, which also answers the map's open backup question.
- **Cost:** free (private repos on common hosts), plus Working Copy's optional purchase.

### Syncthing and others

- **Syncthing** ([sync-notes]): peer-to-peer, no cloud copy, so strong privacy. Works best
  with one device always on. On Android the official app is unmaintained; Obsidian points
  to the community **Syncthing-Fork**. Needs Obsidian's "Device storage" mode, not "App
  storage" ([Android help][android]). Not officially supported on iOS; third-party iOS
  clients exist **(forum)**. Conflicts become `.sync-conflict` copies (Syncthing
  behaviour, not verified here).
- **Remotely Save, Self-hosted LiveSync** (community plugins): named by Obsidian as
  workarounds users report on iOS **(forum)** ([sync-notes]). Not evaluated further.
- **Dropbox, Google Drive, OneDrive:** unsupported or limited on iOS; Android needs helper
  apps such as FolderSync or Dropsync ([sync-notes]).

## 2. Mobile capture aids

### Native Quick Capture (no plugins)

- **iOS (public builds)** ([iOS help][ios]): needs Obsidian 1.14+ and iOS/iPadOS 26+.
  Capture from the Lock Screen, Control Center, Home Screen widgets, Shortcuts or Siri
  "without waiting for your vault to load". A capture **Location** can create a new note in
  a folder (optional template and name) or append/prepend to the daily note, a bookmarked
  note or another chosen note. Templates support content, date, time and location
  placeholders. Voice Capture transcribes speech as you talk, including from the Lock
  Screen.
- **iOS Shortcuts actions** ([iOS help][ios]): Quick Capture, Capture to Daily Note and
  Capture to Note (run without opening the app), Open Daily Note, Search Vault, and others.
  1.16.0 adds a **Heading** option for locations ([1.16.0 changelog][cl-116]).
- **iOS share sheet** ([iOS help][ios]): iOS 18+, Obsidian 1.13+. Share text or links into
  a new note, the daily note, a bookmarked note or an existing note.
- **Android (early access only):** a Quick Capture home screen widget and Quick Settings
  tiles shipped in **1.16.0 on 2026-12-02**, labelled "catalyst" (early access)
  ([1.16.0 changelog][cl-116]). The latest public release is 1.15.1
  ([changelog][changelog]), and the Android help page does not yet mention Quick Capture.
- **Android (public builds)** ([Android help][android]): home screen widgets (View note,
  New note, Daily note, Search, Open Obsidian) and Quick Settings tiles (Android 7+). These
  open Obsidian rather than capturing in place.

### Core Templates and Daily notes

- **Templates** ([help][templates]): inserts a template note at the cursor. Variables are
  only `{{title}}`, `{{date}}` and `{{time}}` (Moment.js formats). No logic. Templates can
  carry properties.
- **Daily notes** ([help][daily]): one note per date with a configurable folder, date
  format and template. Command "Open today's daily note". iOS Quick Capture, Shortcuts and
  the `obsidian://daily` URI can all target it.
- Neither help page mentions mobile limits; both are core plugins and run on mobile.

### Templater (community)

- Manifest v2.27.0, `isDesktopOnly: false`, so it installs on mobile
  ([manifest][templater-manifest]).
- System-command user functions return an "unsupported on mobile" template
  ([source][templater-sys]). JavaScript user scripts and built-in functions are not flagged
  in the README as desktop-only ([README][templater-readme]).

### QuickAdd (community)

- Manifest v2.34.1, `isDesktopOnly: false` ([manifest][quickadd-manifest]).
- **Capture choice** ([docs][qa-capture]): appends a formatted line (for example
  `- {{DATE:HH:mm}} {{VALUE}}`) to a target file, such as the daily note or a dated path,
  optionally after a given heading, creating the file from a template if missing. Run from
  the command palette, which on mobile can be bound to the pull-down Quick Action
  ([mobile help][mobile]).
- **URI trigger** ([docs][qa-uri]): `obsidian://quickadd?vault=...&choice=...&value-name=...`.
  The docs warn that if Obsidian has not finished syncing on the phone, a URI capture "can
  create a duplicate that overwrites the synced file".

### URI scheme, Shortcuts, Android intents

- **Obsidian URI** ([help][uri]): `new` and `daily` take `content`, `append`/`prepend`,
  `heading`, `silent` and x-callback params. Example from the docs:
  `obsidian://daily?vault=my%20vault&append=true&heading=Log&content=Called%20Sam`.
- **iOS:** native Shortcuts actions (above) make raw URIs mostly unnecessary.
- **Android:** no native automation API is documented. Users fire `obsidian://` URIs from
  Tasker, MacroDroid or Automate, and catch the share sheet with AutoShare **(forum)**
  ([Tasker thread][forum-tasker], [append tutorial][forum-append]). Users report this still
  brings Obsidian to the foreground and is slow **(forum)**.
- 1.16.0: `obsidian://` links, widgets and Shortcuts work without an open vault and run as
  a "Pending action" in the next vault opened ([1.16.0 changelog][cl-116]).

### Open question to test

iOS Quick Capture writes "without waiting for your vault to load". QuickAdd's docs warn that
writing before sync finishes can overwrite a synced file. Whether native Quick Capture plus
a given sync service shows the same race is undocumented; test before relying on it.

## 3. Comparison

| Option | Phones | Cost (2026-12-06) | Privacy | Reliability | Conflicts |
|---|---|---|---|---|---|
| Obsidian Sync | iOS, Android | $48/yr (Standard) | E2E by default; paths and times visible | Official, all platforms | Auto-merge or conflict file; 1 mo history |
| iCloud Drive | iOS only | Free (5 GB) | E2E only with Advanced Data Protection | Good Mac+iOS; needs folder setup | `Note 2.md` copies (forum) |
| Git + GitSync / Working Copy | iOS, Android | Free | Host sees plaintext; needs private remote | Manual or scheduled; extra app | Git merge by hand; full history |
| Obsidian Git on phone | iOS, Android | Free | As Git | Author: "very unstable" on mobile | As Git |
| Syncthing | Android (Fork); iOS unofficial | Free | No cloud copy | Needs an always-on peer | `.sync-conflict` copies |

| Capture aid | iOS | Android | Plugin? |
|---|---|---|---|
| Native Quick Capture widget, Lock Screen, voice | Yes (1.14+, iOS 26+) | Early access 1.16.0 only | No |
| Shortcuts / share sheet into daily note | Yes, native actions | Share-in via Tasker etc. (forum) | No |
| Daily notes + Templates | Yes | Yes | No (core) |
| QuickAdd Capture | Yes | Yes | Yes |
| Templater | Yes, minus system commands | Same | Yes |

## 4. What a decision hinges on

- **Phone platform.** iOS has public, native, plugin-free quick capture plus iCloud as a
  free sync choice. Android has only early-access Quick Capture today and no iCloud.
- **Cost versus effort.** $48/yr for Obsidian Sync buys official support and E2E by
  default; the free options need setup (iCloud folder rules, Git apps, Syncthing peers).
- **How private is private enough.** Obsidian Sync (E2E default), iCloud with Advanced
  Data Protection, and Syncthing keep content from the provider; plain iCloud and hosted
  Git do not.
- **Conflict tolerance.** Jot-on-phone, expand-on-Mac means two devices touch the same
  note. Auto-merge, duplicate files and Git conflicts each fail differently.
- **Backup and history.** Git gives full history and doubles as backup (an open item on
  the map); Sync Standard keeps one month; iCloud keeps little.
- **Plugins or not.** Native Quick Capture and core Daily notes cover a quick jot without
  community plugins; QuickAdd and Templater add formatting but are optional.

[sync-notes]: https://obsidian.md/help/sync-notes
[sync-page]: https://obsidian.md/sync
[plans]: https://obsidian.md/help/sync/plans
[security]: https://obsidian.md/help/sync/security
[troubleshoot]: https://obsidian.md/help/sync/troubleshoot
[forum-sync-loss]: https://forum.obsidian.md/t/obsidian-sync-on-iphone-overwrites-newer-data-causing-data-loss/85214
[forum-icloud]: https://forum.obsidian.md/t/icloud-duplicates/27138
[apple-adp]: https://support.apple.com/en-us/102651
[git-readme]: https://github.com/Vinzent03/obsidian-git
[gitsync]: https://github.com/ViscousPot/GitSync
[android]: https://obsidian.md/help/android
[ios]: https://obsidian.md/help/ios
[mobile]: https://obsidian.md/help/mobile
[cl-116]: https://obsidian.md/changelog/2026-12-02-mobile-v1.16.0/
[changelog]: https://obsidian.md/changelog/
[templates]: https://obsidian.md/help/plugins/templates
[daily]: https://obsidian.md/help/plugins/daily-notes
[templater-manifest]: https://github.com/SilentVoid13/Templater/blob/master/manifest.json
[templater-sys]: https://github.com/SilentVoid13/Templater/blob/master/src/core/functions/user_functions/UserSystemFunctions.ts
[templater-readme]: https://github.com/SilentVoid13/Templater
[quickadd-manifest]: https://github.com/chhoumann/quickadd/blob/master/manifest.json
[qa-capture]: https://quickadd.obsidian.guide/docs/Choices/CaptureChoice
[qa-uri]: https://quickadd.obsidian.guide/docs/Advanced/ObsidianUri
[uri]: https://obsidian.md/help/uri
[forum-tasker]: https://forum.obsidian.md/t/tasker-for-mobile-quick-capture/95141
[forum-append]: https://forum.obsidian.md/t/quick-way-to-add-or-append-notes-without-opening-obsidian-android-tutorial/57547
