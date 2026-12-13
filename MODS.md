# MODS — exact diff vs stock Portal 2: Goldberg (Beta v1.04)

> **gb6 IS WITHDRAWN — it crashed on launch.** Root cause: the gb6 smali edit consumed
> the `new-instance p0, Ljava/lang/StringBuilder;` line, so the dex invoked
> `StringBuilder;-><init>` on p0 while it held a String → invalid dex → ART
> **VerifyError at class load**. jadx reported it (errors: 1) and it was wrongly
> dismissed as a decompiler quirk; dexdump/token checks passed because they cannot
> see register typing. **gb7 = gb6's argv with that line restored** + two new
> permanent build gates (dex invariant checker; jadx zero errors).

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to
the stock source. `apktool.yml` tracks versionCode (now 8) / versionName `Beta v1.04-gb7`.

## gb7 (current): the gb6 crash fix — argv identical to gb6

```smali
    :cond_scissor
    new-instance p0, Ljava/lang/StringBuilder;   # <-- the line gb6 lost; gb7 restores it
    const-string p1, "argv="
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
```

Decompiles (jadx, clean) to:

```java
if (!strConcat.contains("r_portalscissor")) strConcat = strConcat.concat(" +r_portalscissor 0");
Log.v("SRCAPK", "argv=" + strConcat);
setArgs(strConcat);
```

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to
the stock source. `apktool.yml` tracks versionCode (now 7) / versionName `Beta v1.04-gb6`.

## gb6 (WITHDRAWN - crashed): gb5 + r_portalscissor 0

`r_portalscissor` ships at **1** in this port (upstream ASW defaults it to 0). It gates a
`SetScissorRect()` around portal-view draws **inside the fastpath** (PortalRender.cpp
~line 1159). If the clip-space→viewport rect math is off on the mobile aspect ratio,
everything drawn in the portal view — including the player ghost model — is scissored
to a wrong rect and never reaches the screen. Setting it to 0 is the same safe
"un-cull" class as gb5's levers: no render-path switch, so it cannot crash like gb4.

```

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to
the stock source. `apktool.yml` tracks versionCode (now 6) / versionName `Beta v1.04-gb5`.

## gb5 (previous): revert gb4's crash, safe portal-cull levers, readable counter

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
+snd_mixahead 0.05                    half audio mixahead latency
+engine_no_focus_sleep 0              no ~10fps throttle on Android touch focus blips
+r_PortalTestEnts 0                  NEW: stop clipping entities against portal frustums in
                                     CClientLeafSystem::ExtractCulledRenderables — the main
                                     culler that discards player/ghost draws in portal views
+r_portal_use_pvs_optimization 0     NEW: stop culling portal views when portal outside PVS
+r_portal_use_complex_frustums 0     NEW: upstream help: "turn this off if you get odd visual
                                     bugs" — view-clip fix
+r_portal_fastpath_max_ghost_recursion 4   NEW: deeper nested ghost draws (default 2)
+r_portalscissor 0                     NEW gb6: portal-view scissor rect off (ships at 1 here,
                                       upstream ASW default 0); last safe cvar lever for
                                       blank-portal-view symptom on mobile aspect ratios
```

**Never ship `+r_portal_fastpath 0`.** gb4 did that and it crashed the game:
`r_portal_fastpath 0` switches `DrawPortalsUsingStencils()` to the legacy
`DrawPortalsUsingStencils_Old()` path, which this GLES port never exercises. The
fastpath (default 1) is the only stencil path validated on this device. The model
fix therefore disables the *culling* (the four levers above) instead of switching
the render path. All defaults decoded from `libclient.so` of this exact build;
`r_PortalTestEnts` and `r_portalsopenall` are RELEASE-flagged (0x4000) here, so
they are settable without sv_cheats.

