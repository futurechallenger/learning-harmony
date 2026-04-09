import { MessageEvents, taskpool, worker } from '@kit.ArkTS';
import { sleep } from '../utils';
import { ThemedButton } from '../components/ThemedButton';
import { Card } from './Card';

interface WorkerMessage {
  type: string;
  value: number;
}

@Concurrent
async function generateNumber(ms: number): Promise<number> {
  await sleep(ms);
  return Math.random();
}

@Preview
@ComponentV2
export struct AsyncSamples {
  @Local message: string = 'Task running: ';
  @Local progressValue: number = 0;
  @Local status: 'idle' | 'running' | 'completed' = 'idle';
  @Computed get progressText() {
    if(this.status === 'idle'||this.status === 'completed') return 'Start worker';
    if(this.status === 'running') return "Running...";

    return 'Start worker';
  }

  aboutToAppear(): void {
    const task = new taskpool.Task(generateNumber, 2000);
    taskpool.execute(task).then((result) => {
      console.log('Task result', result);
      this.message = `${result.toString()}`;
    });
  }

  @Builder
  renderTaskpool() {
    Column() {
      Text(this.message)
        .height(20)
        .width(300)
        .align(Alignment.Center)
    }
    .width('100%')
    .height(100)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .borderRadius(10)
    .border({ width: 1, color: Color.Gray })
  }

  @Builder
  renderWorker() {
    Column() {
      Progress({ value: this.progressValue, total: 100, type: ProgressType.Linear })
        .width('100%')
        .height(50)
        .color('#FF6B6B')                    // 前景色
        .backgroundColor('#FFF2F0')          // 轨道背景色
        .style({
          strokeWidth: 10, // 环粗细
        })
        .padding({ left: 16, right: 16 })

      ThemedButton({
        message: this.progressText, handleClick: () => {
          console.log('>>>ThemedButton clicked')
          let workerInstance = new worker.ThreadWorker('entry/ets/workers/worker.ets');
          workerInstance.postMessage('START');
          workerInstance.onmessage = ((e: MessageEvents) => {
            const data: WorkerMessage = e.data as WorkerMessage;
            console.log('>>>WORKER message received', e.data);

            if (data.type === 'PROGRESS_UPDATE') {
              this.progressValue = data.value;
              this.status = 'running';
            } else if (data.type === 'COMPLETED') {
              this.progressValue = 100;
              this.status = 'completed';
            }
          });
        }
      })
        .padding({
          top: 9,
          bottom: 10,
          left: 16,
          right: 16
        })
    }
  }

  build() {
    NavDestination() {
      Column() {
        Card({ title: 'Task pool', message: this.message }) {
          this.renderTaskpool()
        }

        Card({ title: 'Worker' }) {
          this.renderWorker()
        }
      }
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Center)
      .padding({ left: 16, right: 16 })
    }
    .title('Async')
  }
}