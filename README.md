> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-monitor-system-informations/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How to monitor system informations

Device dasboard is a codelab project that demonstrating key device management APIs:battery info,device info,power info,running locks, and thermal info.

# Preview

<div>
  <img src="screenshots/2.png" width="24%" >
  <img src="screenshots/3.png" width="24%" >
  <img src="screenshots/5.png" width="24%" >
  <img src="screenshots/6.png" width="24%" >
</div>

# Use Cases

- Check battery status.
- Read device information.
- Monitor power info.
- Acquire & release running locks.
- Monitor thermal info.

# Tech Stack
- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS 6.0.0 Beta3
- **Tools**: DevEco Studio 6.0.0.828
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.BasicServicesKit`
    - `@ohos.batteryInfo`
    - `@ohos.runningLock`
    - `@ohos.power`
    - `@ohos.deviceInfo`

## Required Permissions

- `##ohos.permission.RUNNING_LOCK`

# Directory Structure

```
entry/
├── src/main/
├── src/main/ets/
│ ├── entryability/
│ │ └── EntryAbility.ets
│ │
│ ├── entrybackupability/
│ │ └── EntryBackupAbility.ets
│ │
│ ├── pages/
│ │ ├── BatteryPage.ets
│ │ ├── DevicePage.ets
│ │ ├── PowerPage.ets
│ │ ├── RunningLockPage.ets
│ │ ├── ThermalPage.ets
│ │ ├── Index.ets
│ │
```

# Constraints and Restrictions

## Suported Devices

- Huawei Watch 5

# License

**Device Dashboard** is distributed under the terms of the MIT License

See the [LICENSE](./LICENSE) for more information.



