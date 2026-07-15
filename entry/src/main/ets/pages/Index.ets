/*
@Entry
@Component
struct Index {
  build() {
    Column() {
      Column(){
        // logo
        Image($r('app.media.log'))
          .width(200)
          .offset({y: 70})
        // 推荐榜单
        List() {
          ListItem() {
            Column() {
              Image($r('app.media.rank'))
                .width('34%')
            }
          }
          ListItem() {
            Column() {
              Image($r('app.media.hot'))
                .width('34%')
            }
          }
          ListItem() {
            Column() {
              Image($r('app.media.scenery'))
                .width('34%')
            }
          }
          ListItem() {
            Column() {
              Image('/images/ski.png')
                .width('34%')
            }
          }
        }
        .listDirection(Axis.Horizontal)
        .position({y: 160})
        .height(82)
        .scrollBar(BarState.Off)
        // 评选规则
        Text('评选规则')
          .position({x: '100%', y: '42%'})
          .translate({x: '-100%'})
          .fontColor('#F6DFC8')
          .fontSize(10)
          .width(54)
          .height(20)
          .backgroundColor('rgba(255, 224, 208, 0.3)')
          .borderRadius({ topLeft: 10, bottomLeft: 10})
          .textAlign(TextAlign.Center)
        // 底部 line
        Image($r('app.media.banner_line'))
          .width('100%')
          .position({x: 0, y: 226})
      }
      .width('100%').height(264).backgroundImage($r('app.media.banner'))

      Row(){
        Row({ space: 5}) {
          Text('北京')
            .fontColor('#5F2B0E').fontSize(16).fontWeight(600)

          Image($r('app.media.ic_home'))
            .width(16).height(16).backgroundColor('#5F2B0E').borderRadius(8).fillColor('#fff')
        }
        .width(163)
        .height(36)
        .linearGradient({
          direction: GradientDirection.Right,
          colors: [['rgba(255, 226, 200, 1)', 0.0],['rgba(230, 175, 138, 1)', 0.5] ]
        })
        .borderRadius(18)
        .justifyContent(FlexAlign.Center)

        Row() {
          Text('口碑目的地').fontColor('#99532E').fontSize(16).fontWeight(500)
        }
        .width(163)
        .height(36)
        .backgroundColor('rgba(248, 213, 184, 0.2)')
        .borderRadius(18)
        .justifyContent(FlexAlign.Center)
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({top: 24, bottom: 24})
      .padding({left: 12, right: 12})

      // 区域三：商业选项菜单
      Row() {
        Text('酒店')
          .width(78).height(36).backgroundColor('#fff').borderRadius(4)
          .shadow({ radius: 8, color: 'rgba(47, 27, 14, 0.07)', offsetX:1, offsetY: 1, fill: true})
          .textAlign(TextAlign.Center).fontSize(16).fontWeight(400)
        Text('景点')
          .width(78).height(36).borderRadius(4).linearGradient({direction: GradientDirection.Right,colors: [['#CC9466', 0.0], ['#B36D3E', 1.0]]})
          .shadow({ radius: 8, color: 'rgba(47, 27, 14, 0.07)', offsetX:1, offsetY: 1, fill: true})
          .textAlign(TextAlign.Center).fontSize(16).fontWeight(400).fontColor('#fff')
        Text('夜游')
          .width(78).height(36).backgroundColor('#fff').borderRadius(4)
          .shadow({ radius: 8, color: 'rgba(47, 27, 14, 0.07)', offsetX:1, offsetY: 1, fill: true})
          .textAlign(TextAlign.Center).fontSize(16).fontWeight(400)
        Text('美食')
          .width(78).height(36).backgroundColor('#fff').borderRadius(4)
          .shadow({ radius: 8, color: 'rgba(47, 27, 14, 0.07)', offsetX:1, offsetY: 1, fill: true})
          .textAlign(TextAlign.Center).fontSize(16).fontWeight(400)
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({left: 12, right: 12})

      Row({ space: 35}) {
        // 标题
        Row({ space: 3 }) {
          Image($r('app.media.hot'))
            .width(16)
            .fillColor('#CC9466')
          Text('近期热门')
            .fontColor('#673915').fontSize(14).fontWeight(600)
        }
        .margin({top: 15, bottom: 15})
        .backgroundImage($r('app.media.select'))
        .backgroundImagePosition(Alignment.Bottom)

        // 选项
        Row() {
          Text('必打卡').fontSize(14).fontColor('#6666')
          Text('滑雪').fontSize(14).fontColor('#6666')
          Text('亲子').fontSize(14).fontColor('#6666')
          Text('自然风光').fontSize(14).fontColor('#6666')
        }
        .layoutWeight(1).justifyContent(FlexAlign.SpaceBetween)
      }
      .width('100%').padding({left: 12, right: 12})

      Text('北京近期热门景点榜')
        .fontSize(24).fontWeight(600).fontColor('#3D1A07').lineHeight(34)

      List() {
        ListItem() {
          Row({ space: 8}){
            // 图片区域
            Row() {
              Image($r('app.media.universal'))
                .width(88).height(175).borderRadius(5)
              Text('No.1')
                .width(50).height(28).backgroundImage($r('app.media.no_icon')).position({x: -4})
                .textAlign(TextAlign.Center).fontSize(11).fontWeight(700)
            }
            Column({ space: 6}){
              // 标题
              Row() {
                Text('北京环球度假区')
                  .fontSize(16).fontWeight(600).lineHeight(20).fontColor('#000')
                Image($r('app.media.dianzan'))
                  .width(18).fillColor('#444')
              }
              .width('100%').justifyContent(FlexAlign.SpaceBetween)
              // 评分
              Row({space: 8}) {
                Row() {
                  Image($r('app.media.dianzan'))
                    .width(10).fillColor('#fff')
                  Text('10')
                    .fontSize(12).fontColor('#fff')
                }
                .padding(4).borderRadius(4)
                .linearGradient({direction: GradientDirection.Left, colors: [['#FF856E', 0.1], ['#FF902A', 1.0]]})
                Row({space: 3}) {
                  Text('4.5分')
                    .fontSize(12).fontColor('#666')
                  Text('1.8w条点评')
                    .fontSize(12).fontColor('#666')
                }
                Text('￥308起')
                  .fontSize(12).fontColor('#666')
              }
              .width('100%')
              .justifyContent(FlexAlign.Start)

              // 上榜理由
              Row() {
                Text() {
                  ImageSpan($r('app.media.dianzan'))
                    .width(16)
                  Span('上榜理由:')
                    .fontSize(13)
                    .fontWeight(600)
                    .fontColor('#5f2b0e')
                  Span('这个冬天来环球影城，一起沉浸在冬日独有的浪漫，漫步在雪花飞舞的雪天，创造专属于')
                    .fontColor('#5f2b0e')
                    .fontSize(13)
                }
                .maxLines(3)
                .textOverflow({overflow: TextOverflow.Ellipsis})
              }
              .width('100%')
              .height(72)
              .backgroundColor('#fff7f1')
              .padding(8)
              .alignItems(VerticalAlign.Top)
              .borderRadius(4)

              // 标签
              Row({ space: 5}) {
                Text('嗨玩乐园')
                  .padding(4).border({width: 1, color: '#99AECA'}).borderRadius(4).fontSize(10).fontColor('#99AECA')
                Text('游乐园')
                  .padding(4).border({width: 1, color: '#99AECA'}).borderRadius(4).fontSize(10).fontColor('#99AECA')
              }
              .width('100%')

              // 地址
              Row({space: 5}) {
                Image($r('app.media.ic_discover'))
                  .width(11).fillColor('#999')
                Text('北京 · 果园环岛/通州区 距您36.7km')
                  .fontSize(12).fontColor('#999')
              }
              .width('100%')
            }
            .layoutWeight(1)
          }
          .width('100%').padding(12).backgroundColor('#fff').borderRadius(5)
          .shadow({ radius: 8, color: 'rgba(0, 0, 0, 0.1)', offsetX: 0, offsetY: 2, fill: true})
          .alignItems(VerticalAlign.Top)
        }
        .padding({ left:12,right:12,top:6,bottom:6 })
      }
      .scrollBar(BarState.Off)
    }
  }
}
*/
import { faceDetector } from '@kit.CoreVisionKit'
import { curves } from '@kit.ArkUI'

