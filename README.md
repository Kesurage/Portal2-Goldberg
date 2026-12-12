# Portal2-Goldberg — Portal 2: Goldberg Android port (clean re-engineered base)

**What this is:** the clean, smali-editable source tree of the **Portal 2: Goldberg**
Android port (`com.valvesoftware.portal2g`, Beta v1.04) — the most stable Portal 2
Android port — rebuilt reproducibly from the user-provided `Portal 2 Goldberg_src.zip`
(Apktool M decode). This repo **supersedes the p2go-based `Ggpg0` line**: that base
had unsolvable lighting/performance regressions introduced by binary patching; this
one starts from a working stock port and only ever touches the Java layer unless a
native change is proven necessary.

## Repo layout

```
AndroidManifest.xml    decoded manifest (pkg com.valvesoftware.portal2g, minSdk 17, target 24)
apktool.yml           build metadata (apktool 3.x; use `apktool b` on this root)
res/                  launcher UI resources (en/ru/zh-CN/zh-TW)
smali/                classes.dex as smali — the ONLY modified layer (see MODS.md)
lib/arm64-v8a/        35 prebuilt native libs — byte-identical to the stock port, never patched
assets/               extras_dir.vpk (extracted to app files on first launch)
original/             the un-decoded original manifest, kept for reference
```

## Build (reproducible)

```bash
apktool b . -o gb1-unsigned.apk
zipalign -f -p 4 gb1-unsigned.apk gb1-aligned.apk
apksigner sign --ks ggpg0-fs9.keystore --ks-key-alias ggpg0 --ks-pass pass:... \
  --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled false \
  --out Portal2_Goldberg_v1.04_gb1.apk gb1-aligned.apk
```

Toolchain used: apktool 3.0.3, Android SDK build-tools zipalign/apksigner (0.9),
OpenJDK 21. Current release APK:

```
Portal2_Goldberg_v1.04_gb1.apk
SHA-256: c18736c85a51ddfe809dab1bdc088320d2980915a91cc8dbe033b228f839e691
```

Signed with the same fs9 keystore as the previous builds (cert SHA-256 `c16523a9…`),
v1+v2, zipaligned. Different package name from the old builds, so it installs
alongside them — remove the old app manually once satisfied.

## Game data

Set the "Path to game resources" in the launcher to your Portal 2 files
(default `/sdcard/srceng`). First launch extracts `assets/extras_dir.vpk`
automatically. Requires WRITE_EXTERNAL_STORAGE (granted on first run).

## Modification policy

1. Java/smali layer edits only, unless a native defect is proven by measurement.
2. Every build is content-verified against its base: all native libs + assets must be
   byte-identical, resources must round-trip, the dex patch must decompile back to
   the intended Java.
3. See `MODS.md` for the exact, current diff vs stock.

## Credits

- Portal 2: Goldberg port by Shurik(@Shurik92930044), Dobrui Kola(@UxyOy),
  EgoSHi(@EgoSHi228) — see the in-app About dialog.
- nillerusr's srceng Android porting work (launcher lineage).
- Valve — Source engine, Portal 2.
- Not for commercial use.
