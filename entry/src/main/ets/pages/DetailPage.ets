import { McLineChart, Options } from '@mcui/mccharts'
import { promptAction, router, TreeView } from '@kit.ArkUI';


interface Week_1 {
  day: string,
  max: number,
  min: number
}

@Entry
@Component
struct DetailPage {
  @State message: string = 'Hello World';

  @State defOptions : Options = new Options({
    xAxis:{
      data: ['周一','周二','周三','周四','周六','周日']
    },
    //两个折线
    series: [ //设置折线区的相关样式与功能
      {
        name:'周最高气温',
        data:[28,29,16,18,20,21,25],
        color: '#FF0000'
      },
      {
        name:'周最低气温',
        data:[10,9,13,15,17,18,21],
      },
    ]
  })

  formatDateNatural(date : Date) : string {
    const  month = date.getMonth() + 1;//月份从0开始
    const  day = date.getDay();//月份从0开始
    let  hour = date.getHours();//月份从0开始
    const  minute = date.getMinutes()//月份从0开始

    const isAM = hour < 12;
    const ampm = isAM ? '上午' : '下午';
    hour  = hour % 12 || 12;//12小时制
    return `${month}月${day}日 ${ampm}${hour}:${minute}`;
  }

  @State avgTemp : number = 22.5
  @State humidity : number = 65
  @State windSpeed : number = 3.2
  @State updateTime : string = new Date().toLocaleString('zh-CN',{
    month: "numeric", //1月、2月
    day: "numeric", //1日、2日
    hour: "numeric",//小时
    minute: "numeric",//分钟
    hour12: true
  })
  build() {
    Column() {
      //页面标题
      Row() {
        Button("返回")
          .fontSize(24)
          .fontColor(Color.Orange)
          .backgroundColor('#000000')
          .border({ width: 0 })
          .onClick(() => {
            //返回上一页
            router.back()
          })
        Text("温度详情")
          .fontSize(32)
          .fontWeight(FontWeight.Bold)
          .fontColor('#ff3333')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Button('刷新')
          .fontSize(24)
          .fontColor('#ff007DFF')
          .backgroundColor('#000000')
          .border({ width: 0 })
          .onClick(() => {
            this.refreshData()
          })
      }
      .padding({
        left: 20,
        right: 20,
        top: 10,
        bottom: 10
      })
      .backgroundColor("#ffffff")

      //本周概览
      Column() {
        Text('本周温度概览')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#ff333333')
          .margin({ bottom: 15 })

        Row() {
          this.WeeklyStatItem('平均温度', `${this.avgTemp}°C`, '#ff4CAF50')
          this.WeeklyStatItem('最高温度', `26°C`, '#ffff6b6b')
          this.WeeklyStatItem('最低温度', `15°C`, '#ff4d79ff')
        }
        .width('100%')
        .height('40%')
        .margin({ bottom: 10 })

        Text(`更新时间:${this.updateTime}`)
          .fontSize(18)
          .fontColor('#ff999999')
      }
      .width('100%')
      .height('25%')
      .backgroundColor('#ffffff')
      .borderRadius(20)
      .margin({ left: 20, right: 20, bottom: 20 })
      .shadow({
        radius: 6,
        color: '#33000000',
        offsetX: 2,
        offsetY: 2,
      })
      .padding(15)

      //一周温度趋势图
      McLineChart({ options: this.defOptions })
        .height('40%')
        .margin({ left: 20, right: 20, bottom: 20 })
        .borderRadius(20)
        .shadow({
          radius: 6,
          color: '#33000000',
          offsetX: 2,
          offsetY: 2
        })

      //环境信息
      Column() {
        Text('环境信息')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor('#ff333333')
          .margin({ bottom: 15 })

        Row() {
          this.EnvironmentItem('湿度', `${this.humidity}%`, '#ff2196F3')
          this.EnvironmentItem('风速', `${this.windSpeed}m/s`, '#ff9C27B0')
          this.EnvironmentItem('气压', `1013 hPa`, '#ffFF9900')
        }
        .width('100%')
        .height('40%')
      }
      .width('100%')
      .height('25%')
      .backgroundColor('#ffffff')
      .borderRadius(20)
      .margin({ left: 20, right: 20, bottom: 20 })
      .shadow({
        radius: 6,
        color: '#33000000',
        offsetX: 2,
        offsetY: 2
      })
      .padding(15)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }

  @Builder
  WeeklyStatItem(title:string,value:string,color:string){
    Column(){
      Text(value)
        .fontSize(26)
        .fontWeight(FontWeight.Bold)
        .fontColor(color)
      Text(title)
        .fontSize(20)
        .fontColor('#ff999999')
        .margin({top:5})
    }
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  EnvironmentItem(title:string,value:string,color:string){
    Column(){
      Text(value)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(color)
      Text(title)
        .fontSize(18)
        .fontColor('#ff999999')
        .margin({top:5})
    }
    .layoutWeight(1)
    .justifyContent(FlexAlign.Center)
  }


  refreshData(): void{
    // 模拟刷新数据
    this.updateTime = new Date().toLocaleString('zh-CN', {
      month: 'short',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    })

    // 随机更新环境数据
    this.humidity = 60 + Math.floor(Math.random() * 10)
    this.windSpeed = 2.5 + Math.random() * 2

    // 显示刷新提示
    console.log('数据已刷新')
    promptAction.showToast({message:'数据已经刷新'})
  }
}