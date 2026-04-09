@Preview
@ComponentV2
export struct PopupSamples {
  build() {
    NavDestination() {
      Column() {
        Text('PopupSamples')
      }
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .width('100%')
      .height('100%')
    }
  }
}