import router from '@ohos.router';

@Entry
@Component
struct Index {
  @State hoverBtn: boolean = false

  build() {
    Stack() {
      Column() {
        Row() {
          Line()
            .width('30%')
            .height(1)
            .backgroundColor('#000000')
          Line()
            .width('30%')
            .height(1)
            .backgroundColor('#000000')
            .margin({ left: 8 })
        }
        .position({ x: 0, y: 60 })
        .width('100%')
        .justifyContent(FlexAlign.Center)

        Line()
          .width(1)
          .height('20%')
          .backgroundColor('#000000')
          .position({ left: 40, y: 120 })

        Line()
          .width(1)
          .height('20%')
          .backgroundColor('#000000')
          .position({ right: 40, bottom: 120 })

        Column({ space: 8 }) {
          Text('HARMONY')
            .fontSize(48)
            .fontWeight(FontWeight.Bold)
            .letterSpacing(8)
            .fontColor('#000000')

          Divider()
            .width('60%')
            .height(1)
            .backgroundColor('#000000')
            .margin({ top: 12, bottom: 12 })

          Text('极简线条风格界面')
            .fontSize(14)
            .fontWeight(FontWeight.Lighter)
            .letterSpacing(2)
            .fontColor('#333333')
        }
        .margin({ top: 120, bottom: 100 })

        Column({ space: 32 }) {
          Column({ space: 24 }) {
            Text('HOME')
              .fontSize(20)
              .letterSpacing(4)
              .fontWeight(FontWeight.Medium)
              .fontColor('#000000')

            Text('页面跳转功能示例')
              .fontSize(12)
              .letterSpacing(1)
              .fontColor('#666666')
          }
          .padding({ top: 60, bottom: 60 })
          .width('85%')
          .border({ width: 1, color: '#000000' })
          .borderRadius(0)

          Button() {
              Text('GO TO ABOUT')
                .fontSize(14)
                .letterSpacing(2)
                .fontWeight(FontWeight.Medium)
                .fontColor(this.hoverBtn ? '#FFFFFF' : '#000000')
            }
            .width('70%')
            .height(48)
            .backgroundColor(this.hoverBtn ? '#000000' : '#FFFFFF')
            .border({ width: 1, color: '#000000' })
            .borderRadius(0)
            .onHover((isHover: boolean) => {
              this.hoverBtn = isHover
            })
            .onClick(() => {
              router.pushUrl({
                url: 'pages/About'
              })
            })
            .scale({ x: this.hoverBtn ? 1.02 : 1, y: this.hoverBtn ? 1.02 : 1 })
            .animation({ duration: 200 })
        }
        .width('100%')
        .alignItems(HorizontalAlign.Center)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#FFFFFF')
    }
  }
}