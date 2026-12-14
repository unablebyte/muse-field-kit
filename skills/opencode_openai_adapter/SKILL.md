# Connect an OpenAI client to opencode

> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

## Check for a direct endpoint

- Probe opencode for an OpenAI compatible chat completions endpoint before you build anything.

- Treat an HTML page or a 404 from a chat completions path as proof that the direct path does not exist, not as an authentication failure.

- Stop and build an adapter when no direct endpoint answers with JSON chat completions.

## Build the adapter

- Create a session with `POST /session` and send each message with `POST /session/{id}/message`.

- Select the intended model in opencode before you create the session, because a session created without a model fails.

- Add a project directory in opencode when session creation reports a dead project, then create the session again.

- Log in to opencode with the username `opencode` when the login asks for a username.

- Run the adapter as its own small server on a separate port from the opencode web port.

- Keep the opencode port private and publish only the adapter port when the host supports published ports.

## Configure the client

- Point the OpenAI compatible client at the adapter base URL with the trailing `/v1` path the client expects.

- Set the client API key to the opencode password through the host credential widget or the connected account flow, never by asking the user to paste it in chat.

- Set the client model name to the model the adapter forwards to opencode.

## Verify the connection

- Send one non streaming chat completion through the adapter and confirm a JSON completion comes back.

- Send one streaming chat completion next, because a streaming failure can hide behind a working non streaming path.

- Fix the adapter streaming code and retest both paths when streaming returns a gateway error.

- Report the base URL, model name and where the key lives, and confirm the user tested the client end to end.

## Judge the host for the job

- Distinguish a tonight test from long term hosting in your answer, and state the host idle pause, run time limit and capacity you verified.

- Check the host terms for bans on proxies, tunnels or relay services before you promise always on use.

- Move the adapter to a host that allows the traffic and stays up when a trial host pauses or lacks capacity.

## Available connectors

- [Instabox](~/workspace/custom-connectors/custom.instabox/CONNECTOR.md) for creating the trial machine, running the adapter and publishing its port.

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Use a provider that already speaks the OpenAI compatible protocol when the user only needs a model and not opencode itself.

- Run the adapter on the long term host from the start when the user already has one, instead of testing on a trial host and moving it later.
