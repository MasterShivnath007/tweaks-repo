# Shivnath Tweaks — unified Sileo / Zebra / Cydia source

Single APT source for iOS 14 compatibility tweaks by **MasterShivnath007**
(rootful `iphoneos-arm`, tested on Taurine).

## Add in Sileo

`sileo://source/https://mastershivnath007.github.io/tweaks-repo/`

or manually: Sileo -> Sources -> + -> `https://mastershivnath007.github.io/tweaks-repo/`
(Zebra / Cydia: add the same URL as a source).

## Packages

| Tweak | Package id | Version | What it does | Tested app |
|---|---|---|---|---|
| [SwiggyJBBypass](https://github.com/MasterShivnath007/swiggyjbbypass) ([deb](https://github.com/MasterShivnath007/swiggyjbbypass/releases/download/v0.0.4/com.shivnath.swiggyjbbypass_0.0.4_iphoneos-arm.deb)) | `com.shivnath.swiggyjbbypass` | 0.0.4 | Keeps Swiggy working normally on iOS 14.3. | Swiggy 5.0.7 |
| [AmazonCompat](https://github.com/MasterShivnath007/amazoncompat) ([deb](https://github.com/MasterShivnath007/amazoncompat/releases/download/v0.0.2-1/com.shivnath.amazoncompat_0.0.2-1_iphoneos-arm.deb)) | `com.shivnath.amazoncompat` | 0.0.2-1 | Keeps Amazon India working normally on iOS 14.3. | Amazon India 21.18.0 |
| [OlaCompat](https://github.com/MasterShivnath007/olacompat) ([deb](https://github.com/MasterShivnath007/olacompat/releases/download/v0.0.1-1/com.shivnath.olacompat_0.0.1-1_iphoneos-arm.deb)) | `com.shivnath.olacompat` | 0.0.1-1 | Keeps Ola working normally on iOS 14.3. | Ola 4.9.61 |
| [PhonePeCompat](https://github.com/MasterShivnath007/phonepecompat) ([deb](https://github.com/MasterShivnath007/phonepecompat/releases/download/v0.2.0/com.shivnath.phonepecompat_0.2.0_iphoneos-arm.deb)) | `com.shivnath.phonepecompat` | 0.2.0 | Keeps PhonePe working normally on iOS 14.3, including after backgrounding the app. **Requires Shadow for the jailbreak bypass — see the PhonePe guide below.** | PhonePe 5.7.00 |
| [RailOneCompat](https://github.com/MasterShivnath007/railonecompat) ([deb](https://github.com/MasterShivnath007/railonecompat/releases/download/v0.22.9/com.shivnath.railonecompat_0.22.9_iphoneos-arm.deb)) | `com.shivnath.railonecompat` | 0.22.9 | Fixes RailOne automatically on install: patches `Runner` (adds the compat library load command, fixes ordinals), applies the FairPlay encrypted-page workaround and re-signs with the original entitlements. **Tweak alone is enough — see the [RailOne guide](#railone-guide).** | RailOne 2.1.86 |
| [WAMsgFix](https://github.com/MasterShivnath007/WAMsgFix) ([deb](https://github.com/MasterShivnath007/WAMsgFix/releases/download/v1.0.3/WAMsgFix_1.0.3_rootful.deb)) | `uk.551.wamsgfix` | 1.0.3 | Fork of 551UK/WAMsgFix 1.0.1: fixes ordinary WhatsApp 25.1.80 messages stuck on one grey tick (reporting-token version clamp `>=2`, AB key 8860) and extends coverage to app extensions (files/images/videos); 1.0.3 adds a send-queue watchdog. | WhatsApp 25.1.80 (686433971) |

All packages are rootful only (no `/var/jb`, not for rootless jailbreaks).
Respring after installing. Full READMEs are on each linked GitHub repo.

## PhonePe on iOS 14 (PhonePeCompat + Shadow — full guide)

**PhonePeCompat 0.2.0 alone is NOT enough.** On iOS 14.3 Taurine, PhonePe
(`com.phonepe.PhonePeApp`) still shows a full-screen **"jailbreak detected"**
warning. The working fix is **PhonePeCompat 0.2.0 + Shadow** (jailbreak-detection
bypass, package `me.jjolano.shadow`) with per-app hooks enabled for PhonePe.

Tested: PhonePe **5.7.00** (build 1002), PhonePeCompat 0.2.0, Shadow 3.7.6,
iPhone 12 mini, iOS 14.3 (18C66), Taurine (rootful). Rootful only — not for
rootless jailbreaks. Not tested on other iOS versions, other PhonePe builds, or
rootless.

### Requirements

- Rootful jailbreak with MobileSubstrate (e.g. Taurine, iOS 14.3, `iphoneos-arm`).
- This source: `https://mastershivnath007.github.io/tweaks-repo/` → PhonePeCompat 0.2.0.
- **Shadow** from the official repo `https://ios.jjolano.me` (or the latest Shadow
  GitHub release). Do not sideload Shadow from random/unknown repos.
- **Keep A-Bypass disabled for PhonePe** (it does not work for PhonePe; with its
  license missing it crashes PhonePe at launch). Do not enable A-Bypass for PhonePe.

### Steps (noob-friendly)

1. Add both sources in Sileo: **Sources → +** → `https://mastershivnath007.github.io/tweaks-repo/`
   and `https://ios.jjolano.me`. Refresh.
2. Install or update **PhonePeCompat** (`com.shivnath.phonepecompat`) to **0.2.0**.
3. Install or update **Shadow** (`me.jjolano.shadow`).
4. Open **Settings → Shadow → Applications → PhonePe** → turn PhonePe **on**, and
   enable **all hooks** (filesystem, URL schemes, environment variables, dynamic
   libraries, DeviceCheck).
5. Make sure PhonePe is **not blocked from tweak injection**: if you use Choicy,
   allow tweak injection for PhonePe (or turn Choicy off for PhonePe). Shadow and
   PhonePeCompat must both be injected into PhonePe.
6. **Respring** the device.
7. Open **PhonePe**. The "jailbreak detected" screen should be gone and the app
   should work normally, including after backgrounding.

### Working configuration (verified on device)

- `Shadow.dylib` is loaded into PhonePe; `/var/mobile/Library/Preferences/me.jjolano.shadow.plist`
  contains `com.phonepe.PhonePeApp` with `App_Enabled=true` and hooks on
  (`Hook_Filesystem`, `Hook_URLScheme`, `Hook_EnvVars`, `Hook_DynamicLibraries`,
  `Hook_DeviceCheck`); `Global_Enabled=false`, so only the apps you list in Shadow
  are affected.
- PhonePeCompat 0.2.0 installed; its filter targets `com.phonepe.PhonePeApp`.
- A-Bypass disabled for PhonePe.

### Troubleshooting

- **Shadow missing / not loading:** reinstall Shadow from `https://ios.jjolano.me`
  and respring. Verify `/Library/MobileSubstrate/DynamicLibraries/Shadow.dylib`
  exists (with `Shadow.plist` next to it); on TweakInject jailbreaks also check
  `/usr/lib/TweakInject/Shadow.dylib`. A `.disabled` suffix on the file means it is
  not loading.
- **Still "jailbreak detected":** open Settings → Shadow → Applications → PhonePe
  and confirm it is enabled with all hooks; toggle PhonePe off/on, respring, and
  reopen PhonePe (force-close it from the app switcher first). Check with Filza
  that `me.jjolano.shadow.plist` includes `com.phonepe.PhonePeApp`.
- **PhonePe crashes at launch:** A-Bypass is enabled for PhonePe — disable it for
  PhonePe (or uninstall A-Bypass), respring, reopen PhonePe.
- **Tweaks don't seem to inject:** Choicy (or another injection blocker) may be
  blocking tweak injection into PhonePe — allow injection for PhonePe.
- **Old package:** make sure you installed PhonePeCompat 0.2.0 from this source,
  not an old PhonePeDiag build.

## RailOne on iOS 14 (RailOneCompat 0.22.9 — full guide)

**Installing RailOneCompat 0.22.9 alone is enough.** RailOne (`org.cris.aikyam`)
must already be installed. On install the package's postinst locates
`Runner.app/Runner`, backs up the original once, and fixes it automatically:

- adds the `/usr/lib/libRailOneCompat.dylib` load command and fixes the two
  chained-fixup ordinals (missing libc++ symbol on iOS 14.3);
- applies the FairPlay encrypted-page workaround: sets
  `LC_ENCRYPTION_INFO_64` `cryptid=0` and restores the plaintext 4 KB page at
  offset `0x18000` (bundled in the package);
- re-signs the result with the original entitlements and installs it preserving
  owner/mode.

Tested: RailOne **2.1.86** (original Apple-signed iOS IPA), RailOneCompat 0.22.9,
iPhone 12 mini, iOS 14.3 (18C66), Taurine (rootful). Rootful only.

### Steps (noob-friendly)

1. Install RailOne (`org.cris.aikyam`) first and make sure the app is present
   (real install record from its IPA — see its README).
2. Add this source in Sileo and install/update **RailOneCompat** to **0.22.9**.
3. **Do NOT add any RailOne entries in 3DAppVersionSpoofer, Shadow, or
   !ABypass** (and do not enable A-Bypass for RailOne). No per-app bypass
   configuration is needed — the tweak and its install-time fix handle it.
4. Force-close RailOne if it is running, then open **RailOne** normally.

### Troubleshooting

- **App still crashes at launch:** reinstall RailOneCompat 0.22.9 (this re-runs
  the postinst) and check `/var/mobile/Library/Logs/RailOneCompat.log`. The
  original binary is backed up at `/var/root/railonecompat-backups/Runner.orig`;
  the bundled plaintext page is at
  `/usr/share/railonecompat/railone_page_0x18000.bin`.
- **Old version installed:** 0.22.1 or newer is required for the automatic
  FairPlay/page fix; older 0.21.x builds only added the load command and needed
  manual binary edits.
- **Don't mix with other RailOne bypass tweaks** (RailOneBypass /
  WARailOneBypass conflicts are declared by the package).

## WAMsgFix 1.0.3 (fork of 551UK/WAMsgFix 1.0.1)

Fixes ordinary WhatsApp messages stuck on one grey tick in **WhatsApp Messenger
25.1.80** (build 686433971). The 8860 (`rt_sender_reporting_token_version`) clamp
to `>= 2` is unchanged from upstream; this fork adds app-extension coverage
(files, images, videos), longer bounded install retries and a 1.0.3 send-queue
watchdog. Rootful deb only in this source; the rootless deb, release notes and
MIT license/attribution are on the [fork release page](https://github.com/MasterShivnath007/WAMsgFix/releases/tag/v1.0.3).

Tested: WhatsApp 25.1.80, iPhone 12 mini, iOS 14.3 (18C66), Taurine (rootful);
text, link, screenshot, small file and video.

Limits: WhatsApp Web companion login stays ~1/10 intermittent and is **not**
fixed by this tweak; after a failed scan force-quit and relaunch WhatsApp before
rescanning. The watchdog tracks only live enqueues while armed (persisted queue
state from before launch is not counted), fires only in the foreground, and
messages already stuck before install must be resent.

Install: add this source in Sileo and install/update **WAMsgFix**
(`uk.551.wamsgfix`) to **1.0.3** (or download the
[rootful deb](https://github.com/MasterShivnath007/WAMsgFix/releases/download/v1.0.3/WAMsgFix_1.0.3_rootful.deb)). Respring or fully close and reopen WhatsApp, then resend
stuck messages.

## Source files

- `pool/` — `.deb` packages
- `Packages`, `Packages.gz`, `Packages.bz2` — APT index
- `Release` — source metadata (Origin/Label: Shivnath Tweaks, Suite stable, Codename ios)

## Sponsor

If these help you, consider sponsoring: https://github.com/sponsors/MasterShivnath007
