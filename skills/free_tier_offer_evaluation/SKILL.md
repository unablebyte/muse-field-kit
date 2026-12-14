# Evaluate free tier offers

> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

## Verify the real offer

- Read the provider pricing page and terms before judging a post, screenshot or video claim. Treat community numbers as unverified until an official page or the logged in panel confirms them.

- Check the account panel when the user already has an account, because balance, node availability, region stock and upgrade tasks there override marketing copy and outside writeups.

- Label every number you report as verified in the panel, stated in official terms or claimed by an outside source. Do not present a preliminary outside claim as the user account fact while a panel check is still running.

- Do the points and credits math in plain time and money. Convert sign in points, trial credits and monthly allowances into how long the wanted machine or workload actually runs, including charged extras such as public IPv4 addresses and traffic.

## Check the gates and bans

- Name the hard gates before the specs, such as a payment card required to unlock the allowance, identity or student verification, a domain review queue, or an invite and points threshold before the useful tier opens.

- Read the acceptable use terms for the exact workload before recommending signup. Check bans on proxy or VPN use, mining, multiple accounts, scripted reward farming and sustained load, and say whether private authenticated use is allowed, banned or simply not mentioned.

- Check the limits that kill always on work, such as idle sleep, idle deletion, a maximum continuous runtime, no scheduled or background execution, no API, no SSH, no open ports and outbound traffic restricted to web ports.

- Count the non money costs, such as link back badges, promotion duties, community posting, daily sign ins and renewal re-verification. An offer that needs weekly upkeep is not free in the way a set and forget machine is.

- Flag eligibility the user does not genuinely meet and the risk to linked main accounts. Do not route around verification with bought or fake credentials, because losing the main account costs more than the free tier pays.

## Fit it to a real workload

- Compare the offer with the machines and services the user already has from memory, and name the exact workload it would take over or enable. A smaller or more restricted duplicate of an existing machine earns a pass.

- Match the workload shape to the limits. An always on bot needs no idle sleep, a daily job needs scheduling or an API, and a node needs the terms to allow it plus a reachable port.

- Recommend a trial only when a concrete workload fits and the account risk is contained. Keep production work on its current home until the trial proves itself, and do not register just to fill an empty account unless the user asks.

## Give the verdict

- Lead with the verdict in one line, such as take it, trial it, park it or abandon it, then give the verified facts, the gates and bans, and what remains unverified.

- State what would change the verdict, such as a card the user is willing to add, a region opening up, or a workload that appears later. Parked offers need a trigger, not a reminder the user declined.

- Record an abandon or park decision with its reason in memory, so the same offer is not re-evaluated from scratch when it resurfaces.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Trial the workload on a machine the user already has when the question is whether the workload fits, and save the new signup for when the fit is proven.

- Recheck the terms date and pricing page when an old verdict is revisited, because free tiers change gates and allowances without notice.