//1.定义接口(每个列表项的数据)
interface Imagecount{
  url:string,
  count:number
}

//需求1:遮罩层显隐 透明度opacity 0-1 层级zindex -1-99
//需求2::图片缩放 缩放scale 0-1

//思路1:准备一个变量,控制显隐
//思路2:每次收下卡片，判断是否收集集齐，集齐显示中奖页面

//求随机数 Math.random()
//向下取整 Math.floor()
console.log('随机数',Math.floor(Math.random() * 6))

@Entry
@Component
struct Index {

  //2.基于我们的接口去准备数据
  @State images: Imagecount[] = [
    {url:`app.media.bg_00`,count:0},
    {url:'app.media.bg_01',count:0},
    {url:'app.media.bg_02',count:0},
    {url:'app.media.bg_03',count:0},
    {url:'app.media.bg_04',count:0},
    {url:'app.media.bg_05',count:0}
  ]

  //控制遮罩的显隐
  @State maskOpacity: number = 0//透明度
  @State maskZindex: number = -1//显示层级

  //控制图片的缩放
  @State maskImgX: number = 0//水平方向缩放比
  @State maskImgY: number = 0//垂直方向缩放比

  //随机的生肖卡序号 0-5
  @State randomIndex: number = -1


  //控制中大奖遮罩显隐
  @State isGet: boolean = false

