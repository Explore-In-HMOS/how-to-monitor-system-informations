# How To Monitor System Informations

HarmonyOS smart watch codelab, a device dashboard: an `ArcList` menu opens five pages through `Navigation`: battery (level, capacity level, charging status, plug type, health from `batteryInfo`), device information (brand, model, market name, API version, hardware model, OS name from `deviceInfo`), power (active, standby, power mode from `power`), running lock (create, hold, release and check a `runningLock`) and thermal level (`thermal.getLevel`). Values are read on demand with a button. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), round screen, `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, `Navigation` with a `routerMap` |
| SDK | HarmonyOS 6.0.0(20), target and compatible (`build-profile.json5`); hvigor model 6.0.0 |
| Kits | Basic Services Kit (`@ohos.batteryInfo`, `@ohos.deviceInfo`, `@ohos.power`, `@ohos.runningLock`, `thermal`), ArkUI (`ArcList`) |
| Permissions | `ohos.permission.RUNNING_LOCK` |
| SysCap | `entry/src/main/syscap.json` adds `SystemCapability.PowerManager.ThermalManager` for the wearable |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | `ArcList` menu, `pushPathByName` to the five routes |
| `entry/src/main/ets/pages/BatteryPage.ets` | `batteryInfo` fields mapped to text |
| `entry/src/main/ets/pages/DevicePage.ets` | `deviceInfo` fields |
| `entry/src/main/ets/pages/PowerPage.ets` | `power.isActive`, `isStandby`, `getPowerMode` |
| `entry/src/main/ets/pages/RunningLockPage.ets` | `RunningLockTest` helper: `PROXIMITY_SCREEN_CONTROL` lock, `hold(500)`, `unhold`, `isHolding` |
| `entry/src/main/ets/pages/ThermalPage.ets` | `thermal.getLevel` mapped to COOL ... ESCAPE |
| `entry/src/main/resources/base/profile/route_map.json` | Route names (`batteryPage`, `devicePage`, `powerPage`, `runningLockPage`, `thermalPage`) to builders |

## Gotchas

- `runningLock.create` is asynchronous; the first "Acquire" tap reads `isHolding` before the lock exists, so it shows `false`. `hold(500)` also releases the lock after 500 ms.
- `PROXIMITY_SCREEN_CONTROL` needs a proximity sensor; check `runningLock.isSupported` before using it on another device.
- A new page needs a `@Builder` function and an entry in `route_map.json`.

## Build and run

1. Open the repository root in DevEco Studio 6.0.0 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch; battery, power and thermal values are only meaningful on a real device. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
