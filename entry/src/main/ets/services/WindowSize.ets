import { display, window } from '@kit.ArkUI';
import { BusinessError } from '@kit.BasicServicesKit';
import { Logger } from '../common/Logger';

export const WIDTH_KEY: string = 'windowWidthVp';
export const HEIGHT_KEY: string = 'windowHeightVp';

export class WindowSize {
  private static instance: WindowSize = new WindowSize();
  private mainWindow: window.Window | undefined = undefined;
  private density: number = 1;

  static shared(): WindowSize {
    return WindowSize.instance;
  }

  attach(windowStage: window.WindowStage): void {
    try {
      const mainWindow: window.Window = windowStage.getMainWindowSync();
      this.density = display.getDefaultDisplaySync().densityPixels;
      mainWindow.on('windowSizeChange', (size: window.Size) => this.publish(size.width, size.height));
      const rect: window.Rect = mainWindow.getWindowProperties().windowRect;
      this.publish(rect.width, rect.height);
      this.mainWindow = mainWindow;
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.error('WindowSize', `attach failed: ${err.code} ${err.message}`);
    }
  }

  detach(): void {
    try {
      this.mainWindow?.off('windowSizeChange');
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.error('WindowSize', `detach failed: ${err.code} ${err.message}`);
    }
    this.mainWindow = undefined;
  }

  private publish(widthPx: number, heightPx: number): void {
    const widthVp: number = Math.round(widthPx / this.density);
    const heightVp: number = Math.round(heightPx / this.density);
    AppStorage.setOrCreate<number>(WIDTH_KEY, widthVp);
    AppStorage.setOrCreate<number>(HEIGHT_KEY, heightVp);
    Logger.info('WindowSize', `window ${widthPx} x ${heightPx} px = ${widthVp} x ${heightVp} vp`);
  }

  async resizeVp(widthVp: number, heightVp: number): Promise<void> {
    const mainWindow: window.Window | undefined = this.mainWindow;
    if (mainWindow === undefined) {
      return;
    }
    try {
      if (mainWindow.getWindowStatus() === window.WindowStatusType.MAXIMIZE) {
        await mainWindow.recover();
      }
      await mainWindow.resizeAsync(Math.round(widthVp * this.density), Math.round(heightVp * this.density));
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.error('WindowSize', `resize failed: ${err.code} ${err.message}`);
    }
  }

  async maximize(): Promise<void> {
    try {
      await this.mainWindow?.maximize(window.MaximizePresentation.EXIT_IMMERSIVE);
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.error('WindowSize', `maximize failed: ${err.code} ${err.message}`);
    }
  }
}
