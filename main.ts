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
//
// line.txt is the single source of truth: this program reads it at
// runtime instead of embedding a copy, so the two can never drift.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

const GATE = 1000;
const LINE = readFileSync(
  join(dirname(fileURLToPath(import.meta.url)), "line.txt"),
  "utf8",
);
if (LINE.length < 1 || LINE.length > GATE) {
  throw new Error(`line.txt must be 1-${GATE} characters, got ${LINE.length}`);
}
if (LINE.includes("\n") || LINE.includes("\r")) {
  throw new Error("line.txt must be a single line with no newline characters");
}

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
