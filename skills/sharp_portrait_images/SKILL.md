# Generate sharp portrait images

> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

## Set the framing before generating

- State the sharpness tradeoff before the first generation when the user wants both a full body shot and a sharp face or fine clothing detail. A full body frame gives the face and small details few pixels, so enlarging them will look soft.

- Pick the framing that matches the priority the user named. Choose a closer crop such as waist up or thigh up when face sharpness or fabric detail matters most, and keep full body only when proportions matter most.

- Take the direction from the user and fill in the rest yourself. Do not make the user specify face, proportions, pose, light and quality one by one.

## Pass the request to the image tool

- Send the user request to `media.generate_image` as written, because that tool expands the prompt itself. Do not rewrite it into a longer prompt of your own.

- Append a `Context:` block only for details the tool cannot see, such as a remembered face, preferred proportions, or a style the user picked earlier. Keep it to the details this image needs.

- Pass the reference image the request draws on, and continue a liked result with `resume_from_snapshot_id` instead of starting fresh. A fresh start loses the face and framing that already worked.

- Set PNG as the output format only when the user wants a less compressed file or will enlarge the image. A larger file does not add pixels to a small face.

## Check the output before presenting it

- Open the generated image at the result path with `muse.read` and check the exact things the user asked for, such as face sharpness, proportions, clothing color and fabric detail.

- Present only what you verified in the image. Do not claim detail or sharpness is maxed, present or improved when you have not seen it in the output.

- Say plainly when a requested detail did not come out, and name the one change you will make next. Do not ask the user to enlarge and check for a detail you could check yourself.

## Iterate without repeating the same failure

- Change one variable per retry, such as crop distance, pose, light direction or fabric. Repeating a near identical generation rarely fixes blur or a missing detail.

- Treat repeated blur as a framing problem first and move the camera closer. Treat a repeatedly missing small detail as a limit of the current framing or tool, and say so after two failed tries instead of promising the next one will have it.

- Stop when the user says to leave it as is, even when the detail never arrived. Note the unmet detail for the next request rather than generating more unasked versions.

- Report a tool failure with only the cause the tool reported, in plain words. Do not blame a visual detail unless the tool said so.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Generate two framings of the same look when the user is torn between full body proportions and a sharp face, so the tradeoff is visible instead of argued.

- Keep the best liked image as the reference for the next round, and change only clothing or scene from there.
