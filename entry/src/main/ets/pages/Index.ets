// StampKiosk：元服务“街角咖啡随行卡”的离线界面示例。印章、取餐号与等待时间均为预置演示数据。

const STAMP_TOTAL: number = 6;

@Entry
@Component
struct Index {
  @State stamps: number = 4;
  @State ordered: boolean = false;
  @State log: string = '还差 2 枚印章，集满可兑换一杯 22 元以内的手冲';

  private orderOne(): void {
    if (!this.ordered) {
      this.stamps = this.stamps + 1;
      this.ordered = true;
      this.log = '第 5 枚印章已入账，取餐号 A17，前方还有 3 单';
    }
  }

  @Builder
  Stamp(index: number) {
    Column() {
      if (index < this.stamps) {
        Text('豆')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFF8EC')
      } else {
        Text('空')
          .fontSize(10)
          .fontColor('#B7A38D')
      }
    }
    .width(46)
    .height(46)
    .justifyContent(FlexAlign.Center)
    .backgroundColor(index < this.stamps ? '#C25B33' : '#F7EFE3')
    .borderRadius(23)
    .border({ width: index < this.stamps ? 0 : 1.5, color: index < this.stamps ? '#C25B33' : '#CBB79F', style: BorderStyle.Dashed })
  }

  @Builder
  TopBar() {
    Row() {
      Column({ space: 2 }) {
        Text('街角咖啡  /  CORNER CUP')
          .fontSize(9)
          .letterSpacing(1.2)
          .fontColor('#6E5643')
        Text('随行卡')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .fontColor('#2E211A')
      }
      .alignItems(HorizontalAlign.Start)
      Blank()
      Text('免安装 · 用完即走')
        .fontSize(8)
        .fontColor('#FFF6E9')
        .padding({ left: 9, right: 9, top: 6, bottom: 6 })
        .backgroundColor('#2E211A')
        .borderRadius(12)
    }
    .width('100%')
    .alignItems(VerticalAlign.Center)
  }

