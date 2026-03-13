import router from '@ohos.router';

@Component
struct CheckLine {
  build() {
    Stack() {
      Line()
        .width(10)
        .height(1)
        .rotate({ angle: -45 })
        .backgroundColor('#000000')
        .position({ x: 0, y: 3 })
      Line()
        .width(16)
        .height(1)
        .rotate({ angle: 45 })
        .backgroundColor('#000000')
        .position({ x: 4, y: 0 })
    }
    .width(20)
    .height(12)
  }
}

@Entry
@Component
struct About {
  @State hoverBtn: boolean = false

  build() {
    Stack() {
      Column() {
        Line()
          .width('25%')
          .height(1)
          .backgroundColor('#000000')
          .position({ left: 0, y: 60 })
        Line()
          .width('25%')
          .height(1)
          .backgroundColor('#000000')
          .position({ right: 0, y: 60 })

        Line()
          .width(1)
          .height('15%')
          .backgroundColor('#000000')
          .position({ left: 60, bottom: 160 })

        Line()
          .width(1)
          .height('15%')
          .backgroundColor('#000000')
          .position({ right: 60, top: 160 })

        Column({ space: 8 }) {
          Text('ABOUT')
            .fontSize(48)
            .fontWeight(FontWeight.Bold)
            .letterSpacing(8)
            .fontColor('#000000')

          Divider()
            .width('60%')
            .height(1)
            .backgroundColor('#000000')
            .margin({ top: 12, bottom: 12 })

          Text('功能特性说明')
            .fontSize(14)
            .fontWeight(FontWeight.Lighter)
            .letterSpacing(2)
            .fontColor('#333333')
        }
        .margin({ top: 120, bottom: 80 })

        Column({ space: 32 }) {
          Column({ space: 24 }) {
            Text('FEATURES')
              .fontSize(20)
              .letterSpacing(4)
              .fontWeight(FontWeight.Medium)
              .fontColor('#000000')

            Column({ space: 16 }) {
              Row({ space: 16 }) {
                CheckLine()
                Text('原生鸿蒙ArkTS开发')
                  .fontSize(14)
                  .letterSpacing(1)
                  .fontColor('#333333')
              }
              .width('100%')
              .justifyContent(FlexAlign.Start)
              .padding({ left: 40 })

              Row({ space: 16 }) {
                CheckLine()
                Text('页面路由跳转功能')
                  .fontSize(14)
                  .letterSpacing(1)
                  .fontColor('#333333')
              }
              .width('100%')
              .justifyContent(FlexAlign.Start)
              .padding({ left: 40 })

              Row({ space: 16 }) {
                CheckLine()
                Text('极简黑白线条设计')
                  .fontSize(14)
                  .letterSpacing(1)
                  .fontColor('#333333')
              }
              .width('100%')
              .justifyContent(FlexAlign.Start)
              .padding({ left: 40 })

              Row({ space: 16 }) {
                CheckLine()
                Text('流畅微交互动效')
                  .fontSize(14)
                  .letterSpacing(1)
                  .fontColor('#333333')
              }
              .width('100%')
              .justifyContent(FlexAlign.Start)
              .padding({ left: 40 })
            }
          }
          .padding({ top: 50, bottom: 50 })
          .width('85%')
          .border({ width: 1, color: '#000000' })
          .borderRadius(0)

          Button() {
              Text('BACK TO HOME')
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
              router.back()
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