  //奖品
  @State arr: string[] = ['pg','hw']
  @State prize: string = ''//默认没中奖

  build() {
    Stack(){
      //初始化布局结构
      Column() {
        Flex({wrap:FlexWrap.Wrap,justifyContent:FlexAlign.SpaceAround}){
          ForEach(this.images,(item:Imagecount,indx:number) =>{
            Badge({
              count:item.count,
              position:BadgePosition.RightTop,
              style:{
                fontSize:12,
                badgeSize:16,
                badgeColor:'#FA2A2D'
              }
            })
            {
              Image($r(item.url))
                .width(100)
                .margin({bottom:20})
            }
          })
          Button('立即抽卡')
            .backgroundColor('#ef5c8e')
            .width(200)
            .margin({top:40})
            .onClick(()=>{
              //点击时，修改遮罩参数，让遮罩层显示
              this.maskOpacity = 1
              this.maskZindex = 99

              // //点击时图片需要缩放
              this.maskImgX = 1
              this.maskImgY = 1

              //计算随机数 Math.random() [0,1)*6
              this.randomIndex = Math.floor(Math.random() * 6)
              console.log('抽中了',this.randomIndex)
            })
        }
        .margin({top:40})
        .width('100%')
        .height('100%')
      }
      .margin({top:100})
      .width('100%')
      .height('100%')
      // .backgroundColor(Color.Pink)

      //抽卡遮罩层
      Column({space:30}){
        Text('获得生肖卡')
          .fontColor(Color.White)
          .fontSize(25)
          .fontWeight(FontWeight.Bold)
        Image($r(`app.media.img_0${this.randomIndex}`))
          .width(200)
          //控制元素的缩放
          .scale({
            x:this.maskImgX,
            y:this.maskImgY
          })
          .animation({
            duration:500
          })
        Button('开心收下')
          .width(200)
          .height(50)
          .backgroundColor(Color.Transparent)
          .border({ width:2, color:Color.White})
          .onClick(()=>{
            //点击时，修改遮罩参数，让遮罩层隐藏
            this.maskOpacity = 0
            this.maskZindex = -1

            //图像重置缩放比为0
            this.maskImgX = 0
            this.maskImgY = 0

            //开心收下
            // this.images [this.randomIndex].count++
            // console.log('收下后',this.randomIndex,this.images[this.randomIndex].count)
            this.images[this.randomIndex] = {
              url:`app.media.img_0${this.randomIndex}`,
              count:this.images[this.randomIndex].count + 1
            }

            //每次收完卡片，需要进行简单的检索，判断是否集齐
            //需求: 判断数组项的count ，是否都大于0，只要有一个等于0，就意味着没集齐
            let flag: boolean = true//假设集齐
            //验证是否集齐
            for (let item of this.images){
              if (item.count == 0){
                flag = false//没集齐
                break//后面的没必要判断，直接跳出循环
              }
            }
            this.isGet = flag

            //判断是否中奖了，如果是，需要抽奖
            if (flag){
              let randomIndex: number = Math.floor(Math.random() *2)
              this.prize = this.arr[randomIndex]
            }
          })
      }
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .height('100%')
      //颜色十六进制色值，如果是八位，前两位就是透明度
      .backgroundColor('#cc000000')
      //设置透明度
      .opacity(this.maskOpacity)
      .zIndex(this.maskZindex)
      //动画效果 animation 当我们元素有动画的改变，可以添加animation做动画
      .animation({
        duration:500
      })

      //抽大奖的遮罩层
      if (this.isGet) {
        Column({space:30}){
          Text('恭喜获得手机一部')
            .fontColor(Color.White)
            .fontSize(25)
            .fontWeight(700)
          Image($r(`app.media.${this.prize}`))
            .width(300)
          Button('再来一次')
            .width(200)
            .height(50)
            .backgroundColor(Color.Transparent)
            .border({width:2,color:Color.White})
            .onClick(()=>{
              this.isGet = false
              this.prize = ''
              this.images = [
                {url:`app.media.bg_00`,count:0},
                {url:'app.media.bg_01',count:0},
                {url:'app.media.bg_02',count:0},
                {url:'app.media.bg_03',count:0},
                {url:'app.media.bg_04',count:0},
                {url:'app.media.bg_05',count:0}
              ]
            })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#cc000000')
        .justifyContent(FlexAlign.Center)
      }
    }
  }
}