Escape hatches (priority order): put a cvar name in the launcher argv field → that
token's injection is skipped; or set it in the in-game console any time. If the body
is still invisible after gb5, the next (native) lever is the ghost-creation distance
gate in `C_Prop_Portal::BuildPortalGhostRenderInfo` — see
[Portal2-Goldberg-NativePort](https://github.com/Kesurage/Portal2-Goldberg-NativePort).

## Decompiled form (verified by jadx round-trip)

```java
String argv = "-game portal2 " + userArgs;
if (!argv.contains("touch_removebutton"))     argv = argv.concat(" +touch_removebutton noclip");
if (!argv.contains("touch_setcommand"))       argv = argv.concat(" +touch_setcommand tduck +duck");
if (!argv.contains("cl_showfps"))             argv = argv.concat(" +cl_showfps 0");
if (!argv.contains("net_graph"))              argv = argv.concat(" +net_graph 1 +net_graphproportionalfont 1 +net_graphpos 1");
if (!argv.contains("fps_max"))                argv = argv.concat(" +fps_max 60 +fps_max_menu 60");
if (!argv.contains("r_dynamic"))              argv = argv.concat(" +r_dynamic 0");
if (!argv.contains("portal_ghosts_disable"))  argv = argv.concat(" +portal_ghosts_disable 0 +r_shadows 1 +r_shadowmaxrendered 32 +r_shadowfromworldlights 1");
if (!argv.contains("snd_mixahead"))           argv = argv.concat(" +snd_mixahead 0.05");
if (!argv.contains("engine_no_focus_sleep"))  argv = argv.concat(" +engine_no_focus_sleep 0");
if (!argv.contains("r_PortalTestEnts"))       argv = argv.concat(" +r_PortalTestEnts 0");
if (!argv.contains("r_portal_use_pvs_optimization")) argv = argv.concat(" +r_portal_use_pvs_optimization 0");
if (!argv.contains("r_portal_use_complex_frustums")) argv = argv.concat(" +r_portal_use_complex_frustums 0");
if (!argv.contains("r_portal_fastpath_max_ghost_recursion")) argv = argv.concat(" +r_portal_fastpath_max_ghost_recursion 4");
if (!argv.contains("r_portalscissor"))                 argv = argv.concat(" +r_portalscissor 0");
setArgs(argv);
```

## Build

```
java -jar apktool.jar b <this tree> -o gb5-unsigned.apk
LD_LIBRARY_PATH=<sdk>/lib64 zipalign -f -p 4 gb5-unsigned.apk gb5-aligned.apk
apksigner sign --ks ggpg0-fs9.keystore ... gb5-aligned.apk
```

Release APK: `Portal2_Goldberg_v1.04_gb7.apk`
SHA-256 `721941722a3ac12a4508b471eabed790c0d3d83b45a704e0a4a05da33ad90ea9`
(size 42,692,544 bytes)

## History

- **gb0** — clean rebuild of stock Beta v1.04, verified byte-stable, zero changes.
- **gb1** — `+cl_showfps 2 +host_speeds 2` argv injection (superseded).
- **gb2** — 60fps cap, netgraph readout, mixahead/focus-sleep fixes (superseded).
- **gb3** — touch hold-controls (noclip removed, tduck toggle->hold), cl_showfps 1,
  r_dynamic 0, ghosts+shadows forced (superseded).
- **gb4** — netgraph proportional counter + `r_portal_fastpath 0` → **crashed on
  device** (legacy stencil path); reverted.
- **gb5** — netgraph proportional counter + the four safe portal-cull levers; fastpath untouched.
- **gb6** — WITHDRAWN: crashed on launch (VerifyError — see header). argv was fine;
  the smali tail was not.
- **gb7** — current: gb6's argv, valid dex (tail restored). New permanent gates:
  `scripts/check_dex_invariants.py` + jadx zero errors, both required to pass.
  If a model is still invisible after gb7, the fix is native (ghost-creation distance
  gate in `C_Prop_Portal::BuildPortalGhostRenderInfo`) — see
  [Portal2-Goldberg-NativePort](https://github.com/Kesurage/Portal2-Goldberg-NativePort).
