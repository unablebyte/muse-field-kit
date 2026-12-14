# Turn a repeated mistake into a guardrail

> 中文：同一个错犯第二次，就别只靠记性，变成一条能自动执行的检查。
> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

Use this when the same kind of mistake happens twice, or when the user
corrects something that memory alone failed to prevent.

## Steps

- Name the mistake in one sentence, with the concrete instance: what was
  claimed or done, what was actually true, and how it was found out.
- Find the earliest point where a mechanical check would have caught it:
  a command to run, a file to read, a value to compare, a question to ask
  before acting. Prefer a check that runs in seconds and needs no judgment.
- Write the check down where it will actually fire: the relevant skill,
  the connector doc, a script, or a standing rule. A note in a daily log
  does not fire.
- Make the check fail loudly. It should print the mismatch, not just
  remind. Example shape: verify the account login name from the API
  before any write, and stop if it is not exactly the expected one.
- Run the check once against the original failing case and confirm it
  catches it. Then run it against a normal case and confirm it passes.
- Tell the user the new rule in one line. Do not re-litigate the mistake.

## Limits

- One-off slips with no pattern do not need a guardrail; a memory note is
  enough. Guardrails cost attention every run, so spend them on repeats.
- If the check needs the user's approval every time, redesign it to read
  a source of truth instead of asking.
