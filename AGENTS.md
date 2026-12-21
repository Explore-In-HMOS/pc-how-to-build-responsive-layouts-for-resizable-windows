# How To Build Responsive Layouts For Resizable Windows

HarmonyOS PC codelab: a records workspace that measures its window in vp and switches between three, two and one pane, keeps the selected record and list position across changes, and lays out detail cards with `GridRow`/`GridCol`. Buttons resize the window to preset sizes or maximize it. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | HarmonyOS PC, `deviceTypes: ["2in1"]` |
| Language | ArkTS with ArkUI, Stage model |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`) |
| Kits | ArkUI (`window`, `display`), Ability Kit, Basic Services Kit |
| Permissions | None |
| Tested on | HUAWEI MateBook Pro S and other HarmonyOS PC (2in1) devices |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | Folder, list and detail panes, preset buttons, status bar |
| `entry/src/main/ets/model/Breakpoint.ets` | Breakpoint thresholds, `breakpointFor`, `paneCount`, `VIEWPORT_MATRIX` presets |
| `entry/src/main/ets/services/WindowSize.ets` | Singleton: `windowSizeChange` listener, px to vp, `resizeVp`, `maximize` |
| `entry/src/main/ets/entryability/EntryAbility.ets` | Attaches and detaches `WindowSize` |
| `entry/src/main/ets/model/Records.ets` | `DeskRecord`, folders and 60 sample records |
| `entry/src/main/ets/common/Logger.ets` | `hilog` wrapper |

## Breakpoints

| Breakpoint | Window width | Panes |
|---|---|---|
| Compact | below 600 vp | 1 (list or detail) |
| Medium | 600 to 999 vp | 2 (list, detail) |
| Expanded | 1000 to 1439 vp | 3 (folders, list, detail) |
| Wide | 1440 vp and up | 3, wider folder pane |

- `WindowSize` publishes `windowWidthVp` and `windowHeightVp` to `AppStorage`; the page reads them with `@StorageProp` and `@Watch`.
- Window APIs use px, the layout uses vp: convert with the display density, which is read once in `attach`.
- `selectedId`, `showDetailInCompact` and `firstIndex` live in the page, not in a pane, so they survive a layout change; the list restores its position with `initialIndex`.
- The detail `GridRow` uses `BreakpointsReference.ComponentSize`, so its columns follow the pane width, not the window width.
- The minimum window is 480 x 480 (`module.json5`); keep it below 600 or the compact layout becomes unreachable.

## Build and run

1. Open the repository root in DevEco Studio 6.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a HarmonyOS PC or the 2in1 emulator; use the preset buttons and drag the window edge across each breakpoint.

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
