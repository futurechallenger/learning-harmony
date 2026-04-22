import { Animator, AnimatorOptions, AnimatorResult } from '@kit.ArkUI';

@Preview
@ComponentV2
export struct KeyframeAnimationSamples {
  @Local messageY: number = 100
  @Local scaleValue: number = 1
  @Local rotateValue: number = 0
  private animator?: AnimatorResult
  private animator2?: AnimatorResult

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Text('Animator Keyframe Animation')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .translate({ y: this.messageY })

        Text('Scale & Rotate')
          .fontSize(24)
          .scale({ x: this.scaleValue, y: this.scaleValue })
          .rotate({ angle: this.rotateValue })

        Row({ space: 10 }) {
          Button('Play')
            .onClick(() => {
              this.animator?.play()
              this.animator2?.play()
            })
          Button('Pause')
            .onClick(() => {
              this.animator?.pause()
              this.animator2?.pause()
            })
          Button('Stop')
            .onClick(() => {
              this.resetAnimation()
            })
        }
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .title('KeyframeAnimationSamples')
    .onReady((ctx: NavDestinationContext) => {
      this.createAnimators()
    })
    .onShown(() => {
      this.animator?.play()
      this.animator2?.play()
    })
    .onHidden(() => {
      // this.animator?.stop()
      // this.animator2?.stop()
      this.resetAnimation()
    })
  }

  aboutToDisappear(): void {
    this.animator = undefined
    this.animator2 = undefined
  }

  createAnimators() {
    const animatorOptions: AnimatorOptions = {
      duration: 2000,
      delay: 0,
      easing: 'ease-in-out',
      fill: 'forwards',
      direction: 'alternate',
      iterations: -1,
      begin: 100,
      end: -100
    }
    this.animator = this.getUIContext()?.createAnimator(animatorOptions)
    this.animator.onFrame = (value: number) => {
      this.messageY = value
    }

    this.animator2 = this.getUIContext()?.createAnimator({
      duration: 2000,
      delay: 0,
      easing: 'ease-in-out',
      fill: 'forwards',
      direction: 'alternate',
      iterations: -1,
      begin: 0,
      end: 180
    })
    this.animator2.onFrame = (value: number) => {
      this.rotateValue = value
      this.scaleValue = 1 + (value / 360)
    }
  }

  resetAnimation() {
    this.messageY = 100
    this.scaleValue = 1
    this.rotateValue = 0
  }
}
