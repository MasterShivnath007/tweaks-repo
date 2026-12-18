# Shivnath Tweaks — unified Sileo / Zebra / Cydia source

Single APT repository for all tweaks by **MasterShivnath007** (rootful
`iphoneos-arm`, iOS 14.x / Taurine tested).

## Add in Sileo

`sileo://source/https://mastershivnath007.github.io/tweaks-repo/`

or manually: Sileo -> Sources -> + -> `https://mastershivnath007.github.io/tweaks-repo/`
(Zebra / Cydia: add the same URL as a source).

## Packages

| Package | Version | Description |
|---|---|---|
| `com.shivnath.swiggyjbbypass` (SwiggyJBBypass) | 0.0.4 | Swiggy 5.0.7 jailbreak-detection compatibility fix + update-banner suppression on iOS 14.3 |
| `com.shivnath.amazoncompat` (AmazonCompat) | 0.0.2-1 | iOS 14 compatibility fix for Amazon India 21.18.0 (build 574585.0) + version/iOS spoof + JB bypass |
| `com.shivnath.olacompat` (OlaCompat) | 0.0.1-1 | iOS 14 compatibility fix for Ola 4.9.61 (TLS pinning bypass + synthetic 200 for retired root probe + JB bypass) |
| `com.shivnath.etmoneycompat` (ETMoneyCompat) | 0.0.1-1 | iOS 14 compatibility fix for ET Money 5.3.31 (drops NetworkManager force-update notification on HTTP 405/409, blocks ForceUpdateView, version spoof 5.10.03/9999, JB probe bypass) |
| `com.shivnath.phonepecompat` (PhonePeCompat) | 0.2.0 | iOS 14 compatibility fix for PhonePe: dismisses "App not supported" on relaunch, clears the minimize → restore TouchID/blur lock window, strips server HTML from tiles, version/build/iOS spoof |
| `com.shivnath.railonecompat` (RailOneCompat) | 0.20.0 | RailOne jailbreak-detection compatibility fix (IOSSecuritySuite/AppProtectt/CYF/RJSniffer) + AppProtect gate dismissal; installs the libRailOneCompat libc++ shim for the patched Runner binary |

All packages are rootful only (no `/var/jb`, not for rootless jailbreaks).

## Projects

Full source, build files and direct downloads:

- [PhonePeCompat](https://github.com/MasterShivnath007/phonepecompat) ([Pages preview](projects/PhonePe/)) — [`com.shivnath.phonepecompat_0.2.0_iphoneos-arm.deb`](pool/com.shivnath.phonepecompat_0.2.0_iphoneos-arm.deb)
- [RailOneCompat](https://github.com/MasterShivnath007/railonecompat) ([Pages preview](projects/RailOneCompat/)) — [`com.shivnath.railonecompat_0.20.0_iphoneos-arm.deb`](pool/com.shivnath.railonecompat_0.20.0_iphoneos-arm.deb)

## Old per-tweak sources (still work)

- https://mastershivnath007.github.io/swiggyjbbypass-repo/
- https://mastershivnath007.github.io/amazoncompat-repo/

These now mirror the same package list; new installs should use the unified URL above.

## Repository layout

- `pool/` — `.deb` packages
- `Packages`, `Packages.gz`, `Packages.bz2` — APT index
- `Release` — source metadata (Origin/Label: Shivnath Tweaks, Suite stable, Codename ios)

## Sponsor

If this tweak helps you, consider sponsoring: https://github.com/sponsors/MasterShivnath007
