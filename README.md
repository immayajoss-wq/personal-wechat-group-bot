# personal-wechat-group-bot

一套在 Windows 上从 0 搭建个人微信群 AI bot 的实测方法存档（2026-12-25 跑通）：
专用小号进已有个人微信群、仅 @ 回复、白名单私聊、联网搜索、看图、语音转文字、模型兜底、后台开机自启。

完整搭建步骤、配置数值、验收清单和排障速查见 [SKILL.md](SKILL.md)。

## 仓库内容（均为原创）

| 路径 | 内容 |
|---|---|
| `SKILL.md` | 从 0 搭建全流程 skill：路线取舍、钉版版本、配置、白名单、人格隐私、额度控制、验收与排障 |
| `references/persona-template.md` | 脱敏人格提示词模板（占位符版，不含任何真实身份信息） |
| `assets/astrbot_plugin_deemo_web/` | 自写只读联网插件：`web_search` + `web_fetch`，纯标准库，SSRF 公网校验 |
| `assets/astrbot_plugin_deemo_notes/` | 自写群记事插件：`note_add` + `note_read`，本地文件轻量长期记忆，群聊专用、写入脱敏拦截 |
| `assets/start-deemo.ps1` | 后台自启脚本模板：端口查重、隐藏窗口、工作目录锁定、日志 |

## 不包含什么

本仓库**不打包任何第三方代码或二进制**，也不含任何账号、token、API Key、聊天记录。
第三方组件请按 SKILL.md 的钉版从上游自行获取，许可证见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)：

- agent-wechat（MIT）— 非官方协议 daemon
- astrbot-plugin-wechat-native（MIT）— AstrBot 微信适配插件
- AstrBot（AGPL-3.0）— bot 框架；本仓库的联网插件调用 AstrBot API，故本仓库整体以 AGPL-3.0 发布
- Gemini / Groq — 模型 API 服务，各自条款适用，Key 自备

## 重要声明

- 这是非官方方案：agent-wechat 是逆向协议客户端，使用可能违反微信服务条款，**专用小号有被限制或封号的风险**，腾讯改协议也会使方案失效。主号不要挂自动化。
- 与腾讯/微信、Google、Groq、AstrBot、agent-wechat 等各方**无任何隶属或背书关系**；文中产品名仅用于说明互操作对象。
- 联网插件的搜索走 DuckDuckGo HTML 与 Bing RSS 公开端点，使用者应自行确认符合对应服务条款并控制频率；抓取只限公开页面，遵守目标站点规则。
- 群聊内容和图片会发送给所配置的模型服务商处理；进群前应告知群成员这是 AI bot。免费档 API 的数据使用条款请先读再用。
- 本存档按「现状」提供，不保证持续可用；照做前先读 SKILL.md 的风险与红线章节。

## 许可证

AGPL-3.0，见 [LICENSE](LICENSE)。
