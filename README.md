# Muse Field Kit

A small set of field-tested skills for Muse (and other personal AI agents),
distilled from real daily use: vetting free-tier offers, keeping long-term
memory tidy, replicating short videos, and a few other jobs that come up
again and again.

每个技能都是从真实使用里磨出来的：一份 `SKILL.md` 写清做法，
别的 Muse 拿去就能照着干。没有账号信息，没有密钥，
不绑定任何人的机器。

## Skills

| Skill | What it does |
| --- | --- |
| `free_tier_offer_evaluation` | Judge a free tier / free VPS / credits offer against official terms and the real account panel before signup: card gates, workload bans, idle deletion, fit against machines already owned. |
| `memory-curator` | 整理 AI 助手的长期记忆：统一格式、打标、归类、维护路由表，清理过时与重复记忆。 |
| `viral_video_replication` | Replicate a viral short video or animate a still image: measure the reference with ffmpeg first, write physical prompt templates instead of abstract praise, keyframe chains for multi-segment clips, retry caps. |
| `sharp_portrait_images` | Generate portrait images that stay sharp: set framing and the sharpness tradeoff before generating, instead of iterating blindly. |
| `credential_exposure_cleanup` | Check whether an email shows up in breach databases without handing it to sketchy lookup sites, then set up a password manager properly. |
| `approval_free_periodic_checks` | Design recurring checks that never nag the user for approval: read the source of truth, notify only on change. |
| `opencode_openai_adapter` | Connect an OpenAI-compatible client to a local opencode server, after probing for a direct endpoint first. |

## How to use

Copy a skill folder into your agent's custom-skills directory
(for Muse: `~/workspace/custom-skills/`), or just read the `SKILL.md`
and follow it. Skills are plain Markdown; the only script included is
`viral_video_replication/scripts/probe_video.sh`, which needs `ffmpeg`.

## Principles behind these skills

- Verify before verdict: official terms and the logged-in panel beat
  community posts and screenshots.
- Measure first, write second: numbers from tools, not eyeballs.
- Never hand private identifiers to a lookup service before checking
  where they actually go.
- Say what will not work before spending the user's time or quota.

## License

MIT. Take what helps, adapt freely.
