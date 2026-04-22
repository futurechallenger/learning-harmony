import { ThemedButton } from '../components/ThemedButton';
import { TabsSamples } from '../components/TabsSamples';
import { PopupSamples } from '../components/PopupSamples';
import { AsyncSamples } from '../components/AsyncSamples';
import { HttpRequestSamples} from '../components/HttpRequestSamples'
import { AnimationSamples } from '../components/AnimationSamples'
import { KeyframeAnimationSamples } from '../components/KeyframeAnimationSamples'
import { GestureSamples } from '../components/GestureSamples'

@Entry
@ComponentV2
struct Index {
  navStack: NavPathStack = new NavPathStack()
  listContents: Array<string> = ['PopupSamples', 'TabsSamples', 'AsyncSamples', 'HttpRequest', 'Animation', 'KeyframeAnimation', 'Gesture']

  aboutToAppear(): void {
    console.log('>>>Index > aboutToAppear')
  }

  aboutToDisappear(): void {
    console.log('>>>Index > aboutToDisappear')
  }

  onDidBuild(): void {
    console.log('>>>Index > onDidBuild')
  }

  onPageShow(): void {
    console.log('>>>Index > onPageShow')
  }

  onPageHide(): void {
    console.log('>>>Index > onPageHide')
  }

  onBackPress(): boolean | void {
    console.log('>>>Index > onBackPress')
    return true
  }

  build() {
    Navigation(this.navStack) {
      List() {
        ForEach(this.listContents, (item: string, index: number) => {
          ListItem() {
            Column() {
              if(index === 0) {
                Divider().alignSelf(ItemAlign.Start)
              }

              Row() {
                Text(item)
                Text('>')
              }
              .padding(12)
              .width('100%')
              .height('100%')
              .justifyContent(FlexAlign.SpaceBetween)
              .alignItems(VerticalAlign.Center)

              Divider()
            }
            .width('100%')
            .height(60)
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)
          }
          .onClick(() => this.handleClick(item))
        })
      }
      .width('100%')
      .height('100%')
    }
    .title('Samples')
    .navDestination(this.pageMap)
    .mode(NavigationMode.Auto)
  }

  @Builder
  pageMap(name: string) {
    if (name === "Pops") {
      PopupSamples()
    } else if (name === "Tabs") {
      TabsSamples()
    } else if (name === "Async") {
      AsyncSamples()
    } else if (name === "HttpRequest") {
      HttpRequestSamples()
    } else if (name === "Animation") {
      AnimationSamples()
    } else if (name === "KeyframeAnimation") {
      KeyframeAnimationSamples()
    } else if (name === "Gesture") {
      GestureSamples()
    }
  }

  handleClick(name: string) {
    if (name === 'PopupSamples') {
      this.navStack.pushPath({ name: 'Pops' })
    } else if (name === 'TabsSamples') {
      this.navStack.pushPath({ name: 'Tabs' })
    } else if (name === 'AsyncSamples') {
      this.navStack.pushPath({ name: 'Async' })
    } else if (name === 'HttpRequest') {
      this.navStack.pushPath({ name: 'HttpRequest' })
    } else if (name === 'Animation') {
      this.navStack.pushPath({ name: 'Animation' })
    } else if (name === 'KeyframeAnimation') {
      this.navStack.pushPath({ name: 'KeyframeAnimation' })
    } else if (name === 'Gesture') {
      this.navStack.pushPath({ name: 'Gesture' })
    }
  }
}