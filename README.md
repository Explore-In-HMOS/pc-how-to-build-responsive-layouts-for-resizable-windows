> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/pc-how-to-build-responsive-layouts-for-resizable-windows/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Build Responsive Layouts For Resizable Windows

This HarmonyOS PC sample demonstrates responsive layouts for resizable desktop windows built with ArkTS and ArkUI. A records workspace measures its window in vp, switches between three, two and one pane at width breakpoints, keeps the selected record and the list position across every change, and lays out its detail cards with GridRow and GridCol.

# Preview

<div>
  <img src="screenshots/1.png" width="24%" />
  <img src="screenshots/2.png" width="24%" />
  <img src="screenshots/3.png" width="24%" />
  <img src="screenshots/4.png" width="24%" />
</div>

# Use Cases

- Listen to window size changes and convert px to vp with the display density
- Define width breakpoints for compact, medium, expanded and wide windows
- Collapse the folder pane first and the list pane second as the window narrows
- Keep the selection and scroll position when the layout changes
- Lay out detail cards with GridRow and GridCol based on the pane width
- Test the layout against a viewport matrix of window sizes

# Technology

## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS Stage Model
- **Tools**: DevEco Studio, Hvigor
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.AbilityKit`
    - `@kit.BasicServicesKit`
    - `@kit.PerformanceAnalysisKit`
    - `@kit.CoreFileKit`

## Required Permissions

- None

# Directory Structure

```
entry/
|   src/
|       main/
│   module.json5
│
├───ets
│   ├───common
│   │       Logger.ets
│   │
│   ├───entryability
│   │       EntryAbility.ets
│   │
│   ├───entrybackupability
│   │       EntryBackupAbility.ets
│   │
│   ├───model
│   │       Breakpoint.ets
│   │       Records.ets
│   │
│   ├───pages
│   │       Index.ets
│   │
│   └───services
│           WindowSize.ets

```

# Constraints and Restrictions

## Supported Device

- HUAWEI MateBook Pro S (HarmonyOS PC, 2in1)
- HarmonyOS PC (2in1) devices

# License

**How To Build Responsive Layouts For Resizable Windows** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.
