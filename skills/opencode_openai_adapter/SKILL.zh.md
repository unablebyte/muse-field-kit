# 把 OpenAI 客户端接到 opencode

## 先查有没有直连端点

- 动手做任何东西之前，先探一下 opencode 有没有 OpenAI 兼容的 chat completions 端点。

- chat completions 路径返回 HTML 页面或 404，说明直连路径不存在，不是认证失败。

- 没有直连端点能返回 JSON 格式的 chat completions 时，停下来做一个适配器。

## 做适配器

- 用 `POST /session` 创建会话，用 `POST /session/{id}/message` 发送每条消息。

- 创建会话之前先在 opencode 里选好要用的模型，因为没选模型就创建的会话会失败。

- 创建会话时报项目已失效，就在 opencode 里加一个项目目录，然后重新创建会话。

- 登录 opencode 时如果问用户名，用用户名 `opencode`。

- 适配器作为一个独立的小服务跑，端口和 opencode 的网页端口分开。

- opencode 的端口保持私有，宿主支持发布端口时只发布适配器的端口。

## 配置客户端

- 把 OpenAI 兼容客户端指向适配器的 base URL，带上客户端预期的尾部 `/v1` 路径。

- 客户端的 API key 设为 opencode 的密码，走宿主的凭据组件或已连接账号的流程，绝不要让用户把密码贴进聊天。

- 客户端的模型名设为适配器转发给 opencode 的那个模型。

## 验证连接

- 先经适配器发一次非流式 chat completion，确认有 JSON 格式的补全返回。

- 接着发一次流式 chat completion，因为流式失败可能藏在一条能用的非流式路径后面。

- 流式返回网关错误时，修适配器的流式代码，然后两条路径都重测。

- 汇报 base URL、模型名和 key 存放的位置，并确认用户把客户端端到端测过了。

## 判断宿主是否适合这个活

- 回答里区分「今晚试一下」和「长期托管」，并写明你核实过的宿主闲置暂停、运行时长上限和容量。

- 承诺常开使用之前，先查宿主条款对代理、隧道或中转服务的禁令。

- 试用宿主会暂停或容量不够时，把适配器挪到允许这类流量且能一直开着的宿主上。

## 可用连接器

- [Instabox](~/workspace/custom-connectors/custom.instabox/CONNECTOR.md)：用来创建试用机器、运行适配器并发布它的端口。

- 用 `muse.connector_search` 找其他连接器，用 `muse.skill_search` 找相关技能。

- 如果这里没有合适的，去网上找一个有人维护的 API 或 MCP 服务，用 [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md) 接上，或者自己建一个自定义连接器。

## 效果更好的替代做法

- 用户只需要一个模型、不需要 opencode 本身时，用一个本来就讲 OpenAI 兼容协议的服务商。

- 用户已经有长期宿主时，适配器从一开始就跑在长期宿主上，不要先在试用宿主上测、之后再搬。
