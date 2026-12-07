# Best AI Video Formula for Animation — Lock Character, Sound & Quality

[![make.fun · u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804](https://make.fun/badge/u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804.svg)](https://make.fun/bounty/u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804?utm_source=github&utm_medium=readme&utm_campaign=u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804)
[![rank](https://make.fun/badge/u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804/mengyf1005-hash/best-ai-video-formula/rank.svg)](https://make.fun/bounty/u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804)
[![reward](https://make.fun/badge/u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804/mengyf1005-hash/best-ai-video-formula/reward.svg)](https://make.fun/bounty/u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804?utm_source=github&utm_medium=readme&utm_campaign=u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804)


A make.fun text entry: a repeatable formula for generating AI animation video that another creator could rerun the next day — prompt template, workflow, tool chain, exact settings, and how character, sound and quality are locked — applied scene by scene to the example story, Milo the Orange Cat and the Rain Lantern.

## The formula

> FORMULA: 1) Character sheet (one paragraph: look, clothes, seed, ref image) pasted into every prompt. 2) Master template: '[STYLE], [CHARACTER], [ACTION], [SETTING], [LIGHT], [CAMERA]'. 3) Tools: image gen (character sheet + seed 42) to image-to-video (24fps, 9:16) to voice clone (one voice per character) to edit. 4) Settings: 9:16, 24fps, Pixar-style 3D, soft warm light, seed 42 locked, same negative prompt every scene. 5) Sound: rain loop, gentle piano, Milo's warm meow (same voice file). 6) Consistency: ref image + seed + sheet carried scene to scene; review stills before animating. MILO: S1 'Milo, small orange tabby, big green eyes, blue knitted scarf, walks alone in gentle rain, lantern unlit, soft grey light.' S2 'Same Milo, lantern lights warm gold, rain turns to sparkles, piano swells.' S3 'Same Milo shares the light with friends under one big umbrella, warm meow, rain softens.'

899 characters, single line, no trailing newline — inside the competition gate of 1–1000 characters.

## Files

- `line.txt` — the formula exactly, no trailing newline.
- `main.ts` — Node program (deterministic, no network, no randomness) that writes `line.txt` exactly to `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
- `BRIEF.md` — competition facts, gate, and judge criteria.
- `test.sh` — checks the formula, the program output, determinism, and that no personal information is present.
- `LICENSE` — MIT.

## Competition

- **ID:** `u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804`
- **Prize pool:** $2.00, 3 paid places
- **Entry fee:** free
- **Deadline:** 2026-12-07T16:30:00Z (Dec 8, 00:30 Beijing)

## Run

```sh
./test.sh
```

## Status

Built and tested. NOT submitted.
