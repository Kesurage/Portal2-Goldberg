# MODS — exact diff vs stock Portal 2: Goldberg (Beta v1.04)

One file is modified: `smali/com/valvesoftware/ValveActivity2.smali`, method
`initNatives(Context, Intent)`. Everything else — manifest, resources, all 35 native
libraries, `assets/extras_dir.vpk` — is byte-identical (or resource-equivalent) to the
stock source.

## What the mod does

Right before the final command line is handed to the engine (`setArgs`), two tokens
are appended if (and only if) the user's own launch args don't already mention them:

```
+cl_showfps 2     smoothed FPS counter in the corner of the screen
+host_speeds 2    Source frame profiler line:
                 "NN fps -- inp(x) sv(x) cl(x) render(x) snd(x) cl_dll(x)"
```

The `+` form executes after `config.cfg`, so the setting survives config overrides.
User escape hatches, in priority order:

1. Put `cl_showfps` or `host_speeds` in the launcher's "Command-line arguments" field
   → injection is skipped for that token (contains-check).
2. In-game console: `cl_showfps 0` / `host_speeds 0` at any time.

## Decompiled form (verified by jadx round-trip)

```java
String argv = "-game portal2 " + userArgs;      // built by stock code
if (!argv.contains("cl_showfps"))  argv = argv.concat(" +cl_showfps 2");
if (!argv.contains("host_speeds")) argv = argv.concat(" +host_speeds 2");
Log.v("SRCAPK", "argv=" + argv);
setArgs(argv);
```

## Why (design notes)

- The FPS display was requested by the user; `host_speeds 2` doubles as the
  diagnostic for any remaining performance complaints — it shows whether a frame is
  lost to render, client dll, server, or sound, on-screen, with no extra tooling.
- It is Java-layer only: no engine binary is touched, so the port's known-good
  rendering/lighting behavior is preserved exactly (see README, modification policy).
- Idempotent by construction; no state is persisted, no prefs are written.

## What was deliberately NOT carried over from the old Ggpg0 line

- Fullscreen/notch adaptation hacks — the Goldberg `SDLActivity` already implements
  sticky immersive mode (SDK 19+) and `layoutInDisplayCutoutMode = SHORT_EDGES`
  (SDK 28+).
- All engine lighting/brightness binary patches — that chain of patches was the
  source of the previous regressions; this base's engine binaries stay stock.
