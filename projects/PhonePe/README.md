# PhonePeCompat 0.2.0 (`com.shivnath.phonepecompat`)

iOS 14 compatibility fix for PhonePe on jailbroken iOS 14.3. Package id is `com.shivnath.phonepecompat`; older `com.shivnath.phonepediag`
installs are upgraded via `Conflicts` / `Replaces`. **0.2.0 adds the minimize → restore lock/blur fix** and is a clean
release with all diagnostic logging removed.

## Features

- Dismisses the **"App not supported" / force-update** alert that appears on
  relaunch, so the app opens normally.
- **Minimize → restore fix (0.2.0):** after backgrounding and restoring, PhonePe
  can leave a foreground `PPTouchIDAuthenticationViewController` / blur lock
  window over the app with "PhonePe Locked — relaunch the app to unlock". The
  tweak hides that window on `UIApplicationDidBecomeActive` and from the poll
  loop, restoring normal use without reinstalling.
- **HTML-stripped tiles:** server markup in home tiles (PhonePe / Explore /
  Invite) is rendered as plain text instead of raw `<...>` tags; raw-HTML tiles
  are hidden.
- **Version/build/iOS spoof:** the app and its requests see version
  `26.1127.00`, build `26112703`, and iOS `17.1`, so the update checks treat the
  build as current.

No diagnostic file logging, network logging, UI dumps or screenshots are
included in this release; hardcoded device container paths were removed.

## Requirements / install

- iOS 14.3 (tested), rootful jailbreak — Taurine tested. Not for rootless (`/var/jb`).
- MobileSubstrate / Substitute.
- Add `https://mastershivnath007.github.io/tweaks-repo/` in Sileo/Zebra, install
  **PhonePeCompat**, respring, then relaunch PhonePe.

Package: `com.shivnath.phonepecompat` 0.2.0 —
`com.shivnath.phonepecompat_0.2.0_iphoneos-arm.deb`. Filter: `com.phonepe.PhonePeApp`.

## Build from source

```
THEOS=$HOME/theos make clean package FINALPACKAGE=1
```
