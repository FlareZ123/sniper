"use strict";

/*
Exact eighteen-point/four-row/four-projection certificate over F17.
No search cutoff. Row reduction and coordinate normalization are proved
in three-row-fourier-agent39.md.
*/
import { createHash } from "node:crypto";

const P = 17;
const mod = n => ((n % P) + P) % P;
const assert = (condition, message = "Assertion failed") => {
  if (!condition) throw new Error(message);
};
const inverse = Array(P).fill(0);
for (let a = 1; a < P; a++)
  for (let b = 1; b < P; b++)
    if (a * b % P === 1) inverse[a] = b;

function lexRows(A, B) {
  for (let i = 0; i < 4; i++)
    if (A[i][0] !== B[i][0]) return A[i][0] - B[i][0];
  return 0;
}
function rowMasses(A) {
  return A.map((x, i) => {
    let n = 1;
    for (let j = 0; j < 4; j++)
      if (j !== i) n = mod(n * (-A[j]) * inverse[mod(x - A[j])]);
    return n;
  });
}
function verifyMoments(A, n) {
  for (let k = 0; k < 4; k++)
    assert(A.reduce((sum, a, i) => sum + n[i] * a ** k, 0) % P ===
      (k === 0 ? 1 : 0), "Lagrange row moments");
}
const rowHistogram = {}, orbits = new Map();
let rowSets = 0, admissibleRows = 0;
for (let a = 1; a < P; a++)
  for (let b = a + 1; b < P; b++)
    for (let c = b + 1; c < P; c++)
      for (let d = c + 1; d < P; d++) {
        const A = [a, b, c, d], n = rowMasses(A);
        rowSets++;
        verifyMoments(A, n);
        assert(n.every(x => x >= 1 && x <= 16), "Nonzero row residues");
        const total = n.reduce((x, y) => x + y, 0);
        rowHistogram[total] = (rowHistogram[total] || 0) + 1;
        if (total !== 18) continue;
        admissibleRows++;

        const variants = [];
        for (let u = 1; u < P; u++)
          variants.push(A.map((x, i) => [x * u % P, n[i]])
            .sort((x, y) => x[0] - y[0]));
        variants.sort(lexRows);
        const canonical = variants[0], key = JSON.stringify(canonical);
        if (!orbits.has(key)) orbits.set(key, {
          A: canonical.map(x => x[0]),
          n: canonical.map(x => x[1]),
          count: 0
        });
        orbits.get(key).count++;
      }
assert(rowSets === 1820 && admissibleRows === 288 && orbits.size === 19,
  "Complete row-orbit census");
assert(JSON.stringify(rowHistogram) === '{"18":288,"35":1344,"52":188}',
  "Complete row-mass histogram");
assert([...orbits.values()].reduce((s, x) => s + x.count, 0) === 288,
  "Orbit coverage");
for (const orbit of orbits.values()) {
  verifyMoments(orbit.A, orbit.n);
  assert(JSON.stringify(rowMasses(orbit.A)) === JSON.stringify(orbit.n),
    "Masses preserved by row scaling");
}

