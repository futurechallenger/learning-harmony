import { http } from '@kit.NetworkKit';

@ComponentV2
export struct HttpRequestSamples {
  @Local responseText: string = ''
  @Local loading: boolean = false

  build() {
    Navigation() {
      Column({ space: 20 }) {
        Button(this.loading ? '请求中...' : '发送网络请求')
          .onClick(() => this.sendRequest())
          .enabled(!this.loading)

        if (this.responseText !== '') {
          Text('响应结果:')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .alignSelf(ItemAlign.Start)

          Scroll() {
            Text(this.responseText)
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
    .title('网络请求示例')
    .mode(NavigationMode.Auto)
  }

  async sendRequest() {
    this.loading = true
    this.responseText = ''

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
        this.responseText = JSON.stringify(JSON.parse(response.result as string), null, 2)
      } else {
        this.responseText = `请求失败: HTTP ${response.responseCode}`
      }

      httpRequest.destroy()
    } catch (error) {
      this.responseText = `请求出错: ${JSON.stringify(error)}`
    } finally {
      this.loading = false
    }
  }
}
