import { Logger } from '../common/Logger';
import { Breakpoint, VIEWPORT_MATRIX, ViewportPreset, breakpointFor, paneCount } from '../model/Breakpoint';
import { DeskRecord, FOLDERS, sampleRecords } from '../model/Records';
import { HEIGHT_KEY, WIDTH_KEY, WindowSize } from '../services/WindowSize';

@Entry
@Component
struct Index {
  @StorageProp(WIDTH_KEY) @Watch('onWidthChange') widthVp: number = 1200;
  @StorageProp(HEIGHT_KEY) heightVp: number = 760;
  @State breakpoint: Breakpoint = Breakpoint.Expanded;
  @State folderIndex: number = 0;
  @State selectedId: number = -1;
  @State showDetailInCompact: boolean = false;
  @State firstIndex: number = 0;
  private records: DeskRecord[] = sampleRecords();

  aboutToAppear(): void {
    this.breakpoint = breakpointFor(this.widthVp);
  }

  onWidthChange(): void {
    const next: Breakpoint = breakpointFor(this.widthVp);
    if (next !== this.breakpoint) {
      Logger.info('Index', `breakpoint ${this.breakpoint} -> ${next} at ${this.widthVp} vp, ` +
        `selected=${this.selectedId} firstRow=${this.firstIndex}`);
      this.breakpoint = next;
    }
  }

  selected(): DeskRecord | undefined {
    return this.records.find((record: DeskRecord) => record.id === this.selectedId);
  }

  select(record: DeskRecord): void {
    this.selectedId = record.id;
    this.showDetailInCompact = true;
  }

  @Builder
  folderPane() {
    Column({ space: 4 }) {
      ForEach(FOLDERS, (folder: string, index: number) => {
        Text(folder)
          .width('100%')
          .padding({ left: 16, top: 10, bottom: 10 })
          .fontSize(15)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor(index === this.folderIndex ? $r('app.color.row_selected') : Color.Transparent)
          .onClick(() => {
            this.folderIndex = index;
          })
      }, (folder: string) => folder)
    }
    .width(this.breakpoint === Breakpoint.Wide ? 280 : 220)
    .height('100%')
    .padding({ top: 12 })
    .backgroundColor($r('app.color.sidebar_background'))
  }

  @Builder
  listPane() {
    List({ space: 4, initialIndex: this.firstIndex }) {
      ForEach(this.records, (record: DeskRecord) => {
        ListItem() {
          Text(record.title)
            .width('100%')
            .padding(12)
            .fontSize(15)
            .borderRadius(8)
            .fontColor($r('app.color.text_primary'))
            .backgroundColor(record.id === this.selectedId ? $r('app.color.row_selected') :
              $r('app.color.card_background'))
        }
        .onClick(() => this.select(record))
      }, (record: DeskRecord) => `${record.id}`)
    }
    .padding(12)
    .onScrollIndex((start: number) => {
      this.firstIndex = start;
    })
  }

  cardValue(label: string): string {
    const record: DeskRecord | undefined = this.selected();
    if (record === undefined) {
      return '';
    }
    return label === 'Area' ? record.area : label === 'Owner' ? record.owner : `#${record.id}`;
  }

  @Builder
  infoCard(label: string) {
    Column({ space: 4 }) {
      Text(label)
        .fontSize(12)
        .fontColor($r('app.color.text_secondary'))
      Text(this.cardValue(label))
        .fontSize(16)
        .fontColor($r('app.color.text_primary'))
    }
    .width('100%')
    .padding(16)
    .borderRadius(12)
    .alignItems(HorizontalAlign.Start)
    .backgroundColor($r('app.color.card_background'))
  }

  @Builder
  detailPane() {
    Column({ space: 16 }) {
      if (this.breakpoint === Breakpoint.Compact) {
        Button('‹ Back to list', { type: ButtonType.Normal })
          .borderRadius(8)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor($r('app.color.status_background'))
          .onClick(() => {
            this.showDetailInCompact = false;
          })
      }
      if (this.selected() !== undefined) {
        Text(this.selected()!.title)
          .fontSize(22)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.text_primary'))
        GridRow({
          columns: { xs: 4, sm: 8, md: 12 },
          breakpoints: { value: ['420vp', '720vp'], reference: BreakpointsReference.ComponentSize },
          gutter: 12
        }) {
          GridCol({ span: { xs: 4, sm: 4, md: 4 } }) {
            this.infoCard('Area')
          }
          GridCol({ span: { xs: 4, sm: 4, md: 4 } }) {
            this.infoCard('Owner')
          }
          GridCol({ span: { xs: 4, sm: 8, md: 4 } }) {
            this.infoCard('Record')
          }
        }
      } else {
        Text('Select a record')
          .fontSize(16)
          .fontColor($r('app.color.text_secondary'))
      }
    }
    .height('100%')
    .padding(20)
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  viewportToolbar() {
    Row({ space: 8 }) {
      ForEach(VIEWPORT_MATRIX, (preset: ViewportPreset) => {
        Button(preset.label, { type: ButtonType.Normal })
          .height(32)
          .borderRadius(8)
          .fontSize(13)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor($r('app.color.status_background'))
          .onClick(() => {
            WindowSize.shared().resizeVp(preset.widthVp, preset.heightVp);
          })
      }, (preset: ViewportPreset) => preset.label)
      Button('Maximize', { type: ButtonType.Normal })
        .height(32)
        .borderRadius(8)
        .fontSize(13)
        .fontColor($r('app.color.text_primary'))
        .backgroundColor($r('app.color.status_background'))
        .onClick(() => {
          WindowSize.shared().maximize();
        })
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 8, bottom: 8 })
  }

  @Builder
  windowStatusBar() {
    Text(`Window ${this.widthVp} x ${this.heightVp} vp · ${this.breakpoint} · ` +
      `${paneCount(this.breakpoint)} pane(s) · selected ${this.selectedId < 0 ? 'none' : this.selectedId} · ` +
      `first row ${this.firstIndex + 1}`)
      .width('100%')
      .height(32)
      .padding({ left: 16, right: 16 })
      .fontSize(13)
      .fontColor($r('app.color.text_secondary'))
      .backgroundColor($r('app.color.status_background'))
  }

  build() {
    Column() {
      this.viewportToolbar()
      Row() {
        if (paneCount(this.breakpoint) === 3) {
          this.folderPane()
        }
        if (paneCount(this.breakpoint) >= 2) {
          Column() {
            this.listPane()
          }
          .width(this.breakpoint === Breakpoint.Medium ? '45%' : 360)
          .height('100%')
          Column() {
            this.detailPane()
          }
          .layoutWeight(1)
          .height('100%')
        } else if (this.showDetailInCompact && this.selected() !== undefined) {
          Column() {
            this.detailPane()
          }
          .layoutWeight(1)
          .height('100%')
        } else {
          Column() {
            this.listPane()
          }
          .layoutWeight(1)
          .height('100%')
        }
      }
      .layoutWeight(1)
      .width('100%')
      this.windowStatusBar()
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.page_background'))
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
