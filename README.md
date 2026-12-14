# Muse Field Kit

给 Muse 和其他个人 AI 助手用的实战技能集，全部从真实日常使用里磨出来：
免费羊毛把关、长期记忆整理、爆款视频复刻，还有几个反复用到的活。

A small set of field-tested skills for Muse (and other personal AI agents),
distilled from real daily use: vetting free-tier offers, keeping long-term
memory tidy, replicating short videos, and a few other jobs that come up
again and again.

每个技能就是一份 `SKILL.md` 写清做法，别的 Muse 拿去就能照着干。
没有账号信息，没有密钥，不绑定任何人的机器。
每个技能中英文各一份：英文主文件配 `SKILL.zh.md` 中文版，
中文主文件配 `SKILL.en.md` 英文版。

Each skill is a single `SKILL.md` that spells out the method, ready for
another Muse to pick up and follow. No account details, no keys, nothing
tied to anyone's machines.
Every skill comes in both languages: English main files pair with a
Chinese `SKILL.zh.md`, and the Chinese main file pairs with an English
`SKILL.en.md`.

## 技能列表 / Skills

| 技能 Skill | 做什么 What it does |
| --- | --- |
| `free_tier_offer_evaluation` | 免费羊毛把关：注册前先查官方条款和真实面板，绑卡门槛、用途禁令、闲置回收、和已有机器是否重复，一次说清。Judge a free tier / free VPS / credits offer against official terms and the real account panel before signup: card gates, workload bans, idle deletion, fit against machines already owned. |
| `memory-curator` | 记忆整理：统一格式、打标、归类、维护路由表，清理过时与重复记忆。Organize an AI assistant's long-term memory: unify the format, tag, categorize, maintain a routing index, and clean out stale or duplicate entries. |
| `viral_video_replication` | 爆款视频复刻：先用 ffmpeg 量参考视频，再写物理化提示词；含多段首尾关键帧链和重试上限。Replicate a viral short video or animate a still image: measure the reference with ffmpeg first, write physical prompt templates instead of abstract praise, keyframe chains for multi-segment clips, retry caps. |
| `sharp_portrait_images` | 人物图清晰度：生成前先定取景和清晰度取舍，少盲目迭代。Generate portrait images that stay sharp: set framing and the sharpness tradeoff before generating, instead of iterating blindly. |
| `credential_exposure_cleanup` | 邮箱泄露自查：不把邮箱送给来路不明的查询站，查完再配好密码管理器。Check whether an email shows up in breach databases without handing it to sketchy lookup sites, then set up a password manager properly. |
| `approval_free_periodic_checks` | 免审批定期检查：读源头数据、只在有变化时通知，不天天弹审批烦人。Design recurring checks that never nag the user for approval: read the source of truth, notify only on change. |
| `opencode_openai_adapter` | opencode 适配：先探有没有直连端点，再给本地 opencode 接 OpenAI 兼容客户端。Connect an OpenAI-compatible client to a local opencode server, after probing for a direct endpoint first. |
| `mistake_to_guardrail` | 重复犯错变检查：同一个错犯第二次，就变成一条能自动执行的核对。Turn a repeated mistake into a mechanical check that fires before the act. |
| `prove_it_by_running` | 改完真跑证明：跑最小真实路径、留证据、查反例，再说完成。Prove a change by running the real end-to-end path and capturing evidence. |
| `parallel_review_panel` | 大决定并行复核：几个复核者从不同角度挑刺，按证据汇总再拍板。Parallel reviewers from different angles before a consequential decision. |

## 怎么用 / How to use

把技能文件夹拷进你的助手自定义技能目录（Muse 是
`~/workspace/custom-skills/`），或者直接读 `SKILL.md` 照着做。
技能都是纯 Markdown，唯一的脚本是
`viral_video_replication/scripts/probe_video.sh`，需要 `ffmpeg`。

Copy a skill folder into your agent's custom-skills directory
(for Muse: `~/workspace/custom-skills/`), or just read the `SKILL.md`
and follow it. Skills are plain Markdown; the only script included is
`viral_video_replication/scripts/probe_video.sh`, which needs `ffmpeg`.

## 背后的原则 / Principles behind these skills

- 先核实再下结论：官方条款和登录后的真实面板，胜过社区帖子和截图。
  Verify before verdict: official terms and the logged-in panel beat
  community posts and screenshots.
- 先测量再下笔：数字来自工具，不靠肉眼估。
  Measure first, write second: numbers from tools, not eyeballs.
- 私人标识交出去之前，先查清它到底发到哪里。
  Never hand private identifiers to a lookup service before checking
  where they actually go.
- 做不到的先说清，再花用户的时间和额度。
  Say what will not work before spending the user's time or quota.

## 许可证 / License

MIT。拿去用，随意改。
MIT. Take what helps, adapt freely.
