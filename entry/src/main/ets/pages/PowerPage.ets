import power from '@ohos.power';

@Builder
export function PowerPageBuilder() {
  PowerPage()
}

@Component
export struct PowerPage {
  @State isActive: boolean = false
  @State isStandby: boolean = false
  @State currentMode : string = ''
  pathStack: NavPathStack = new NavPathStack()

  updatePowerInfo(){
    this.isActive = power.isActive();
    this.isStandby = power.isStandby();
    switch (power.getPowerMode()){
      case 600:
        this.currentMode = 'Standard'
        break;
      case 601:
        this.currentMode = 'Power Saving'
        break;
      case 602:
        this.currentMode = 'Performance'
        break;
      case 603:
        this.currentMode = 'Ultra Power Saving'
        break;
      default:
        this.currentMode = 'Unknown'
        break;

    }
  }
  build() {
    NavDestination(){
    Column(){
      Text('Power Management')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
      Button('Check Power Info')
        .fontSize(12)
        .onClick(() =>{
          this.updatePowerInfo()
        })
      Text(`Is Active: ${this.isActive}`)
        .fontSize(12)
      Text(`Is Standby: ${this.isStandby}`)
        .fontSize(12)
      Text(`Power Mode: ${this.currentMode}`)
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