function solve(A, counts, L) {
  const points = [];
  for (let row = 0; row < 4; row++) {
    for (let x = 0; x < P; x++) {
      const columns = L.map((lambda, j) => j * P + (x + lambda * A[row]) % P);
      columns.push(4 * P + row);
      points.push({ x, y: A[row], columns });
    }
  }
  const capacity = Array.from({ length: 4 * P }, (_, i) =>
    i % P === 0 ? 2 : 1).concat(counts);
  const candidates = capacity.map(() => []);
  points.forEach((point, i) => point.columns.forEach(c => candidates[c].push(i)));
  const selected = [], used = Array(points.length).fill(false);
  let nodes = 0, answer = null;

  function recurse() {
    nodes++;
    if (selected.length === 18) {
      assert(capacity.every(x => x === 0), "All exact capacities filled");
      answer = selected.map(i => [points[i].x, points[i].y]);
      return true;
    }

    let best = null, bestScore = Infinity;
    for (let c = 0; c < capacity.length; c++) {
      if (capacity[c] === 0) continue;
      const options = candidates[c].filter(i => !used[i] &&
        points[i].columns.every(z => capacity[z] > 0));
      if (options.length < capacity[c]) return false;
      // Exact integer version of the deterministic branching heuristic.
      const score = options.length * (capacity[c] === 1 ? 9 : 10);
      if (score < bestScore) {
        bestScore = score;
        best = options;
        if (options.length === 1) break;
      }
    }
    assert(best !== null, "An unfinished constraint exists");

    for (const i of best) {
      used[i] = true;
      selected.push(i);
      for (const c of points[i].columns) capacity[c]--;
      if (recurse()) return true;
      for (const c of points[i].columns) capacity[c]++;
      selected.pop();
      used[i] = false;
    }
    return false;
  }
  recurse();
  return { nodes, answer };
}
function verifyWitness(B, A, n, L) {
  assert(B.length === 18 && new Set(B.map(p => p.join(","))).size === 18,
    "Eighteen distinct witness points");
  const rows = A.map(a => B.filter(p => p[1] === a).length);
  assert(JSON.stringify(rows) === JSON.stringify(n), "Literal witness rows");
  assert(B.every(p => A.includes(p[1]) && p[0] >= 0 && p[0] < P),
    "Literal witness domain");
  for (const lambda of L) {
    const histogram = Array(P).fill(0);
    for (const [x, y] of B) histogram[(x + lambda * y) % P]++;
    assert(histogram[0] === 2 && histogram.slice(1).every(x => x === 1),
      "Literal witness projection");
  }
}
function hessianAtRowDirection(L) {
  const s1 = L.reduce((a, b) => a + b, 0);
  let s2 = 0;
  for (let i = 0; i < L.length; i++)
    for (let j = i + 1; j < L.length; j++) s2 += L[i] * L[j];
  return mod(8 * s2 - 3 * s1 * s1);
}
let cases = 0, totalNodes = 0, maxNodes = 0;
const feasible = [], decisions = [];
for (const orbit of orbits.values()) {
  for (let s = 2; s < P; s++) {
    for (let t = s + 1; t < P; t++) {
      const L = [0, 1, s, t];
      const result = solve(orbit.A, orbit.n, L);
      cases++;
      totalNodes += result.nodes;
      maxNodes = Math.max(maxNodes, result.nodes);
      decisions.push([orbit.A, orbit.n, L, result.answer !== null]);
      if (result.answer !== null) {
        verifyWitness(result.answer, orbit.A, orbit.n, L);
        assert(hessianAtRowDirection(L) === 0,
          "Necessary quartic Hessian condition");
        feasible.push({
          A: orbit.A, row_masses: orbit.n, directions: L,
          witness: result.answer, nodes: result.nodes
        });
      }
    }
  }
}
assert(cases === 1995 && feasible.length === 3, "Complete local census");
assert(totalNodes === 74221 && maxNodes === 100, "Deterministic search transcript");
assert(JSON.stringify(feasible.map(x => x.directions)) ===
  "[[0,1,4,5],[0,1,7,11],[0,1,13,14]]", "Exact feasible directions");
const hessianZeros = [];
for (let s = 2; s < P; s++)
  for (let t = s + 1; t < P; t++)
    if (hessianAtRowDirection([0, 1, s, t]) === 0)
      hessianZeros.push([0, 1, s, t]);
assert(JSON.stringify(hessianZeros) === JSON.stringify(feasible.map(x => x.directions)),
  "All normalized Hessian-zero direction sets");
const decisionSha256 = createHash("sha256")
  .update(JSON.stringify(decisions), "utf8").digest("hex");
console.log(JSON.stringify({
  status: "PASS", field: P, row_sets: rowSets,
  row_mass_histogram: rowHistogram,
  admissible_row_sets: admissibleRows, scaling_orbits: orbits.size,
  direction_cases_per_orbit: 105, cases, total_nodes: totalNodes,
  maximum_nodes: maxNodes, feasible_count: feasible.length,
  decision_sha256: decisionSha256, feasible
}, null, 2));

