@Preview
@ComponentV2
export struct GestureSamples {
  @Local offsetX: number = 0
  @Local offsetY: number = 0
  @Local scaleValue: number = 1
  @Local rotateValue: number = 0
  @Local gestureType: string = ''

  build() {
    NavDestination() {
      Column({ space: 20 }) {
        Text('Gesture: ' + this.gestureType)
          .fontSize(20)
          .fontWeight(FontWeight.Bold)

        // 点击手势
        Column({ space: 10 }) {
          Text('Tap Gesture (点击)')
            .fontSize(16)
            .fontColor(Color.Gray)
          Text('Click Me!')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(20)
            .backgroundColor('#E8F4F8')
            .borderRadius(8)
            .gesture(
              TapGesture({ count: 1 })
                .onAction(() => {
                  this.gestureType = 'Tap (点击)'
                })
            )
        }

        // 长按手势
        Column({ space: 10 }) {
          Text('Long Press (长按)')
            .fontSize(16)
            .fontColor(Color.Gray)
          Text('Long Press Me!')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(20)
            .backgroundColor('#FFF4E6')
            .borderRadius(8)
            .gesture(
              LongPressGesture({ duration: 500 })
                .onAction(() => {
                  this.gestureType = 'Long Press (长按)'
                })
            )
        }

        // 拖动手势
        Column({ space: 10 }) {
          Text('Pan Gesture (拖动)')
            .fontSize(16)
            .fontColor(Color.Gray)
          Text('Drag Me!')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(20)
            .backgroundColor('#E6F7E6')
            .borderRadius(8)
            .translate({ x: this.offsetX, y: this.offsetY })
            .gesture(
              PanGesture()
                .onActionStart(() => {
                  this.gestureType = 'Pan Start (拖动开始)'
                })
                .onActionUpdate((event: GestureEvent) => {
                  this.gestureType = 'Pan Update (拖动中)'
                  this.offsetX += event.offsetX
                  this.offsetY += event.offsetY
                })
                .onActionEnd(() => {
                  this.gestureType = 'Pan End (拖动结束)'
                })
            )
        }

        // 缩放手势
        Column({ space: 10 }) {
          Text('Pinch Gesture (缩放)')
            .fontSize(16)
            .fontColor(Color.Gray)
          Text('Pinch Me!')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(20)
            .backgroundColor('#FCE4EC')
            .borderRadius(8)
            .scale({ x: this.scaleValue, y: this.scaleValue })
            .gesture(
              PinchGesture()
                .onActionStart(() => {
                  this.gestureType = 'Pinch Start (缩放开始)'
                })
                .onActionUpdate((event: GestureEvent) => {
                  this.gestureType = 'Pinch Update (缩放中)'
                  this.scaleValue = this.scaleValue * event.scale
                })
                .onActionEnd(() => {
                  this.gestureType = 'Pinch End (缩放结束)'
                })
            )
        }

        // 旋转手势
        Column({ space: 10 }) {
          Text('Rotation Gesture (旋转)')
            .fontSize(16)
            .fontColor(Color.Gray)
          Text('Rotate Me!')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(20)
            .backgroundColor('#E8EAF6')
            .borderRadius(8)
            .rotate({ angle: this.rotateValue })
            .gesture(
              RotationGesture()
                .onActionStart(() => {
                  this.gestureType = 'Rotation Start (旋转开始)'
                })
                .onActionUpdate((event: GestureEvent) => {
                  this.gestureType = 'Rotation Update (旋转中)'
                  this.rotateValue += event.angle
                })
                .onActionEnd(() => {
                  this.gestureType = 'Rotation End (旋转结束)'
                })
            )
        }

        Button('Reset')
          .onClick(() => {
            this.offsetX = 0
            this.offsetY = 0
            this.scaleValue = 1
            this.rotateValue = 0
            this.gestureType = ''
          })
      }
      .width('100%')
      .height('100%')
      .padding(20)
    }
    .title('GestureSamples')
  }
}
