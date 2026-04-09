@Preview
@ComponentV2
export struct Card {
  @Param message: string = ''
  @Param title: string = 'Card'
  @BuilderParam renderContent?: () => void;

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Column() {
        if (this.renderContent) {
          this.renderContent()
        } else {
          Text(this.message)
            .height(20)
            .width(300)
            .align(Alignment.Center)
        }
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .borderRadius(10)
      .border({ width: 1, color: Color.Gray })

      Text(this.title)
        .height(20)
        .fontSize(20)
        .fontColor(Color.Gray)
        .margin({ top: -11, left: 10 })
        .backgroundColor(Color.White)
    }
    .width('100%')
    .padding({ top: 10, bottom: 10, })
  }
}