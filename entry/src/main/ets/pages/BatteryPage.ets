import batteryInfo from '@ohos.batteryInfo';

@Builder
export function BatteryPageBuilder() {
  BatteryPage()
}
@Component
export struct BatteryPage {
  @State soc: string = '';
  @State charging: string = '';
  @State health: string = '';
  @State pluggedType: string = '';
  @State capacityLevel: string = '';
  pathStack: NavPathStack = new NavPathStack()

  updateBatteryInfo() {
    this.soc = batteryInfo.batterySOC + '%'
    switch (batteryInfo.batteryCapacityLevel){
      case 1:
        this.capacityLevel = 'Full';
        break;
      case 2:
        this.capacityLevel = 'High';
        break;
      case 3:
        this.capacityLevel = 'Normal';
        break;
      case 4:
        this.capacityLevel = 'Low';
        break;
      case 5:
        this.capacityLevel = 'Warning';
        break;
      case 6:
        this.capacityLevel = 'Critical';
        break;
      case 7:
        this.capacityLevel = 'Shutdown';
        break;
      default:
        this.capacityLevel = 'Unknown';
        break;
    }
    switch (batteryInfo.chargingStatus){
      case 0:
        this.charging = 'Unknown';
        break;
      case 1:
        this.charging = 'Charging';
        break;
      case 2:
        this.charging = 'No Charging';
        break;
      case 3:
        this.charging = 'Full';
        break;
      default:
        this.charging = 'Unknown';
        break
    }
    switch (batteryInfo.pluggedType){
      case 0:
        this.pluggedType = 'NONE';
        break;
      case 1:
        this.pluggedType = 'AC';
        break;
      case 2:
        this.pluggedType = 'USB';
        break;
      case 3:
        this.pluggedType = 'WIRELESS';
        break;
      default:
        this.pluggedType = 'Unknown';
        break;
    }
    switch (batteryInfo.healthStatus){
      case 0:
        this.health = 'UNKNOWN';
        break;
      case 1:
        this.health = 'GOOD';
        break;
      case 2:
        this.health = 'OVERHEAT';
        break;
      case 3:
        this.health = 'OVERVOLTAGE';
        break;
      case 4:
        this.health = 'COLD';
        break;
      case 5:
        this.health = 'DEAD';
        break;
       default:
          this.health = 'UNKNOWN';
          break
    }
  }
  build() {
    NavDestination() {
      Column({ space: 6 }) {
        Text('Battery Information')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Button('Check Battery Info')
          .fontSize(12)
          .onClick(() => {
            this.updateBatteryInfo()
          })
        Text(`Level: ${this.soc}`)
          .fontSize(12)
        Text(`Charging: ${this.charging}`)
          .fontSize(12)
        Text(`Health: ${this.health}`)
          .fontSize(12)
        Text(`Plugged Type: ${this.pluggedType}`)
          .fontSize(12)
        Text(`Capacity Level: ${this.capacityLevel}`)
          .fontSize(12)
      }
      .padding(16)
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .height('100%')
    }
    .hideBackButton(true)
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}