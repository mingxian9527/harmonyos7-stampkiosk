# StampKiosk

HarmonyOS 7 元服务开发界面示例，中文名“街角咖啡随行卡”。牛皮纸与咖啡棕配色的票根式集章页，初始四枚实心印章、两枚虚线空章；点击“模拟到店取餐”后变为五枚印章，右侧出现取餐号 A17，下方展示少冰燕麦拿铁取餐凭证。页面数据均为离线演示，工程以普通 entry 壳运行，真正上架元服务所需的 module.json5 改造清单见 article.md 第五节。

- 包名：com.example.stampkiosk
- 入口页：entry/src/main/ets/pages/Index.ets
- 运行环境：DevEco Studio / HarmonyOS 7 API 26 模拟器
- 文章：article.md
- 成品截图：screenshots/01_四枚印章与桌面卡片预览.png、screenshots/02_到店取餐后第五枚印章入账.png