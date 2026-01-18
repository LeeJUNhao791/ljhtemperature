import { McLineChart,Options } from '@mcui/mccharts';
import { router } from '@kit.ArkUI';

const xData:Array<string> = ['00:00', '02:00', '04:00', '06:00', '08:00', '10:00', '12:00',
  '14:00', '16:00', '18:00', '20:00', '22:00']

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State isChange: boolean = true
  @State defOptions: Options = new Options({
    xAxis: {
      //设置X轴的相关样式与功能
      data: xData
    },
    //带阴影的
    series: [
      {
        name: "温度", //图列文字
        color: '#ff40bf4d', //图列颜色
        lineStyle: {
          width: 2, //折线宽度
          color: '#ff2d9924'//折线显色
        },
        //平滑曲线
        smooth: true,
        //区域颜色,线性渐变
        areaStyle: {
          show: true,
          gradient: ['#ff22ba31', '#ff73bc0e']
        },
        data: [18, 17, 16, 15, 16, 18, 22, 25, 26, 24, 21, 19]
      }]
  })
  @State updateData: Options = new Options({
    xAxis: {
      //设置X轴的相关样式与功能
      data: xData
    },
    yAxis: {
      //设置Y轴的相关样式与功能
      name: '温度'
    },
    //带阴影的
    series: [
      {
        name: "温度", //图例文字
        color: '#ff40bf4d', //图例颜色
        lineStyle: {
          width: 2, //折线宽度
          color: '#ff2d9924'//折线显色
        },
        //平滑曲线
        smooth: true,
        //区域颜色，线性渐变
        areaStyle: {
          show: true,
          gradient: ['#ff22ba31', '#ff73bc0e']
        },
        data: [22, 23, 20, 16, 18, 18, 25, 20, 20, 18, 25, 19]
      }]
  })
  @State currentTemp: number = 22.5 //当前温度
  @State minTmp: number = 15 //最低温度
  @State maxTmp: number = 26 //最高温度
  @State updateTime: string = new Date().toLocaleString('zh-CN', { hour12: false })

  build() {
    Column() {
      Row() {
        Text("温度监测:24小时温度变化")
          .fontSize(27)
          .fontWeight(FontWeight.Bold)
          .fontColor('#ff333333')
          .margin({ top: 20, bottom: 20 })
      }
      .padding({ left: 20, right: 20 })

      Column() {
        Text(`${this.currentTemp}°C`)
          .fontSize(64)
          .fontWeight(FontWeight.Bold)
          .fontColor('#ff4CAF50')
          .margin({ bottom: 10 })
          .onClick(() => {
            this.isChange = !this.isChange
          })

        Row() {
          Text('当前温度')
            .fontSize(28)
            .fontColor('#ff999999')
          //填充空白组件
          Blank()
          Button('查看温度详情')
            .fontSize(20)
            .fontColor('#ff007DFF')
            .backgroundColor('#00000000')
            .border({ width: 0 })
            .onClick(() => {
              //点击查看详情
              router.pushUrl({
                url: 'pages/DetailPage'
              })
            })
        }.width('50%')
        .margin({ bottom: 10 })

        Column() {
          Text(`更新时间:${this.updateTime}`)
            .fontSize(24)
            .fontColor(Color.Pink)
          Text(`今日范围:${this.minTmp.toFixed(1)}°C~${this.maxTmp.toFixed(1)}°C`)
            .fontSize(24)
            .fontColor(Color.Pink)
        }
        .width('90%')
      }
      .height('25%')
      .width('100%')
      .backgroundColor('#ffffff')
      .borderRadius(20)
      .shadow({
        radius: 6,
        color: '#33000000',
        offsetX: 2,
        offsetY: 2
      })

      McLineChart({ options: this.isChange ? this.defOptions : this.updateData })
        .height('50%')
        .margin({ left: 20, right: 20, bottom: 20 })
        .borderRadius(20)
        .shadow({
          radius: 6,
          color: '#33000000',
          offsetX: 2,
          offsetY: 2
        })

      Row() {
        this.TempStatusItem('最低温度', `${this.minTmp.toFixed(1)}°C`, '#ff2196F3')
        this.TempStatusItem('当前温度', `${this.currentTemp}°C`, '#ff4CAF50')
        this.TempStatusItem('最高温度', `${this.maxTmp.toFixed(1)}°C`, '#ffF44336')
      }
      .width('100%')
      .height('15%')
      .padding({ left: 20, right: 20, bottom: 20 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f5f5')
  }


  @Builder
  TempStatusItem(title: string, value: string, color: string) {
    Column() {
      Text(value)
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor(color)
      Text(title)
        .fontSize(18)
        .fontColor('#ff999999')
        .margin({ top: 5 })
    }
    .layoutWeight(1)
    .height('100%')
    .backgroundColor('#ffffffff')
    .borderRadius(15)
    .justifyContent(FlexAlign.Center)
    .margin({ left: 10, right: 10 })
    .shadow({
      radius: 4,
      color: '#22000000',
      offsetX: 1,
      offsetY: 1
    })
  }
}