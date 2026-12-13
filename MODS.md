# MODS — exact diff vs stock Portal 2: Goldberg (Beta v1.04)

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to
the stock source. `apktool.yml` bumps versionCode 2 → 4 / versionName → `Beta v1.04-gb3`.

## gb3 (current): touch controls, perf, character/shadow fixes

Tokens are appended to the launch argv if (and only if) the user's own args don't
already mention the name:

```
+touch_removebutton noclip          remove the wall-clip (noclip) touch button
+touch_setcommand tduck +duck       toggle-crouch button -> HOLD crouch
+cl_showfps 1                       Source's small inbuilt fps counter
+net_graph 0                        gb2 netgraph readout off
+fps_max 60 +fps_max_menu 60        60 fps cap (device config was forcing 30)
+r_dynamic 0                        dynamic lights off (biggest Mali perf saver)
+portal_ghosts_disable 0            player model through portals forced on
+r_shadows 1 +r_shadowmaxrendered 32 +r_shadowfromworldlights 1   shadows forced on
+snd_mixahead 0.05                  half audio mixahead latency
+engine_no_focus_sleep 0            no ~10fps throttle on Android touch focus blips
```

Notes from binary analysis (ARM64 disassembly of libclient.so):
- The touch layout is hardcoded in `CTouchPanel`'s ctor (14 `AddButton` calls).
  The `noclip` button ran `sv_cheats 1; noclip`; `tduck` used `;+duck` whose
  leading `;` makes it a toggle. `+` commands run after the ctor + cfg exec, so
  `touch_removebutton`/`touch_setcommand` reliably win over saved layouts.
- `cl_showfps 1` is the compact single-line counter; mode 2 (gb1) is the wide one.
- If the player model is still invisible through portals, the portal fast path
  (`r_portal_fastpath`, default 1) is skipping ghost draws on the GL driver;
  `+r_portal_fastpath 0` in the launcher argv restores it at some fps cost.

User escape hatches, in priority order:
1. Put a cvar/command name in the launcher's argv field → injection for that
   token is skipped (contains-check).
2. In-game console at any time.

## Decompiled form (verified by jadx round-trip)

```java
String argv = "-game portal2 " + userArgs;      // built by stock code
if (!argv.contains("touch_removebutton"))   argv = argv.concat(" +touch_removebutton noclip");
if (!argv.contains("touch_setcommand"))     argv = argv.concat(" +touch_setcommand tduck +duck");
if (!argv.contains("cl_showfps"))           argv = argv.concat(" +cl_showfps 1");
if (!argv.contains("net_graph"))            argv = argv.concat(" +net_graph 0");
if (!argv.contains("fps_max"))              argv = argv.concat(" +fps_max 60 +fps_max_menu 60");
if (!argv.contains("r_dynamic"))           argv = argv.concat(" +r_dynamic 0");
if (!argv.contains("portal_ghosts_disable")) argv = argv.concat(" +portal_ghosts_disable 0 +r_shadows 1 +r_shadowmaxrendered 32 +r_shadowfromworldlights 1");
if (!argv.contains("snd_mixahead"))         argv = argv.concat(" +snd_mixahead 0.05");
if (!argv.contains("engine_no_focus_sleep")) argv = argv.concat(" +engine_no_focus_sleep 0");
setArgs(argv);
```

## Build

```
java -jar apktool.jar b <this tree> -o gb3-unsigned.apk
LD_LIBRARY_PATH=<sdk>/lib64 zipalign -f -p 4 gb3-unsigned.apk gb3-aligned.apk
apksigner sign --ks ggpg0-fs9.keystore ... gb3-aligned.apk
```

Release APK: `Portal2_Goldberg_v1.04_gb3.apk`
SHA-256 `e6dac1da4d31f8c7ddb829b686b3f6f17488dc4f235180c6fdf3c750e829682d`
(size 42,717,120 bytes)

## History

- **gb0** — clean rebuild of stock Beta v1.04, verified byte-stable, zero changes.
- **gb1** — `+cl_showfps 2 +host_speeds 2` argv injection (superseded).
- **gb2** — 60fps cap, netgraph readout, mixahead/focus-sleep fixes (superseded).
- **gb3** — current (see above).
