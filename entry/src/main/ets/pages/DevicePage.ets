import deviceInfo from '@ohos.deviceInfo';

@Entry
@Component
struct DevicePage {
  @State brand : string = '';
  @State model : string = '';
  @State product : string = '';
  @State apiVers : number = 0;
  @State hardware : string = '';
  @State osName : string = '';

  updateDeviceInfo(){
this.brand = deviceInfo.brand;
this.model = deviceInfo.productModel;
this.product = deviceInfo.marketName;
this.apiVers = deviceInfo.sdkApiVersion;
this.hardware = deviceInfo.hardwareModel;
this.osName = deviceInfo.osFullName;
  }
  build() {
    Column(){
      Text('Device Information')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
      Button('Check Device Info')
        .fontSize(12)
        .onClick(() =>{
          this.updateDeviceInfo()
        })
      Text(`Brand: ${this.brand}`)
        .fontSize(12)
      Text(`Model: ${this.model}`)
        .fontSize(12)
      Text(`Product Name: ${this.product}`)
        .fontSize(12)
      Text(`Hardware Model: ${this.hardware}`)
        .fontSize(12)
      Text(`API version: ${this.apiVers}`)
        .fontSize(12)
      Text(`OS: ${this.osName}`)
        .fontSize(12)
    }
    .padding(16)
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .height('100%')
  }
}