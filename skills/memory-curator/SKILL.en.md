---
name: memory-curator
description: Organize an AI assistant's long-term memory: unify messy memories into a "timestamp + information" format, tag them by a judgment mechanism, file them into category files, and maintain a detailed routing table plus a scratch ledger in the main entry file. Must be used when the user says "organize my memory", "my memory is a mess", "categorize my memories", "add a new memory category", or "clean up outdated memories", or complains that a memory cannot be found, is duplicated, or is out of date. This skill ships a complete folder architecture, default categories (customizable), writing format, judgment mechanism and tag system, assumes nothing about the user's existing memory setup, and can build one from zero.
---

# Memory Curator

The value of memory is not in writing it down, but in finding it again. The only standard for classification is "in what situation will this be needed next time" — every category must be able to say in one sentence "when to read it"; a category that cannot say that does not stand.

This skill assumes the user has no memory system at all. First judge the environment, then execute by the architecture, format and judgment mechanism below; the text uses local files as the example, and when the user uses a notes app or another medium, map "file" to the pages or notes in that medium — the architecture and rules stay the same.

## Step 0: Judge the environment

Before touching anything, confirm the user's current memory state; four situations, four entry points:

| Current state | Entry point |
|---|---|
| A complete set of memory files already exists (main entry + category files) | Plug straight in, starting from the format check gate in step 1 |
| Only one messy file / a pile of scattered notes | Use it as raw material and run the first-time organization (the full sub-flow of step 1) |
| Nothing at all | First build an empty structure from zero per "Folder architecture", then start taking in new memories from step 2 |
| Memory lives in another assistant / product (filed by someone else's categories) | First run "Handling foreign formats" below to convert it into a list, then start from step 1 |

### Handling foreign formats (only for the fourth situation, a prerequisite of step 1)

When existing memory is not in this format, do not adopt the other side's structure; do only two things:

1. **Convert to an intermediate list**: get everything into one CSV or MD list with only two fields — time and content. The other side's original categories serve only as clues for understanding and are not carried in.
2. **Sort by time**: sort the list by timestamp, newest to oldest, as the input for the first-time organization in step 1; entries with no time are marked "date unknown", never invented.

## Folder architecture (expanded format)

```
<memory root>/
├── MEMORY.md          # main entry, only two blocks: routing table (first) + scratch ledger (after)
├── scenes/            # category files, one file per category
│   ├── 用户.md
│   ├── 规矩.md
│   ├── 方法.md
│   ├── 信息.md
│   ├── 事项.md
│   ├── 决策.md
│   ├── 收藏.md
│   └── <领域类>.md    # defined by the user per their trade, e.g. 网络运维.md, 财务.md
└── logs/              # optional: daily raw logs, only for checking timestamps and facts
    └── 2026-01-15.md
```

- The main entry does only two things: point the way (routing table) and hold things temporarily (scratch ledger). Classified memories live only in category files and are not shown again in the main entry.
- Daily logs are the raw ledger, not current memory; cite facts from the category files, and use logs only to check "which day was this recorded, and how was it put then". Having no logs is completely fine; see the no-source handling in step 1.

## Default categories

On first building the library, enable the seven categories below by default (domain categories as needed); this is the initial tag vocabulary. The default categories are an out-of-the-box starting point, not iron law: the user may add, remove, rename and merge per their own trade (see "Custom categories" at the end of this section), and the resulting table becomes the new vocabulary. Each category is bounded in one sentence:

| Category | What it holds | When to read | Boundary |
|---|---|---|---|
| 用户 (User) | The user themselves and their circle: personal details, contact info, goals, physical state, habits; the identity, relationship and recent situation of people they know | When you need to understand the user themselves, or someone they know is involved | This category is itself private (see below); no separate people category |
| 规矩 (Rules) | Criteria, tastes and red lines set by the user (long-term) | Before doing anything, to confirm the standard | What the AI learned does not go here; that is 方法 |
| 方法 (Methods) | Small methods the AI measured and learned while executing tasks (situation → approach) | Before executing a task, to look for a reusable approach | What the user set does not go here; that is 规矩 |
| 信息 (Info) | Outside intelligence leads: offers, allowances, events, opportunities (item → what to do), with deadlines, will expire | When patrolling for pending opportunities | Long-term criteria do not go here; that is 规矩 |
| 事项 (Matters) | Things of one's own in progress: ongoing projects, tasks and commitments (status, next step, deadline) | When resuming something or reporting progress | Outside intelligence does not go here; that is 信息; when done, mark ·已完结, and clear it after the result settles into the matching category |
| 决策 (Decisions) | Things already decided: what was settled, why at the time, and how it turned out later | When a similar problem comes up, or in review | Current long-term criteria do not go here; that is 规矩; when a decision settles into a criterion, the criterion goes into 规矩 separately and the record stays here |
| 收藏 (Collection) | Outside material worth keeping for reference: articles, links, references | When looking for material saved earlier | Leads with a deadline that need action do not go here; that is 信息 |
| 领域类 (Domain, custom) | The current state and operations facts of a domain the user maintains long-term | When touching that domain's affairs | One-off intelligence does not go here; that is 信息 |
| 流水账 (Scratch ledger) | A holding area, not a category file; the second block of the main entry | Empty it at every organization | What fits no category goes here first; do not force it |

No separate "people" category: information about people the user knows is called up in the same situation as information about the user themselves (read together when you need to know "who the user is and who is around them"), and is equally sensitive — merge it into the User category and treat it by the same privacy standard.

**The User category is privacy**: entries in this category are automatically treated by the privacy standard — do not pass them out unless necessary, do not write them into outward-facing content; for passwords, keys and tokens, record only "exists + location", never the value.

### Custom categories

Beyond the default seven, or when a default category does not fit, change them by the flow below. Every change must sync four places; missing one is drift: **the routing table, the tag vocabulary, the category file, and the file header**.

- **Add**: after the library is built, only when the same kind of content has accumulated to 5 entries in the scratch ledger (suggested value) may it become a category; write out "what it holds / when to read / boundary" in the default category table format, register it in the routing table and vocabulary, then create the file and move the entries. Domain categories preset at build time for the user's trade are exempt from this threshold.
- **Rename**: change the filename, routing table, tag vocabulary and file header together; keep no alias for the old name, to avoid two names pointing at one category.
- **Merge**: move all entries into the kept category, re-sort newest to oldest; delete the merged-away category file, and delete its rows from the routing table and vocabulary in sync.
- **Delete**: delete only empty categories or ones fully superseded; when a category still holds current entries, migrate first, then delete.
- **Cap**: total categories should not exceed 12; beyond that, merge similar categories first, and no further additions are allowed.

## Writing format

### Main entry MEMORY.md

```markdown
# MEMORY

## 路由表
| 大类 | 文件 | 装什么 | 何时读 |
|---|---|---|---|
| 用户 | scenes/用户.md | 个人资料、联系方式、目标、身体状态、认识的人 | 了解用户本人或涉及某个人时 |
| 方法 | scenes/方法.md | 执行任务中学来的小方法（情境 → 做法） | 动手前查找现成做法时 |
| …… | …… | …… | …… |

## 流水账（未归类，新事在前）
（整理完应为空）
```

The "装什么" (what it holds) column of the routing table must list content types item by item, detailed enough that reading the table tells you where to look; writing only the category name is not allowed.

### Category files

```markdown
# 方法

何时读：执行一项任务之前，查找是否有可复用的现成做法。

- 2026.01.15 09:30 导出数据判断跑没跑完 → 看日志文件大小还在不在涨，状态页会滞后
- 2026.01.12 21:05 打印机卡纸 → 先开后盖，顺出纸方向抽，不要硬拽
```

The file header is fixed at three lines: category name, what it holds, when to read. Entries run newest first, oldest last.

### Entry format and examples

Uniform format: `timestamp information`. Timestamps use the user's local timezone, precise to the minute (`2026.01.15 09:30`). One entry covers one topic; write only facts, concise and precise, no filler.

- **Ordinary entry**: `2026.01.15 09:30 今年目标 → 读完 12 本书，已完成 3 本` (this year's goal → finish 12 books, 3 done)
- **Matter (status + next step + deadline)**: `2026.01.15 09:30 团购小程序 → 下单页已完成，下一步联调支付，期限 2026.02.01` (group-buy mini program → order page done, next step payment integration, deadline 2026.02.01)
- **Method (situation → approach)**: raw note "导数据的那个任务老是不知道跑完没，看状态页不准，后来发现看日志大小最靠谱" (never knew whether the data export job had finished, the status page was unreliable, later found watching the log size works best) → organized as `判断导出任务是否跑完 → 看日志文件大小是否还在涨，状态页不作数` (judging whether an export job finished → watch whether the log file size is still growing; the status page does not count)
- **Info (item → what to do)**: raw note "健身房送了张月卡，好像月底就过期了" (the gym gave a monthly pass, seems to expire at month end) → organized as `健身房赠送月卡，本月底过期 → 到期前去激活使用` (gym gift monthly pass, expires this month end → activate and use before expiry)
- **Split-entry example**: raw note "房东说宽带费涨了，让我下周去他店里续签" (the landlord said the broadband fee went up and told me to renew at his shop next week) spans two categories (a person's recent situation + a pending lead), so split into two entries: `房东通知宽带费上调` (landlord notified a broadband fee increase) and `宽带续签 → 下周去房东店里办理` (broadband renewal → go to the landlord's shop next week to handle it)

## Judgment mechanism

To assign a memory its home, ask in order and stop at the first hit. Every question comes with a criterion; do not go by feel:

**Question 1: Does it involve the user themselves, or someone they know?** Yes →.
Criterion: the subject is the user themselves (their details, goals, body, habits), or the content is about a known person's identity, relationship or recent situation — the two share the same call-up situation and the same sensitivity, so they belong to one category.

**Question 2: What is its nature?** Stop at the first hit:
-: a criterion the user explicitly set. Criterion: **long-term and repeatedly applicable** (e.g. "reports must start with an outline").
-: the history of a one-time decision. Criterion: **it records "what was settled then, and why", for checking the old ledger later**; when it settles into a long-term criterion, the criterion goes into 规矩 separately.
-: something the user themselves is doing or promised to do. Criterion: **it carries a status and a next step, and the subject is one's own affair** (a lead from outside → 信息).
-: a trick the AI measured and learned while working. Criterion: **it can be written as "situation → approach", and can be reused next time the same situation appears**.
-: an intelligence lead from outside. Criterion: **it carries a deadline or timeliness and expires** (e.g. gifts, quotas, events).
-: outside material itself, worth keeping for reference. Criterion: **kept for lookup, does not urge action**; with a deadline and action needed → 信息.

**Question 3: Does it involve a long-maintained domain?** Yes → the matching.
Criterion: the content is a fixed fact or routine maintenance rhythm of some device, system or service, part of that domain's current state.

**Question 4: None of the above** → holding area.

**Easily confused boundaries (one-sentence criteria)**:
- 规矩 vs 信息: long-term and repeatedly applicable → 规矩; one-off with a deadline → 信息.
- 方法 vs 规矩: learned by the AI → 方法; set by the user → 规矩.
- 事项 vs 信息: one's own affair → 事项; a lead from outside → 信息.
- 决策 vs 规矩: history of a one-time decision → 决策; current long-term criterion → 规矩.
- 收藏 vs 信息: material for reference → 收藏; deadline with action → 信息.
- Domain state vs 信息: a domain's fixed facts and routine rhythm → domain category; a one-off opportunity appearing inside a domain → 信息.
- 方法 vs domain category: a trick reusable across situations → 方法; a state fact belonging only to this domain → domain category.

## Tag system

- **Main tag**: every entry must have one, and only one. The vocabulary is closed: tags equal the category names registered in the routing table (the default seven + registered domain categories); choose only from the table, never coin a word on the spot. No match →.
- **Status suffix**: current is the default and unmarked; non-current must be marked after the tag, inside the same pair of brackets (when to judge staleness and which suffix to use, see [references/失效判断逻辑.md](references/失效判断逻辑.md)):
- ``: the matter is done, or expired and dealt with
- ``: the project or rule has ended
- ``: the claim has been overturned by new facts; the current claim must be noted after it
- **One entry, one tag**: a memory spanning two categories is really two entries; split it and tag each (see the split-entry example).
- Tags and files correspond one to one: whichever tag it carries, the entry goes into that category file, with no second judgment when moving.

## Organization flow (five steps)

### Step 1: Format check gate

First check whether existing memory fits the "timestamp + information" format.

- **Fits** → skip this step and go straight to step 2.
- **Does not fit (never organized)** → first-time organization: ① full inventory: lay out all scattered memory (for foreign formats, the converted list is the input) and count the total and kinds; ② give each entry its format: **verify timestamps where a source exists** (daily logs, original file times and chat records all count as sources); **where there is truly no source, mark "date unknown" as a placeholder — inventing dates or minutes is forbidden**; ③ one topic per entry, delete filler, keep only facts.

### Step 2: Tagging

Tag each entry's main tag by the "Judgment mechanism", and at the same time judge staleness and set the status suffix — the status suffix is the conclusion of the staleness judgment, and the judgment must be completed in this step, not re-judged when moving. Judge staleness per [references/失效判断逻辑.md](references/失效判断逻辑.md): apply the staleness signals entry by entry; a hard signal hit sets the suffix on the spot; with only soft signals or an ungrounded conflict, draw no conclusion and record it in the to-verify list. This step only judges, it does not move; a wrong call is fixed by changing the tag.

### Step 3: File and move

Group by tag and move into the matching category files, sorted newest to oldest, and execute the dispositions from step 2's staleness conclusions: correct outdated claims and write the current claim; mark stopped projects ·已停止, do not let them vanish silently; put invalid memories on the to-delete list, and delete only after the user confirms. This step does not re-judge staleness; it only executes step 2's conclusions.

### Step 4: Arrange the main entry

- Routing table first (the detailed four-column version), scratch ledger after; after organization the scratch ledger should be empty.
- Companion daily rule: **newly arising memories are first recorded into the scratch ledger as "timestamp (precise to the minute) + information", not classified on the spot; classification happens at organization time.** If the user's environment has an agent rules file (such as AGENTS.md), sync this rule into it; if already there, do not add it again; in environments without a rules file, rely on this skill applying the same principle each time it triggers.

### Step 5: Periodic organization

- When the environment supports scheduled tasks: suggest the user set this skill to trigger every x days (x set by the user, default suggestion 7 days).
- When scheduled tasks are not supported: degrade to reminding the user at the end of each organization of roughly when the next one is due.
- Scheduled organization only classifies, corrects and reports; **deletion actions are listed first and executed only after the user confirms**.

## Anti-drift rules

The main risk of a classification system is gradually falling into disorder with use; the rules below prevent drift:

- **Fit existing categories first**: what fits an existing category must never open a new one.
- **Accumulate before creating, and new categories must draw their boundary**: details in the "Custom categories" section; a category not registered in the routing table and vocabulary does not take effect.
- **Freeze after finalizing**: once the category table is finalized the first time, it freezes; day to day, classify by the table only; changing categories requires the user's explicit decision through one formal revision, never a temporary change during daily organization.
- **One entry lives in one place**: delete old categories and old entries superseded by new ones, avoiding two parallel copies drifting.

## Verification and reporting

After organizing, verification is mandatory; completion cannot be judged by feel:

1. Reconcile the entry total before and after (increases from split entries must be explainable); if they do not match, find the reason.
2. Spot-check key facts, confirming the new home exists and old-format residue is zero.
3. Sync references pointing at deleted files or old categories (rules files, routing table, other documents).
4. Report to the user: what was added / deleted / corrected, what outdated items and oversights the organization turned up, and the to-delete list awaiting their confirmation.
