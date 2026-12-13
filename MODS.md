# MODS — exact diff vs stock Portal 2: Goldberg (Beta v1.04)

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to
the stock source. `apktool.yml` tracks versionCode (now 5) / versionName `Beta v1.04-gb4`.

## gb4 (current): visible fps counter + full portal render path

```
+touch_removebutton noclip            (gb3) wall-clip touch button removed
+touch_setcommand tduck +duck         (gb3) toggle-crouch -> HOLD crouch
+cl_showfps 0                         gb3's tiny counter off
+net_graph 1                          Source's inbuilt readout (fps/ping/loss/choke + graph)
+net_graphproportionalfont 1          larger proportional font (gb2's was the tiny fixed one)
+net_graphpos 1                       right side of screen
+fps_max 60 +fps_max_menu 60          60 fps cap
+r_dynamic 0                          dynamic lights off (Mali perf)
+portal_ghosts_disable 0              player 'ghosts' (model seen through portals) forced on
+r_shadows 1 +r_shadowmaxrendered 32 +r_shadowfromworldlights 1   shadows forced on
+r_portal_fastpath 0                  NEW: mobile portal fast path OFF - it culls the
                                     portal-view passes that draw the player model and
                                     ghost clones (the invisible-body bug). Costs some fps.
+snd_mixahead 0.05                    half audio mixahead latency
+engine_no_focus_sleep 0              no ~10fps throttle on Android touch focus blips
```

Upstream-source research behind gb4 (P2ASW / p2go_src / GameNative — the projects
this port credits): `C_Portal_Player::DrawModel` draws the local player only while
`g_pPortalRender->IsRenderingPortal()`; `C_PortalGhostRenderable::ShouldDrawForThisView`
draws ghost clones in those same passes. The port's `r_portal_fastpath` (default 1)
culls those passes on mobile — that's why the body never showed. `cl_showfps`'s font
is vgui-scaled by the port's 0.75 render viewport with no text-scale cvar anywhere
in the binaries, so the readable counter is the netgraph with proportional font.

Escape hatches (priority order): put a cvar name in the launcher argv field → that
token's injection is skipped; or set it in the in-game console any time. Notable
toggles: `r_portal_fastpath 1` (perf back, body may vanish again),
`net_graphproportionalfont 0` (tiny counter), `cl_showfps 2` (wide smoothed line).

## Decompiled form (verified by jadx round-trip)

```java
String argv = "-game portal2 " + userArgs;
if (!argv.contains("touch_removebutton"))       argv = argv.concat(" +touch_removebutton noclip");
if (!argv.contains("touch_setcommand"))         argv = argv.concat(" +touch_setcommand tduck +duck");
if (!argv.contains("cl_showfps"))               argv = argv.concat(" +cl_showfps 0");
if (!argv.contains("net_graph"))                argv = argv.concat(" +net_graph 1 +net_graphproportionalfont 1 +net_graphpos 1");
if (!argv.contains("fps_max"))                  argv = argv.concat(" +fps_max 60 +fps_max_menu 60");
if (!argv.contains("r_dynamic"))                argv = argv.concat(" +r_dynamic 0");
if (!argv.contains("portal_ghosts_disable"))    argv = argv.concat(" +portal_ghosts_disable 0 +r_shadows 1 +r_shadowmaxrendered 32 +r_shadowfromworldlights 1");
if (!argv.contains("r_portal_fastpath"))        argv = argv.concat(" +r_portal_fastpath 0");
if (!argv.contains("snd_mixahead"))             argv = argv.concat(" +snd_mixahead 0.05");
if (!argv.contains("engine_no_focus_sleep"))    argv = argv.concat(" +engine_no_focus_sleep 0");
setArgs(argv);
```

## Build

```
java -jar apktool.jar b <this tree> -o gb4-unsigned.apk
LD_LIBRARY_PATH=<sdk>/lib64 zipalign -f -p 4 gb4-unsigned.apk gb4-aligned.apk
apksigner sign --ks ggpg0-fs9.keystore ... gb4-aligned.apk
```

Release APK: `Portal2_Goldberg_v1.04_gb4.apk`
SHA-256 `0919e5aa19ba8878a28afb2cfc7fa728663f1bbc5f32833837f93db9332a5759`
(size 42,692,544 bytes)

## History

- **gb0** — clean rebuild of stock Beta v1.04, verified byte-stable, zero changes.
- **gb1** — `+cl_showfps 2 +host_speeds 2` argv injection (superseded).
- **gb2** — 60fps cap, netgraph readout, mixahead/focus-sleep fixes (superseded).
- **gb3** — touch hold-controls (noclip removed, tduck toggle->hold), cl_showfps 1,
  r_dynamic 0, ghosts+shadows forced (superseded).
- **gb4** — current: netgraph proportional readout + r_portal_fastpath 0.