  @Builder
  Ticket() {
    Column() {
      Column({ space: 14 }) {
        Row() {
          Text('MEMBER  ·  NO. 0217')
            .fontSize(9)
            .letterSpacing(1.1)
            .fontColor('#F0D7B4')
          Blank()
          Text('今日已营业')
            .fontSize(8)
            .fontColor('#2E211A')
            .padding({ left: 7, right: 7, top: 3, bottom: 3 })
            .backgroundColor('#E8B77A')
            .borderRadius(8)
        }
        .width('100%')

        Row({ space: 7 }) {
          ForEach([0, 1, 2, 3, 4, 5], (n: number) => {
            this.Stamp(n)
          }, (n: number) => n.toString())
        }
        .width('100%')
      }
      .width('100%')
      .padding({ left: 18, right: 18, top: 18, bottom: 20 })
      .backgroundColor('#3A2A21')
      .borderRadius({ topLeft: 22, topRight: 22 })

      Column({ space: 6 }) {
        Row() {
          Column({ space: 2 }) {
            Text('集豆进度')
              .fontSize(9)
              .fontColor('#8C735D')
            Text(this.stamps.toString() + ' / 6')
              .fontSize(30)
              .fontWeight(FontWeight.Bold)
              .fontColor('#2E211A')
          }
          .alignItems(HorizontalAlign.Start)
          Blank()
          Column({ space: 4 }) {
            Text(this.ordered ? '取餐号 A17' : '下一杯，半价')
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.ordered ? '#B84C24' : '#3C2A20')
            Text(this.ordered ? '预计 6 分钟后可取' : '升级手冲只需补差价')
              .fontSize(9)
              .fontColor('#75604D')
          }
          .alignItems(HorizontalAlign.End)
        }
        .width('100%')

        Divider()
          .strokeWidth(1)
          .color('#D9C5AE')
          .margin({ top: 4, bottom: 2 })

        Row({ space: 3 }) {
          ForEach([6, 11, 4, 9, 5, 13, 7, 4, 10, 6, 8, 3, 12, 5, 9, 4, 11, 6], (h: number, i: number) => {
            Column()
              .width(i % 3 === 0 ? 4 : 2)
              .height(h)
              .backgroundColor('#3C2B20')
          }, (h: number, i: number) => i.toString())
        }
        .width('100%')
        .height(18)
        .justifyContent(FlexAlign.SpaceBetween)
        .alignItems(VerticalAlign.Bottom)

        Text('扫码即用，无需下载安装包')
          .fontSize(8)
          .fontColor('#8C735D')
          .width('100%')
          .textAlign(TextAlign.Center)
          .margin({ top: 2 })
      }
      .width('100%')
      .padding({ left: 18, right: 18, top: 14, bottom: 16 })
      .backgroundColor('#F9EEDB')
      .borderRadius({ bottomLeft: 22, bottomRight: 22 })
    }
    .width('100%')
    .shadow({ radius: 18, color: '#2E211A22', offsetY: 6 })
  }

  @Builder
  PickupBox() {
    Column({ space: 8 }) {
      Row() {
        Text(this.ordered ? '刚刚到店 · 取餐凭证' : '服务卡片预览')
          .fontSize(9)
          .letterSpacing(0.8)
          .fontColor('#7A624D')
        Blank()
        Text(this.ordered ? '制作中' : '2×2 卡片')
          .fontSize(8)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.ordered ? '#B84C24' : '#6B5240')
      }
      .width('100%')

      if (this.ordered) {
        Row({ space: 12 }) {
          Column() {
            Text('A17')
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFF8ED')
          }
          .width(68)
          .height(56)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#C25B33')
          .borderRadius(12)

          Column({ space: 3 }) {
            Text('少冰燕麦拿铁')
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .fontColor('#2E211A')
            Text('大杯 · 无糖 · 堂食')
              .fontSize(9)
              .fontColor('#75604D')
            Text('前方 3 单，预计等待 6 分钟')
              .fontSize(9)
              .fontColor('#B84C24')
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
        }
        .width('100%')
        .padding(10)
        .backgroundColor('#FFFCF5')
        .borderRadius(14)
        .border({ width: 1, color: '#E6D5C1' })
      } else {
        Row({ space: 12 }) {
          Column({ space: 2 }) {
            Text('田')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFF8ED')
          }
          .width(50)
          .height(50)
          .justifyContent(FlexAlign.Center)
          .backgroundColor('#8C6A4D')
          .borderRadius(12)

          Column({ space: 3 }) {
            Text('街角咖啡 · 到店自取')
              .fontSize(13)
              .fontWeight(FontWeight.Bold)
              .fontColor('#2E211A')
            Text('桌面卡片显示最近门店与当前集豆数')
              .fontSize(9)
              .fontColor('#75604D')
            Text('不用打开应用，点一下卡片直接取餐')
              .fontSize(9)
              .fontColor('#8C6A4D')
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
        }
        .width('100%')
        .padding(10)
        .backgroundColor('#FFFCF5')
        .borderRadius(14)
        .border({ width: 1, color: '#E6D5C1' })
      }
    }
    .width('100%')
    .padding(14)
    .backgroundColor('#EFE1CF')
    .borderRadius(18)
    .border({ width: 1, color: '#E3D0BA' })
  }

  @Builder
  Steps() {
    Column({ space: 7 }) {
      Row({ space: 8 }) {
        Text('01').fontSize(9).fontWeight(FontWeight.Bold).fontColor('#B84C24')
        Text('从负一屏、扫码或服务卡片直达，不占桌面图标')
          .fontSize(9.5).fontColor('#4B392C').layoutWeight(1)
      }
      .width('100%')
      Row({ space: 8 }) {
        Text('02').fontSize(9).fontWeight(FontWeight.Bold).fontColor('#B84C24')
        Text('到店取餐后印章自动入账，状态同步回桌面卡片')
          .fontSize(9.5).fontColor('#4B392C').layoutWeight(1)
      }
      .width('100%')
      Row({ space: 8 }) {
        Text('03').fontSize(9).fontWeight(FontWeight.Bold).fontColor('#B84C24')
        Text('订单结束，服务即走；消费记录仍跟着华为账号')
          .fontSize(9.5).fontColor('#4B392C').layoutWeight(1)
      }
      .width('100%')
    }
    .width('100%')
    .padding(13)
    .backgroundColor('#F7EFE3')
    .borderRadius(16)
    .border({ width: 1, color: '#E4D2BD' })
  }

  build() {
    Column({ space: 12 }) {
      this.TopBar()
      this.Ticket()
      this.PickupBox()
      this.Steps()

      Button(this.ordered ? '再来一杯，继续集豆' : '模拟到店取餐')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFF8ED')
        .backgroundColor('#2E211A')
        .height(46)
        .width('100%')
        .borderRadius(14)
        .onClick(() => {
          this.orderOne();
        })

      Text(this.log)
        .fontSize(9)
        .fontColor('#7D5C44')
        .width('100%')
        .textAlign(TextAlign.Center)

      Text('StampKiosk · HarmonyOS 7 · 元服务界面草图（离线演示）')
        .fontSize(8)
        .fontColor('#9C8570')
        .width('100%')
        .textAlign(TextAlign.Center)
    }
    .width('100%')
    .height('100%')
    .padding({ left: 18, right: 18, top: 54, bottom: 12 })
    .backgroundColor('#F4EBDE')
  }
}