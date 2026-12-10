#!/usr/bin/env node
// Validate the trainer's question banks without a browser.
// Usage: node scripts/check-banks.mjs
//
// Loads every trainer/banks/*.js file into a sandbox with a stub BIS registry, then checks the same rules
// as __selfTest() in trainer/index.html: unique ids, known topics, guide refs, option counts, one "best"
// per decide item, budget plans that fit the budget, marks = number of points, and that every model answer
// actually triggers its own keyword points (so the "spotted" hints work). Exits 1 on any problem.
import { readFileSync, readdirSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";
import vm from "node:vm";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const bankDir = join(root, "trainer", "banks");
const banks = {};
const BIS = { banks, addBank(id, data) { banks[id] = Object.assign({ id, topics: [], scenarios: {}, mcq: [], spot: [], decide: [], budget: [], explain: [], case: [], mock: [] }, data); } };
for (const f of readdirSync(bankDir).filter((f) => f.endsWith(".js")).sort()) {
  vm.runInNewContext(readFileSync(join(bankDir, f), "utf8"), { BIS }, { filename: f });
}

const ITEM_KEYS = ["mcq", "spot", "decide", "budget", "explain", "case"];
const problems = [];
const warn = [];
const bad = (tab, id, msg) => problems.push(`${tab} ${id}: ${msg}`);
const topicsOf = (q) => (Array.isArray(q.topic) ? q.topic : [q.topic]);
const plain = (html) => String(html || "").replace(/<[^>]+>/g, " ").replace(/&amp;/g, "&").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&quot;/g, '"');
const detect = (text, points) => points.map((p) => p.kw.filter((k) => new RegExp(k, "i").test(text)).length >= (p.min || 1));
const seen = new Set();

for (const [tab, b] of Object.entries(banks)) {
  const keys = new Set(b.topics.map((t) => t[0]));
  for (const k of ITEM_KEYS) for (const q of b[k]) {
    if (!q.id) { bad(tab, "?", `${k} item without id`); continue; }
    if (seen.has(q.id)) bad(tab, q.id, "duplicate id"); seen.add(q.id);
    if (q.topic == null || !topicsOf(q).every((t) => keys.has(t))) bad(tab, q.id, `unknown topic ${JSON.stringify(q.topic)}`);
    if (!q.ref) bad(tab, q.id, "missing guide ref");
    if (q.scn && !b.scenarios[q.scn]) bad(tab, q.id, `unknown scenario ${q.scn}`);
  }
  for (const q of b.mcq) if (!q.q || !q.why || q.opts.length !== 4 || !(q.a >= 0 && q.a < 4)) bad(tab, q.id, "mcq needs q, why, 4 options and a valid answer index");
  for (const q of b.spot) {
    if (!q.scenario || q.items.length < 4 || !q.items.some((x) => x.bad) || !q.items.some((x) => !x.bad)) bad(tab, q.id, "spot needs a scenario and ≥4 items with both kinds");
    if (q.items.some((x) => !x.why)) bad(tab, q.id, "spot item without why");
  }
  for (const q of b.decide) {
    if (q.opts.filter((o) => o.v === "best").length !== 1) bad(tab, q.id, "decide needs exactly one best");
    if (q.opts.length < 3 || q.opts.length > 4) bad(tab, q.id, "decide needs 3–4 options");
    if (q.opts.some((o) => !["best", "ok", "weak"].includes(o.v) || !o.com || !o.inc)) bad(tab, q.id, "decide option needs v, com and inc");
    if (!q.why) bad(tab, q.id, "decide needs why");
  }
  for (const q of b.budget) {
    const cost = (f) => q.opts.filter(f).reduce((a, o) => a + o.cost, 0);
    if (cost((o) => o.must) > q.budget) bad(tab, q.id, "musts exceed budget");
    if (cost((o) => o.pick) > q.budget) bad(tab, q.id, "model plan exceeds budget");
    if (q.opts.some((o) => o.must && !o.pick)) bad(tab, q.id, "a must is missing from the model plan");
    if (q.opts.some((o) => !o.why) || !q.model) bad(tab, q.id, "budget option without why, or no model");
  }
  const checkPoints = (id, points, marks, model) => {
    if (points.length !== marks) bad(tab, id, `marks (${marks}) ≠ points (${points.length})`);
    for (const p of points) for (const k of p.kw) { try { new RegExp(k, "i"); } catch (e) { bad(tab, id, `bad regex ${k}`); } }
    detect(plain(model), points).forEach((ok, i) => { if (!ok) bad(tab, id, `model answer doesn't trigger point ${i + 1}: "${plain(points[i].t)}"`); });
  };
  for (const q of b.explain) checkPoints(q.id, q.points, q.marks, q.model);
  for (const q of b.case) q.parts.forEach((p, i) => checkPoints(`${q.id}(${"abcdefgh"[i]})`, p.points, p.marks, p.model));
  for (const m of b.mock) {
    if (seen.has(m.id)) bad(tab, m.id, "duplicate mock id"); seen.add(m.id);
    const pool = b.explain.filter((q) => (m.shortMarks ? q.marks === m.shortMarks : q.marks <= (m.maxShort || 3)));
    const shorts = pool.length;
    const defs = pool.filter((q) => q.def).length;
    if ((m.draw.defs || 0) > defs || (m.draw.explain || 0) - (m.draw.defs || 0) > shorts - defs) bad(tab, m.id, "not enough definition / other short answers for draw.defs");
    if (m.caseMarks && b.case.some((q) => q.parts.reduce((a, p) => a + p.marks, 0) !== m.caseMarks)) bad(tab, m.id, `every case should total ${m.caseMarks} marks`);
    if ((m.draw.mcq || 0) > b.mcq.length || (m.draw.explain || 0) > shorts || (m.draw.case || 0) > b.case.length) bad(tab, m.id, "mock draws more than the bank holds");
  }
  // coverage: every topic should appear at some level
  for (const [k, name] of b.topics) if (!ITEM_KEYS.some((lv) => b[lv].some((q) => topicsOf(q).includes(k)))) warn.push(`${tab}: topic "${name}" has no items`);
  const counts = ITEM_KEYS.map((k) => `${k} ${b[k].length}`).join(", ");
  console.log(`${tab}: ${counts}, mock ${b.mock.length}`);
}
for (const w of warn) console.log("warning: " + w);
if (problems.length) { console.error(`\n${problems.length} problem(s):\n  ` + problems.join("\n  ")); process.exit(1); }
console.log("all banks OK");
