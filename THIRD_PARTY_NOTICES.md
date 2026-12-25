# Third-party notices

本仓库不包含以下第三方组件的代码或二进制，仅在文档中引用其名称、版本与上游地址以说明互操作关系。各组件按其自身许可证从上游获取：

| 组件 | 实测版本 | 许可证 | 上游 |
|---|---|---|---|
| agent-wechat | v4.12.1 | MIT (Copyright (c) 2026 Nick Yu and contributors) | https://github.com/thisnick/agent-wechat |
| astrbot-plugin-wechat-native | v0.4.27 (commit c4d8cc03513ab96bf7aace639c9f5a681f0ecde1) | MIT (Copyright (c) 2026 neo.zhu; Copyright (c) 2026 Wings-030, modifications) | https://github.com/neozhu/astrbot-plugin-wechat-native |
| AstrBot | 4.30.5 | GNU AGPL-3.0 | https://github.com/AstrBotDevs/AstrBot |
| uv / Python | — | Apache-2.0/MIT / PSF | https://github.com/astral-sh/uv · https://www.python.org |

服务（非代码分发，各自条款适用）：

- Google Gemini API（AI Studio）— 主模型与图片转述
- Groq API — 回退模型与 Whisper 语音转文字
- DuckDuckGo HTML / Bing RSS — 联网插件的搜索端点
- 微信 / WeChat（腾讯）— 非官方协议接入对象，可能违反其服务条款，账号风险自负

商标与产品名归各自权利人所有，本仓库与上述各方无隶属或背书关系。

本仓库原创内容（文档、人格模板、联网插件、自启脚本）以 AGPL-3.0 发布，见 LICENSE。
其中联网插件调用 AstrBot 的插件 API（`astrbot.api`），按 AGPL-3.0 兼容口径发布。
