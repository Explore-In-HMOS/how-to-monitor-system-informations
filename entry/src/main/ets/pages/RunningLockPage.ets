import runningLock from '@ohos.runningLock';

class RunningLockTest {
  public static recordLock: runningLock.RunningLock;

  public static holdRunningLock(): void {
    if (RunningLockTest.recordLock) {
      RunningLockTest.recordLock.hold(500);
      console.info('hold running lock success');
    } else {
      runningLock.create('running_lock_test', runningLock.RunningLockType.PROXIMITY_SCREEN_CONTROL, (err: Error, lock: runningLock.RunningLock) => {
        if (typeof err === 'undefined') {
          console.info('create running lock: ' + lock);
          RunningLockTest.recordLock = lock;
          try {
            lock.hold(500);
            console.info('hold running lock success');
          } catch(err) {
            console.error('hold running lock failed, err: ' + err);
          }
        } else {
          console.error('create running lock failed, err: ' + err);
        }
      });
    }
  }
  public static unholdRunningLock(): void {
    if (RunningLockTest.recordLock) {
      RunningLockTest.recordLock.unhold();
      console.info('hold running lock success');
    } else {
      runningLock.create('running_lock_test', runningLock.RunningLockType.PROXIMITY_SCREEN_CONTROL, (err: Error, lock: runningLock.RunningLock) => {
        if (typeof err === 'undefined') {
          console.info('create running lock: ' + lock);
          RunningLockTest.recordLock = lock;
          try {
            lock.unhold();
            console.info('unhold running lock success');
          } catch(err) {
            console.error('unhold running lock failed, err: ' + err);
          }
        } else {
          console.error('create running lock failed, err: ' + err);
        }
      });
    }
  }
  public static isHoldingRunningLock() {
    if (RunningLockTest.recordLock) {
      let isHolding = RunningLockTest.recordLock.isHolding();
      console.info('check running lock holding status: ' + isHolding);
      return isHolding;
    } else {
      runningLock.create('running_lock_test', runningLock.RunningLockType.PROXIMITY_SCREEN_CONTROL, (err: Error, lock: runningLock.RunningLock) => {
        if (typeof err === 'undefined') {
          console.info('create running lock: ' + lock);
          RunningLockTest.recordLock = lock;
          try {
            let isHolding = lock.isHolding();
            console.info('check running lock holding status: ' + isHolding);
            return isHolding;
          } catch(err) {
            console.error('check running lock holding status failed, err: ' + err);
            return err;
          }
        } else {
          console.error('create running lock failed, err: ' + err);
          return err;
        }
      });
    }
    return false;
  }
}
@Entry
@Component
struct RunningLockPage {
@State isHolding : boolean = false;

  build() {
    Column({space : 8}){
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
}