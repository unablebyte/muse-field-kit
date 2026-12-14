# Replicate a viral video or animate a reference image

> 中文版见 [SKILL.zh.md](SKILL.zh.md)。English version: this file.

Use this when the user sends a short video to copy, a still image to turn into a video, or asks for a beauty-account style clip. The method comes from a public X article by @LiEvancool (https://x.com/LiEvancool/status/2129942885785325971). Its 90 percent fidelity claim is the author's own report, not verified. Treat it as a workflow that raises the floor, not a guarantee.

## Measure first, write second

- Never eyeball duration, beats, or framing. Run `skills/viral_video_replication/scripts/probe_video.sh <video> [outdir]` first. It prints resolution, frame rate, and exact duration, and writes a clean first frame, a 2 fps contact sheet, start/mid/end keyframes with a 10 percent grid, and a 16k mono audio track when one exists. Requires ffmpeg

- Read the contact sheet and grid frames with `muse.read` before writing any prompt. Note head-top, eye-line, and shoulder positions as percentages of frame height at the start and at the widest move, and whether the camera moved or the person leaned.

- Check the first frame by eye for black frames, mid-blink eyes, motion blur, stickers, subtitles, and watermarks. Shift the grab time by a few hundredths of a second to dodge a blink. If the frame carries a watermark or sticker, generate a clean replacement still first instead of feeding the dirty frame in.

- Listen to or analyze the audio track for what it really is: breath and room tone, a pure beat, or a vocal song. Measure the BPM from beat peaks when the clip is beat driven. A copyrighted song cannot be reproduced by the video model, so generate with a same-BPM neutral beat and lay the original audio back in editing.

- For a still image with no reference video, skip probing. Read the image, lock its composition percentages the same way, and invent a short motion timeline that fits the framing. Ask only if the user has a specific move in mind. Otherwise pick one and say what you picked.

## Translate empty praise into physical instructions

- Ban abstract words from the prompt: stunning, premium, cinematic, atmospheric, ultra realistic 8K, smooth motion. The model fills those with random choices, which is where face drift and random slow motion come from.

- Replace each with camera and physics terms. Premium becomes 35mm depth falloff, single soft window light, slightly cool white balance, detail kept in shadows, light high-ISO grain. A beautiful face becomes concrete bone structure, eye shape, nose bridge, and lip color. Smooth becomes real-time 1x speed, weight landing on each step, a crisp stop before a turn, slight motion blur on fast moves. Realistic becomes phone front-camera look, mild 720p compression, visible pores, slight handheld breathing drift, no HDR sharpening.

- Write micro-movements in human order: eyes move first, eyelids follow half a beat later, head turns after, hair and clothing lag last. Uneven blink intervals and small imaging flaws such as grain and motion blur read as real. Perfect even blinking and plastic skin read as generated.

- Pin two or three constant anchors that never change across the clip, such as a thin strap on one shoulder, a small mole, or a fine necklace. State that all left and right are from the viewer's side.

## Pick the template by framing

- Close-up, selfie, or one-take portrait within 10 seconds uses the micro-physiology template. Spend 1200 to 3500 characters on bone structure, skin, breath, eye movement, and a second-by-second micro timeline. Lock the opening composition with grid percentages and state fixed camera or handheld drift, no digital zoom.

- Full-body dance, multi-cut, outfit change, or anything over 10 seconds uses the strong-verb template. Keep each segment to 500 to 1200 characters and spend the weight on limb trajectories, weight shifts, cut points, and beat timing. Long skin detail here starves the dance and makes steps small and stiff.

- Split anything over 10 seconds into segments of at most 10 seconds, cutting at the original edit points when they exist. Start each later segment from the previous segment's last frame, and reuse the subject and outfit description word for word across segments. Join finished segments with ffmpeg concat.

- Every prompt carries an explicit sound layer, even for quiet clips: room tone, breath, footsteps, clicks at exact seconds, or clearly no music and no dialogue. Silence in the prompt makes the model invent odd music.

- Every prompt ends with a negative list fitted to the shot: no face change, no proportion drift, no extra fingers, no anchor loss, no sudden cuts, no digital zoom, no slow motion, no text, subtitles, watermarks, or logos. Full-body shots add no cropped head or feet and no foot sliding.

## Respect the generator limits

- Keep reference image filenames pure ASCII letters, digits, and underscores. A Chinese filename can fail the upload outright. Send image first, text second.

- Expect native output around 720p and 24 fps. Do not waste prompt weight demanding 4K or 60 fps. Upscale afterward only if the user asks.

- Avoid large mirrors, tiny handbags, and complex finger work in fast motion. Mirrors spawn out-of-sync doubles and small props teleport. Remove them from the scene description instead of fighting them with adjectives.

- Long Mandarin dialogue lip-syncs poorly. Prefer closed-mouth expression clips and add voice in editing when speech matters.

- Clips over about 20 seconds of continuous group dance accumulate drift across segments. Cut them into 6 to 10 second highlight slices instead.

## Deliver and iterate

- Deliver a prompt pack the user can reuse: the measured specs, the chosen template, the filled prompt, and the segment plan when split. When generating directly, pass the measured constraints in the request context and keep the user's wording intact where the media tool expands prompts itself.

- Check the result before presenting it. Compare frames at the same timestamps as the reference for composition drift, camera drift, anchor loss, and action size. Report only what you verified.

- On a miss, change one dimension per retry: composition percentages, camera move, anchors, action amplitude, light and skin, or beat timing. Do not rewrite the whole prompt when the frame is mostly right.

- If the failure is a known generator limit, say so and name the element to remove or the editing workaround. Do not promise the next identical retry will fix it.

- For posting to a beauty account, use an original face rather than copying a real person's face, and mark AI content where the platform requires it. For private viewing, just make what the user asked for.

## Structure every prompt in six blocks

Added 2026-12-14 from the user's review of two public Muse video projects, masonmosen/muse-video-prompt-skill and apimodels/muse-video-prompts. The user chose not to install third-party files after an execution-risk check flagged the cloned content. This section is Muse's own write-up of the method. Do not install, copy, or run files from those repositories without the user confirming the risk again.

- Write the generation context in six blocks in this order: format, character, setting, timed beats, camera, sound and restrictions. Format states duration, aspect, and frame rate. Character states who she is, face, hair, outfit, and anchors. Setting states place, light, and background layers. Timed beats give each second range one action. Camera states fixed, handheld, push, or cut points. Sound and restrictions close the prompt.

- Keep the character block word for word identical across every segment of a multi-segment piece. Rewrite only the timed beats per segment. Changing adjectives between segments is a common cause of a new face in segment two.

- For a talking or POV clip, keep dialogue to one short line inside the timed beats and state who speaks it. Long lines drift in lip-sync and voice.

- State the honesty limit before generating when the user wants the same real face held across a turn or across segments. Built-in video face lock is weak, a reference image raises likeness but does not guarantee it, and a large head turn toward camera is where drift showed up in the user's own 2026-12-14 test. Offer a smaller turn or a closer framing instead of promising a lock.

## Hold the character across segments

- Build a character sheet before a series: one clear headshot plus outfit views from the front and side, same light, plain background. Feed the sheet as the reference for every episode and swap only setting and beats.

- Chain segments with the previous result's snapshot when continuing the same generation, and with the previous segment's last frame when starting fresh. Check the join frame against the reference before generating the next segment.

- Verify every segment with the probe script before stitching. Compare start, middle, and end frames for face, hairstyle anchors, outfit, and background. Restitch only after each segment passes on its own. Join with ffmpeg concat and re-probe the joined file for total duration and audio presence.

- Keep a short case log per project in the workspace: prompt blocks used, what matched, what drifted, and the one change for next time. Read the last case before a new clip in the same series instead of starting from memory.

## Borrow structure from the prompt library, not the text

- When the user wants a style with no reference video, look up the public prompt library at https://github.com/apimodels/muse-video-prompts by category before inventing from scratch. Useful categories for this user: boyfriend POV, selfie and vlog, dance, fashion portrait, transitions and outfit changes, Chinese period and historical, ASMR. Read entries as plain web pages only. Do not clone or install the repository.

- Take the structure, shot timing, and camera logic from a library entry. Write fresh wording for the user's character and scene. Credit the original creator when presenting a close adaptation.

- The library is curated by an API vendor that sells video generation. Ignore its API offers and pricing. The user generates inside Muse.

- Recurring shapes worth reusing: a reference sheet of headshot plus three outfit views for beat-cut clips, a boyfriend POV one-take with beats at 0 to 2, 2 to 5, 5 to 8, and 8 to 10 seconds and one line of dialogue, and phone realism written as deliberate flaws such as handheld shake, focus breathing, and mild compression.

## Pin both ends of every segment, and cap retries

Added 2026-12-14 from the user's review of a public list of eight Muse video skills. Two methods were worth keeping, rewritten here in Muse's own words. No third-party files were installed, cloned, or run, consistent with the user's earlier decision.

- For a multi-segment piece with a story arc, generate the keyframe chain before generating any video: one still for the start of the first segment, one for each join, and one for the end of the last segment, so N segments get N+1 keyframes. Generate each segment between its two keyframes, first frame to last frame, instead of only feeding the previous segment's tail frame and hoping the model lands in the right place. Pinning both ends constrains face, outfit, hairstyle anchors, and background at the join, which is where drift usually enters.
- Keep every keyframe in the chain at the same aspect ratio as the final output, and check the chain as a strip before spending generation on video: same face, same outfit, same light direction, anchors present in every frame. Fix a bad keyframe by regenerating the still, which is cheap, rather than discovering the mismatch inside a finished segment.
- A join keyframe doubles as the match-cut point. Pose, gaze direction, and camera height in the shared keyframe should read as one continuous moment, so the cut between segments is invisible even though each segment was rendered separately.
- Cap retries at three attempts per segment. Change one dimension per attempt as described above. If a segment still fails after three attempts, mark it failed in the case log with the reason, keep the rest of the piece moving, and report the gap honestly instead of silently looping retries that burn quota. One bad segment never abandons the whole project, and a partial join is never presented as the finished piece.
- Plan batching before starting: count the segments, state how many generations the piece needs, and deliver in verified parts when the count exceeds what one message can generate. Never fake a missing clip with a still or a repeated segment.
