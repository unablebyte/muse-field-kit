# Design periodic checks that need no approval

> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

## Pick the source of truth

- Check the place where the state actually lives, such as the service hub, dashboard or account page. Treat an email or message about the state as a notification copy, not the source.

- Drop a notification source from the check when the source of truth answers the same question. Every extra source is another sign-in, another approval and another way for a run to stall.

- Keep a notification source only when it carries something the source of truth does not show, and say what that is when you set the check up.

## Test the access path before scheduling

- Run the exact read once before you create the schedule, through the same route the scheduled run will use. A route that asks the user to approve access may ask again on later runs unless that approval is durable and scoped to this check.

- Prefer a connected account, an API read or a saved sign-in that completes without a fresh approval. Move the check to that route when one exists.

- Tell the user before scheduling when no approval free route exists, and let them choose plainly. Check less often, check a different source, or accept approving each run.

## Write the job so quiet runs stay quiet

- Write the job body with the exact source, account and state to read, what counts as a change, and what to do on a change. Leave out sources the user told you to drop.

- Keep no change runs silent and surface only a real change, a result the user asked to hear every time, or a broken check.

- Give the job a stop condition when the wait can end, such as an assignment arriving or a date passing. Remove or disable it once that condition is met.

- Read the saved job back with `cron.view` after `cron.add` or `cron.update`, and confirm the body names only the intended sources before you tell the user it is set.

## Recover when a run stalls

- Read the failed run record before you change anything, and separate an access approval stall from a real state change or a broken source.

- Fix a repeated approval stall by removing that source or moving to an approval free route, with the user choice recorded in the job body. Do not keep retrying the same gated route and asking again.

- Report a check that could not complete as incomplete, naming which part was read and which was not. A partial read does not prove nothing changed.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Lengthen the interval when the state changes slowly, such as a waitlist measured in days. Fewer runs mean fewer chances to stall and less noise.

- Use a forwarding rule or a connected mailbox when mail truly is the only signal, so the check reads through a route that does not need fresh approval.
