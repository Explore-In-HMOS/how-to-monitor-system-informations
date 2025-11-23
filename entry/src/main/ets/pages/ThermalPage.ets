import { thermal } from '@kit.BasicServicesKit';
@Builder
export function ThermalPageBuilder() {
  ThermalPage()
}
@Component
export struct ThermalPage {
  @State level: string = '';
  pathStack: NavPathStack = new NavPathStack()

  updateThermalInfo(){
   switch (thermal.getLevel()){
     case 0:
       this.level = 'COOL';
       break;
     case 1:
       this.level = 'NORMAL';
       break;
     case 2:
       this.level = 'WARM';
       break;
     case 3:
       this.level = 'HOT';
       break;
     case 4:
       this.level = 'OVERHEATED';
       break;
     case 5:
       this.level = 'WARNING';
       break;
     case 6:
       this.level = 'EMERGENCY';
       break;
     case 7:
       this.level = 'ESCAPE';
       break;
     default:
       this.level = 'Unknown';
       break;
   }
  }
  build() {
   NavDestination(){
    Column({space: 16}){
      Text('Thermal Management')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
      Button('Check Thermal Info')
        .fontSize(12)
        .onClick(() => {
          this.updateThermalInfo();
        })
      Text(`Thermal level: ${this.level}`)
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
})}
}