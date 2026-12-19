# Shivnath Tweaks — unified Sileo / Zebra / Cydia source

Single APT source for iOS 14 compatibility tweaks by **MasterShivnath007**
(rootful `iphoneos-arm`, tested on Taurine).

## Add in Sileo

sileo://source/ `https://mastershivnath007.github.io/tweaks-repo/`

or manually: Sileo -> Sources -> + -> `https://mastershivnath007.github.io/tweaks-repo/`
(Zebra / Cydia: add the same URL as a source).

## Packages

| Tweak | Package id | Version | What it does | Tested app |
|---|---|---|---|---|
| [SwiggyJBBypass](https://github.com/MasterShivnath007/swiggyjbbypass) ([deb](https://github.com/MasterShivnath007/swiggyjbbypass/releases/download/v0.0.4/com.shivnath.swiggyjbbypass_0.0.4_iphoneos-arm.deb)) | `com.shivnath.swiggyjbbypass` | 0.0.4 | Keeps Swiggy working normally on iOS 14.3. | Swiggy 5.0.7 |
| [AmazonCompat](https://github.com/MasterShivnath007/amazoncompat) ([deb](https://github.com/MasterShivnath007/amazoncompat/releases/download/v0.0.2-1/com.shivnath.amazoncompat_0.0.2-1_iphoneos-arm.deb)) | `com.shivnath.amazoncompat` | 0.0.2-1 | Keeps Amazon India working normally on iOS 14.3. | Amazon India 21.18.0 |
| [OlaCompat](https://github.com/MasterShivnath007/olacompat) ([deb](https://github.com/MasterShivnath007/olacompat/releases/download/v0.0.1-1/com.shivnath.olacompat_0.0.1-1_iphoneos-arm.deb)) | `com.shivnath.olacompat` | 0.0.1-1 | Keeps Ola working normally on iOS 14.3. | Ola 4.9.61 |
| [PhonePeCompat](https://github.com/MasterShivnath007/phonepecompat) ([deb](https://github.com/MasterShivnath007/phonepecompat/releases/download/v0.2.0/com.shivnath.phonepecompat_0.2.0_iphoneos-arm.deb)) | `com.shivnath.phonepecompat` | 0.2.0 | Keeps PhonePe working normally on iOS 14.3, including after backgrounding the app. | PhonePe 5.7.00 |
| [RailOneCompat](https://github.com/MasterShivnath007/railonecompat) ([deb](https://github.com/MasterShivnath007/railonecompat/releases/download/v0.21.1/com.shivnath.railonecompat_0.21.1_iphoneos-arm.deb)) | `com.shivnath.railonecompat` | 0.21.1 | Keeps RailOne working normally on iOS 14.3; patches and re-signs the app automatically on install. | RailOne 2.1.86 |

All packages are rootful only (no `/var/jb`, not for rootless jailbreaks).
Respring after installing. Full READMEs are on each linked GitHub repo.

## Source files

- `pool/` — `.deb` packages
- `Packages`, `Packages.gz`, `Packages.bz2` — APT index
- `Release` — source metadata (Origin/Label: Shivnath Tweaks, Suite stable, Codename ios)

## Sponsor

If these help you, consider sponsoring: https://github.com/sponsors/MasterShivnath007
