import runningLock from '@ohos.runningLock';

class RunningLockTest {
  public static recordLock: runningLock.RunningLock;

  public static holdRunningLock(): void {
    if (RunningLockTest.recordLock) {
      RunningLockTest.recordLock.hold(500);
    } else {
      runningLock.create('running_lock_test', runningLock.RunningLockType.PROXIMITY_SCREEN_CONTROL, (err: Error, lock: runningLock.RunningLock) => {
        if (typeof err === 'undefined') {
          RunningLockTest.recordLock = lock;
          try {
            lock.hold(500);
          } catch(err) {
            console.error(err)
          }
        }
      });
    }
  }
  public static unholdRunningLock(): void {
    if (RunningLockTest.recordLock) {
      RunningLockTest.recordLock.unhold();
    } else {
      runningLock.create('running_lock_test', runningLock.RunningLockType.PROXIMITY_SCREEN_CONTROL, (err: Error, lock: runningLock.RunningLock) => {
        if (typeof err === 'undefined') {
          RunningLockTest.recordLock = lock;
          try {
            lock.unhold();
          } catch(err) {
            console.error(err);
          }
        }
      });
    }
  }
  public static isHoldingRunningLock() {
    if (RunningLockTest.recordLock) {
      let isHolding = RunningLockTest.recordLock.isHolding();
      return isHolding;
    } else {
      runningLock.create('running_lock_test', runningLock.RunningLockType.PROXIMITY_SCREEN_CONTROL, (err: Error, lock: runningLock.RunningLock) => {
        if (typeof err === 'undefined') {
          RunningLockTest.recordLock = lock;
          try {
            let isHolding = lock.isHolding();
            return isHolding;
          } catch(err) {
            console.error(err);
            return err;
          }
        }
      });
    }
    return false;
  }
}
@Builder
export function RunningLockPageBuilder() {
  RunningLockPage()
}
@Component
export struct RunningLockPage {
@State isHolding : boolean = false;
  pathStack: NavPathStack = new NavPathStack()

  build() {
    NavDestination() {
      Column({ space: 8 }) {
        Text('Running Lock')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Button('Acquire Lock')
          .fontSize(12)
          .onClick(() => {
            RunningLockTest.holdRunningLock();
            this.isHolding = RunningLockTest.isHoldingRunningLock();
          })
        Button('Release Lock')
          .fontSize(12)
          .onClick(() => {
            RunningLockTest.unholdRunningLock();
            this.isHolding = RunningLockTest.isHoldingRunningLock();
          })
        Text(`Is holding ${this.isHolding}`)
          .fontSize(12)
      }
      .padding(16)
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .height('100%')
    }
    .hideBackButton(true)
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}