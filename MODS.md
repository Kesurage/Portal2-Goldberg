# MODS — exact diff vs stock Portal 2: Goldberg (Beta v1.04)

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to the
stock source. `apktool.yml` bumps versionCode 2 → 3 / versionName → `Beta v1.04-gb2`.

## gb2 (current): performance + small right-side fps readout

Right before the command line is handed to the engine (`setArgs`), tokens are appended
if (and only if) the user's own launch args don't already mention the cvar:

```
+cl_showfps 0                            hide the big hardcoded top-left counter
+net_graph 1                             small "fps: NNN  var: X ms" readout instead
+net_graphpos 1                          draw it on the right side (0=left, 2=center)
+net_graphproportionalfont 0             tiny fixed-width font, not the big one
+fps_max 60 +fps_max_menu 60             raise frame cap (device config was capping to 30)
+snd_mixahead 0.05                       halve audio mixahead latency (default 0.1)
+engine_no_focus_sleep 0                 no ~10fps throttle when Android blips window focus
```

Why these: the captured engine.log contained *"sv_cheats is 0 and fps_max is being
limited to a minimum of 30"* — the game ran at 30 fps, which is the main cause of the
swipe-look stutter. `cl_showfps`'s panel draws at a hard-coded (2,2) with the large
`MenuLarge` font (verified by disassembling `CFPSPanel::Paint` in libclient.so), so it
cannot be moved/shrunk via config; the netgraph readout can. `engine_no_focus_sleep 0`
removes the frame-loop sleep that Android focus blips trigger during touch swipes.

Removed from gb1: `+host_speeds 2` (the log showed `Unknown command "host_speeds"` —
pure spam) and `+cl_showfps 2`.

Deliberately NOT forced:
- `mat_queue_mode` — default `-1` resolves to the port's tuned queue mode; forcing `2`
  (queued multithreaded) is a known artifact/stability risk on Mali GLES drivers.
- `mat_vsync` — already `0` by default.

User escape hatches, in priority order:
1. Put a cvar name (e.g. `fps_max`) in the launcher's argv field → injection for that
   token is skipped (contains-check).
2. In-game console at any time (`net_graph 0`, `fps_max 0`, ...).

## Decompiled form (verified by jadx round-trip)

```java
String argv = "-game portal2 " + userArgs;      // built by stock code
if (!argv.contains("cl_showfps"))          argv = argv.concat(" +cl_showfps 0");
if (!argv.contains("net_graph"))           argv = argv.concat(" +net_graph 1 +net_graphpos 1 +net_graphproportionalfont 0");
if (!argv.contains("fps_max"))             argv = argv.concat(" +fps_max 60 +fps_max_menu 60");
if (!argv.contains("snd_mixahead"))        argv = argv.concat(" +snd_mixahead 0.05");
if (!argv.contains("engine_no_focus_sleep")) argv = argv.concat(" +engine_no_focus_sleep 0");
setArgs(argv);
```

## Build

```
java -jar apktool.jar b <this tree> -o gb2-unsigned.apk
zipalign -f -p 4 gb2-unsigned.apk gb2-aligned.apk
apksigner sign --ks ggpg0-fs9.keystore ... gb2-aligned.apk
```

Release APK: `Portal2_Goldberg_v1.04_gb2.apk`
SHA-256 `9b08bc09cc424b85c8df9a5fe258c927c46dcce7d842efea1c33782c9d772540`
(size 42,717,120 bytes)

## History

- **gb0** — clean rebuild of stock Beta v1.04, verified byte-stable, zero changes.
- **gb1** — `+cl_showfps 2 +host_speeds 2` argv injection (superseded).
- **gb2** — current (see above).
