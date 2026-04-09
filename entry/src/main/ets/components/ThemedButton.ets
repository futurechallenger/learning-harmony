@Preview
@ComponentV2
export struct ThemedButton {
  @Param message: string = "Hello ThemedButton";
  @Event handleClick?: () => void = () => {};

  build() {
    Row() {
      Text(this.message).onClick(() => {
        this.handleClick?.();
      });
    }
    .justifyContent(FlexAlign.Center)
    .alignItems(VerticalAlign.Center)
    .width('100%')
    .height(60)
    .padding(20)
    .borderColor(Color.Blue)
    .borderWidth(1)
    .borderRadius(30)
  }
}