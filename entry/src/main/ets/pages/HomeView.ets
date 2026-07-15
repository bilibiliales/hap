@Builder
export function HomeViewBuilder(name: string, param: string) {
  HomeView({ name: name, value: param });
}

@Component
export struct HomeView {
  navPathStack: NavPathStack = new NavPathStack();
  name: string = '';
  @State value: string = '';
  context = this.getUIContext().getHostContext();

  private categoryIcons: string[] = ['🛋️', '🍳', '🛏️', '🏠'];
  private categoryNames: string[] = ['客厅家具', '厨房电器', '卧室家具', '家居饰品'];

  build() {
    NavDestination() {
      Column() {
        Scroll() {
          Column() {
            // 精选内容
            this.featuredSection()

            // 分类导航
            this.categorySection()

            // 热门推荐
            this.recommendSection()
          }
          .width('100%')
          .padding({ left: 16, right: 16, bottom: 16 })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F5F5')
    }
    .title(`${this.name}`)
    .hideTitleBar(true)
  }

  @Builder
  featuredSection() {
    Column() {
      Text('精选内容')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .width('100%')
        .margin({ bottom: 12 })

      Row() {
        // 左侧图片
        Column() {
          Image($r('app.media.zhoujielun'))
            .width('100%')
            .height('100%')
            .backgroundColor('#E8D5B7')
        }
        .width('48%')
        .height(160)
        .borderRadius(12)
        .clip(true)

        // 右侧图片
        Column() {
          Image($r('app.media.zhoujielun'))
            .width('100%')
            .height('100%')
            .backgroundColor('#D5E8D4')
        }
        .width('48%')
        .height(160)
        .borderRadius(12)
        .clip(true)
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .width('100%')
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin({ bottom: 12 })
  }

  @Builder
  categorySection() {
    Column() {
      Text('分类导航')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .width('100%')
        .margin({ bottom: 16 })

      Row() {
        ForEach(this.categoryNames, (item: string, index: number) => {
          Column() {
            Text(this.categoryIcons[index])
              .fontSize(40)
              .margin({ bottom: 8 })

            Text(item)
              .fontSize(14)
              .fontColor('#333333')
          }
          .width('25%')
          .justifyContent(FlexAlign.Center)
        })
      }
      .width('100%')
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin({ bottom: 12 })
  }

  @Builder
  recommendSection() {
    Column() {
      Text('热门推荐')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .width('100%')
        .margin({ bottom: 12 })

      // 商品1
      Row() {
        Column() {
          Image($r('app.media.zhoujielun'))
            .width('100%')
            .height('100%')
            .backgroundColor('#E0E0E0')
        }
        .width(120)
        .height(120)
        .borderRadius(12)
        .clip(true)

        Column() {
          Text('北欧简约布艺沙发')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')
            .margin({ bottom: 8 })

          Text('三人座 可拆洗')
            .fontSize(14)
            .fontColor('#999999')
            .margin({ bottom: 12 })

          Text('¥ 2,999')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#4A90D9')
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ left: 16 })
        .layoutWeight(1)
      }
      .width('100%')
      .padding(12)
      .backgroundColor('#FAFAFA')
      .borderRadius(12)
      .margin({ bottom: 12 })

      // 商品2
      Row() {
        Column() {
          Image($r('app.media.zhoujielun'))
            .width('100%')
            .height('100%')
            .backgroundColor('#D0D0D0')
        }
        .width(120)
        .height(120)
        .borderRadius(12)
        .clip(true)

        Column() {
          Text('实木餐桌椅组合')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#333333')
            .margin({ bottom: 8 })

          Text('一桌四椅 原木色')
            .fontSize(14)
            .fontColor('#999999')
            .margin({ bottom: 12 })

          Text('¥ 3,599')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor('#4A90D9')
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ left: 16 })
        .layoutWeight(1)
      }
      .width('100%')
      .padding(12)
      .backgroundColor('#FAFAFA')
      .borderRadius(12)
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(12)
  }
}
