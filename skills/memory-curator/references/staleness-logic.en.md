# Staleness Judgment Logic

Whether a memory still counts, and how to dispose of it once stale, is uniformly executed per this file. The main skill defines only the status suffixes and actions; the judgment logic follows this document.

## General principles

1. **Judge only with evidence**: a staleness judgment must have evidence — a deadline reached, a new fact appearing, the user stating it explicitly, a measured result overturning it. Going by feel, or by "it seems not to have been mentioned for a long time", is not evidence.
2. **No evidence, no deletion**: entries with insufficient evidence go on the to-verify list, and the report asks the user to confirm; do not mark stale or delete on your own initiative.
3. **Stale ≠ delete**: most stale entries are disposed of by marking a status suffix and noting the current claim; deletion applies only to invalid memories (recorded wrong, duplicated, never true), and always goes through user confirmation.
4. **Only one current version**: after an old claim is marked outdated, sync the references too; do not let old and new both exist with current status.

## Staleness signals and judgments by category

| Category | Staleness signal | Hard / soft | Disposition |
|---|---|---|---|
| 信息 (Info) | The deadline written in the entry has passed; today is later than the deadline date | Hard | Done → mark `·已完结`; expired and not done → mark `·已完结` and note "expired, not done", or put on the to-delete list |
| 信息 (Info) | A relative deadline ("end of this month", "next week") | Hard (convert first) | Anchor on the entry timestamp to convert to a concrete date, then compare with today |
| 规矩 (Rules) | The user explicitly cancels or changes their mind | Hard | Mark `·已停止`, note where the new rule lives |
| 规矩 (Rules) | The project / affair it attaches to has ended | Hard | Mark `·已停止`, handle in the same batch as the project entry |
| 规矩 (Rules) | Merely not mentioned for a long time, no other evidence | Soft | Do not judge; put on the to-verify list |
| 方法 (Methods) | Measured proof it does not work, or a better replacement exists and is verified | Hard | Mark `·已过时`, note the current approach |
| 方法 (Methods) | The tool, service or environment it depends on no longer exists | Hard | Mark `·已过时`, note the reason |
| 方法 (Methods) | It merely "feels old" | Soft | Do not judge |
| 用户 (User) | A value fact changes (contact info, address, etc. get a new value) | Hard | Correct directly to the new value; do not keep the old value in parallel |
| 用户 (User) | A journey fact progresses (goal achieved, progress changes) | Hard | Keep the entry, update its status and note the achievement / change date |
| 用户 (User) | The user corrects it verbally | Hard | Correct immediately, and trace and fix references of the same kind |
| 领域类 (Domain) | A state fact changes (service shut down, address changed, routine rhythm changed), with a source | Hard | Correct to the current claim; mark the old claim `·已过时` and note the supersession |
| 领域类 (Domain) | A change rumor with no source | Soft | Do not judge; put on the to-verify list |
| 事项 (Matters) | The matter is done or cancelled (there is a result, or the user confirms) | Hard | Mark `·已完结`; after the result fact settles into the matching category, the entry may go on the to-delete list |
| 事项 (Matters) | Long without progress, mentioned by no one | Soft | Do not judge; put on the to-verify list |
| 决策 (Decisions) | Overturned by a later new decision | Hard | Mark `·已过时`, note which decision superseded it; keep the original record for reference, do not delete |
| 收藏 (Collection) | The link is dead or the content taken down (actually opened and verified) | Hard | Mark `·已过时`, or put on the to-delete list |
| 收藏 (Collection) | Merely not consulted for a long time, no other evidence | Soft | Do not judge |

## Conflict judgment (new and old contradict on the same topic)

- When two entries contradict, take the one with the **newer timestamp** as provisionally current, mark the old one `·已过时` and note "superseded by the (new entry timestamp) entry".
- Exception: the new entry's date is unknown, or the two contradict on the same day → do not judge automatically; put on the to-verify list for the user to decide.
- The user's own latest statement always takes priority over any old entry; it counts as hard evidence.

## Disposition tiers

| Tier | Condition | Action |
|---|---|---|
| Tier A: dispose directly | A hard signal hits | Mark the suffix / correct; list the basis for each in the report |
| Tier B: to-verify list | Only soft signals, or an ungrounded conflict | Do not touch the original text; the list spells out "entry + doubt + what evidence is still missing", awaiting user confirmation |
| Tier C: to-delete list | Invalid memory: recorded wrong, synonymous duplicate of a current entry, never true | List only; deletion always waits for the user's nod before executing |

## Judgment flow

At each organization: scan category by category → apply the signals from the table above → sort into tiers A / B / C → execute tier A on the spot → tiers B and C go into the report list → handle after user confirmation → finally scan once more, confirming no old and new pair is both marked current.
