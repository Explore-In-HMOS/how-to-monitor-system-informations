import { ArcList, ArcListItem, LengthMetrics, router, ArcListAttribute } from '@kit.ArkUI'

@Entry
@Component
struct Index {
  pathStack: NavPathStack = new NavPathStack()

  build() {
    Navigation(this.pathStack) {
    Column() {
      Text('Device Dashboard')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding({ top: 20, bottom: 20 })
      ArcList() {
        ArcListItem() {
          Button('Battery Page')
            .onClick(() => {
              this.pathStack.pushPathByName('batteryPage', null)
            })
        }

        ArcListItem() {
          Button('Device Page')
            .onClick(() => {
              this.pathStack.pushPathByName('devicePage', null)
            })
        }

        ArcListItem() {
          Button('Power Page')
            .onClick(() => {
              this.pathStack.pushPathByName('powerPage', null)
            })
        }

        ArcListItem() {
          Button('Running Lock')
            .onClick(() => {
              this.pathStack.pushPathByName('runningLockPage', null)
            })
        }

        ArcListItem() {
          Button('Thermal Page')
            .onClick(() => {
              this.pathStack.pushPathByName('thermalPage', null)
            })
        }
      }.space(LengthMetrics.px(20))
      .margin({ bottom: 70 })
      .scrollBar(BarState.Off)
    }

    .padding(16)
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .height('100%')
  }
    .hideTitleBar(true)
    .hideBackButton(true)
    .hideToolBar(true)
}
}