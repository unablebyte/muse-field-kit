# Prove a change by running the real thing

> 中文：改完不算完，真跑一遍、拿到证据才算完。
> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

Use this after changing code, config, a service, a document or a published
artifact, before telling the user it works.

## Steps

- State the claim being proven in one sentence: the exact behavior the
  user will see, on the exact surface they will use.
- Run the smallest real end-to-end path that exercises that claim: the
  actual command, the actual page, the actual API call with the actual
  account. Reading the code again is not proof.
- Capture the evidence: exit code, output line, HTTP status, file list,
  screenshot, or the value read back from the destination.
- Check the negative case when one exists: the wrong account is refused,
  the old link is dead, the duplicate is not created.
- If the real path cannot run here, say exactly which step is unverified
  and what would verify it. Never upgrade "should work" to "works".
- Report claim, evidence, and anything left unverified in that order.

## Limits

- Match effort to stakes. A typo fix needs a read-back, not a test suite.
  Anything touching accounts, money, publishing or deletion needs the
  full path plus the negative case.
- A delegate's report is a claim, not evidence. Re-run the decisive check
  yourself when the result matters.
