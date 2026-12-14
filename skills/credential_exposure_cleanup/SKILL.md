# Check credential exposure and set up a password manager

> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

## Vet the lookup before sending anything

- Check where a breach tool actually sends the identifier before recommending or using it. A tool described as local that calls a third party API with the email or username is not a local check, and a scanner that needs paid API keys is rarely worth installing for a one off self check.

- Keep government ID numbers, phone numbers and passwords out of unknown lookup sites and chat bots. A site that promises to reveal exposure by ID or phone is itself a good way to collect exactly that data, and each query to a data selling bot teaches it who is asking about whom.

- Start with a reputable breach index and add a second independent source when the user wants confirmation. Check whether the second source reuses the first dataset, because a recheck against the same data proves nothing new.

- Query only the identifiers the user authorized, and do not register, subscribe to notifications or enter a password unless the user asks. Report paste results only when the source actually shows them, never infer them from a breach count.

- State the coverage boundary with the result. Zero hits means the identifier was not found in the breaches that source has loaded, not that it has never leaked anywhere.

## Read a hit for what to do next

- Report the breach name, date and data classes for each hit, and dig into the one identifier the user cares about rather than spreading effort across clean ones.

- Say whether the breached service stored passwords in plaintext or weakly when that is known, because an old plaintext password still circulating matters only where it is still reused.

- Turn the result into one action. Rotate that password anywhere it is still in use, starting with the mailbox itself and accounts that can reset other accounts, and leave accounts with unrelated later passwords alone.

- Treat exposure that cannot be withdrawn as a reason to harden, not to keep querying. Unique passwords, two factor authentication on recovery accounts and suspicion of callers who know accurate personal details are the controls that still work.

## Present the full password manager choice

- Present official cloud, self hosted and local file options together in the first recommendation, with the tradeoff in one pass. Official cloud trades data location for stability and sync, self hosting keeps data on the user machine at the cost of uptime and backup duty, and a local file trades sync and autofill convenience for offline control.

- Verify current plan limits, device counts and generator and autofill support on the provider site before quoting them, because free tiers change.

- Judge a self hosted vault by stability and backup rather than size, since the database and idle footprint are small. A reclaimable free machine must not hold the only copy, the client needs a valid HTTPS endpoint, and an off site encrypted backup has to exist before passwords move in.

- Steer away from building a custom password app for this need. Encryption, sync, backup and autofill each have to be right, and a flaw in any one exposes every account at once.

- Have the user set the master password themselves and keep it out of chat, memory and files. Register with the most stable mailbox available rather than an exposed one, turn on two factor authentication, and keep the recovery code offline.

## Migrate accounts without touching passwords

- Build the account checklist from memory with site, account name, registration email and notes such as card binding or expiry. Include no passwords, and mark any registration email that is not certain as unconfirmed instead of presenting a guess as fact.

- Order the checklist by recovery power, with mailboxes and messaging accounts first, then main identity and infrastructure accounts, then machines and free services. Put the exposed or most reused credential in the first batch.

- Generate a unique password per site inside the manager, working through the checklist in its priority order. The user enters and saves every password in the app themselves, so no password passes through chat.

- Explain daily use before finishing signup, covering the phone app and browser extension autofill, the built in generator at registration time, and the web vault as a fallback for settings, import and export rather than the everyday path.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Websites

- [Have I Been Pwned](https://haveibeenpwned.com/) for checking an email against loaded breaches through `browser.browse`, reading the breach count and names on each result page.

- [XposedOrNot](https://xposedornot.com/) for an independent second check and a closer look at one exposed address, reported beside the first source rather than merged with it.

- [Bitwarden](https://bitwarden.com/) for current plan limits and client downloads when an official cloud or self hosted vault is chosen.

## Alternatives for better results

- Add passkeys where a service offers them once unique passwords are in place, starting with the mailbox and other recovery accounts.

- Recheck exposure only when a new address is added or a major breach is reported, because repeated querying of the same identifiers adds exposure without new information.
