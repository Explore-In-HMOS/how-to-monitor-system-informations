import { ArcList, ArcListItem, LengthMetrics, router, ArcListAttribute } from '@kit.ArkUI'

@Entry
@Component
struct Index {

  build() {
    Column(){
      Text('Device Dashboard')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding({top:20, bottom: 20})
      ArcList() {
          ArcListItem() {
            Button('Battery Page')
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/BatteryPage'
                })
              })
          }

          ArcListItem() {
            Button('Device Page')
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/DevicePage'
                })
              })
          }

          ArcListItem() {
            Button('Power Page')
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/PowerPage'
                })
              })
          }

          ArcListItem() {
            Button('Running Lock')
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/RunningLockPage'
                })
              })
          }

          ArcListItem() {
            Button('Thermal Page')
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/ThermalPage'
                })
              })
          }
      }.space(LengthMetrics.px(20))
      .margin({bottom : 70})
      .scrollBar(BarState.Off)
    }
    .padding(16)
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .height('100%')
  }
}