import { http } from '@kit.NetworkKit';
import axios, {AxiosResponse} from '@ohos/axios';

@ComponentV2
export struct HttpRequestSamples {
  @Local currentIndex: number = 0
  @Local httpResponseText: string = ''
  @Local axiosResponseText: string = ''
  @Local httpLoading: boolean = false
  @Local axiosLoading: boolean = false

  build() {
    NavDestination() {
      Column() {
        Tabs({ barPosition: BarPosition.Start }) {
          TabContent() {
            this.HttpRequestTab()
          }
          .tabBar('HTTP模块')

          TabContent() {
            this.AxiosRequestTab()
          }
          .tabBar('Axios模块')
        }
        .onChange((index: number) => {
          this.currentIndex = index
        })
        .barWidth('100%')
        .barHeight(50)
      }
      .width('100%')
      .height('100%')
    }
    .title('网络请求示例')
  }

  @Builder
  HttpRequestTab() {
    Column({ space: 20 }) {
      Button(this.httpLoading ? '请求中...' : '发送HTTP请求')
        .onClick(() => this.sendHttpRequest())
        .enabled(!this.httpLoading)

      if (this.httpResponseText !== '') {
        Text('响应结果:')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .alignSelf(ItemAlign.Start)

        Scroll() {
          Text(this.httpResponseText)
            .fontSize(14)
            .width('100%')
            .padding(10)
            .backgroundColor('#f5f5f5')
            .borderRadius(8)
        }
        .width('100%')
        .layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
    .padding(20)
  }

  @Builder
  AxiosRequestTab() {
    Column({ space: 20 }) {
      Button(this.axiosLoading ? '请求中...' : '发送Axios请求')
        .onClick(() => this.sendAxiosRequest())
        .enabled(!this.axiosLoading)

      if (this.axiosResponseText !== '') {
        Text('响应结果:')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .alignSelf(ItemAlign.Start)

        Scroll() {
          Text(this.axiosResponseText)
            .fontSize(14)
            .width('100%')
            .padding(10)
            .backgroundColor('#f5f5f5')
            .borderRadius(8)
        }
        .width('100%')
        .layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
    .padding(20)
  }

  async sendHttpRequest() {
    this.httpLoading = true
    this.httpResponseText = ''

    try {
      const httpRequest = http.createHttp()
      const url = 'https://jsonplaceholder.typicode.com/posts/1'

      const response = await httpRequest.request(url, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json'
        },
        connectTimeout: 60000,
        readTimeout: 60000
      })

      if (response.responseCode === 200) {
        this.httpResponseText = JSON.stringify(JSON.parse(response.result as string), null, 2)
      } else {
        this.httpResponseText = `请求失败: HTTP ${response.responseCode}`
      }

      httpRequest.destroy()
    } catch (error) {
      this.httpResponseText = `请求出错: ${JSON.stringify(error)}`
    } finally {
      this.httpLoading = false
    }
  }

  async sendAxiosRequest() {
    this.axiosLoading = true
    this.axiosResponseText = ''

    try {
      const response:AxiosResponse<string> = await axios.get('https://jsonplaceholder.typicode.com/posts/1', {
        headers: {
          'Content-Type': 'application/json'
        },
        timeout: 60000
      })

      this.axiosResponseText = JSON.stringify(response.data, null, 2)
    } catch (error) {
      this.axiosResponseText = `请求出错: ${JSON.stringify(error)}`
    } finally {
      this.axiosLoading = false
    }
  }
}
