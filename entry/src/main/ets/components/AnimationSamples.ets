@Preview
@ComponentV2
export struct AnimationSamples {
  @Local selectedTabIndex: number = 0
  @Local messageY1: number = 100
  @Local messageY2: number = 100
  @Local messageY3: number = 100

  build() {
    NavDestination() {
      Tabs({ index: this.selectedTabIndex }) {
        TabContent() {
          this.AnimateToTab()
        }
        .tabBar('animateTo')

        TabContent() {
          this.AnimationTab()
        }
        .tabBar('animation')

        TabContent() {
          this.KeyframeAnimateToTab()
        }
        .tabBar('keyframeAnimateTo')
      }
      .barMode(BarMode.Fixed)
      .onChange((index: number) => {
        this.selectedTabIndex = index
      })
    }
    .title('AnimationSamples')
    .onShown(() => {
      this.startAnimations()
    })
    .onHidden(() => {
      this.resetAnimations()
    })
  }

  startAnimations() {
    // animateTo 方式
    this.messageY1 = -100

    // animation 方式
    this.messageY2 = -100

    // keyframeAnimateTo 方式
    this.messageY3 = -100
  }

  resetAnimations() {
    this.messageY1 = 100
    this.messageY2 = 100
    this.messageY3 = 100
  }

  @Builder
  AnimateToTab() {
    Column() {
      Text('animateTo')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .translate({ y: this.messageY1 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .onAppear(() => {
      this.getUIContext()?.animateTo({
        duration: 1500,
        iterations: -1,
        curve: Curve.EaseInOut,
        playMode: PlayMode.Alternate
      }, () => {
        this.messageY1 = this.messageY1 === 100 ? -100 : 100
      })
    })
  }

  @Local animationOpacity: number = 1;

  @Builder
  AnimationTab() {
    Column() {
      Text('animation')
        .fontSize(30)
        .opacity(this.animationOpacity)
        .fontWeight(FontWeight.Bold)
        .translate({ y: this.messageY2 })
        .animation({
          duration: 1500,
          iterations: -1,
          curve: Curve.EaseInOut,
          playMode: PlayMode.Alternate
        })
        .onClick(() => {
          this.messageY2 = this.messageY2 === 100 ? -100 : 100
          this.animationOpacity = this.animationOpacity === 1 ? 0.3 : 1
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }

  @Builder
  KeyframeAnimateToTab() {
    Column() {
      Text('keyframeAnimateTo')
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .translate({ y: this.messageY3 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .onAppear(() => {
      this.getUIContext()?.keyframeAnimateTo({
        iterations: -1,
      }, [
        {
          duration: 1000,
          curve: Curve.EaseInOut,
          event: () => {
            this.messageY3 = this.messageY3 === 100 ? -100 : 100
          },
        },
        {
          duration: 1000,
          curve: Curve.EaseInOut,
          event: () => {
            this.messageY3 = this.messageY3 === -100 ? 100 : -100
          },
        }
      ])
    })
  }
}
