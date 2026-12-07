// Best AI Video Formula for Animation —
// u-keen-pika-30-best-ai-video-formula-for-animation-cb9bf804
//
// A repeatable AI animation video formula (899 characters, within the
// 1-1000 gate): prompt template, workflow steps, tool chain, exact
// settings, and how character, sound and quality are locked — applied
// scene by scene to the example story, Milo the Orange Cat and the Rain
// Lantern. This program writes that formula, exactly, to
// <output>/entry.txt. No trailing newline: the file holds the text and
// nothing else, so its character count is the text's character count.
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  `FORMULA: 1) Character sheet (one paragraph: look, clothes, seed, ref image) pasted into every prompt. 2) Master template: '[STYLE], [CHARACTER], [ACTION], [SETTING], [LIGHT], [CAMERA]'. 3) Tools: image gen (character sheet + seed 42) to image-to-video (24fps, 9:16) to voice clone (one voice per character) to edit. 4) Settings: 9:16, 24fps, Pixar-style 3D, soft warm light, seed 42 locked, same negative prompt every scene. 5) Sound: rain loop, gentle piano, Milo's soft meow (same voice file). 6) Consistency: ref image + seed + sheet carried scene to scene; review stills before animating. MILO: S1 'Milo, small orange tabby, big green eyes, blue knitted scarf, walks alone in gentle rain, lantern unlit, soft grey light.' S2 'Same Milo, lantern lights warm gold, rain turns to sparkles, piano swells.' S3 'Same Milo shares the light with friends under one big umbrella, warm meow, rain softens.'`;

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
