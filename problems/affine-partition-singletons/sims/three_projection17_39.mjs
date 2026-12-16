"use strict";

/*
Exact seventeen-point/four-row/three-uniform-projection certificate.
All arithmetic is integral modulo 17; the exact-cover search has no cutoff.
See three-projection-four-row-agent39.md for the coverage proof.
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

function lexWeighted(A, B) {
  for (let i = 0; i < 4; i++) {
    if (A[i][0] !== B[i][0]) return A[i][0] - B[i][0];
    if (A[i][1] !== B[i][1]) return A[i][1] - B[i][1];
  }
  return 0;
}
function verifyMoments(A, n) {
  for (let k = 0; k < 3; k++)
    assert(A.reduce((sum, a, i) => sum + n[i] * a ** k, 0) % P === 0,
      "Homogeneous row moments");
}
const rowHistogram = {}, orbits = new Map();
let normalizedRows = 0, admissibleRows = 0;
for (let a = 2; a < P; a++) {
  for (let b = a + 1; b < P; b++) {
    const A = [0, 1, a, b];
    const kernel = A.map((x, i) => {
      let denominator = 1;
      for (let j = 0; j < 4; j++)
        if (j !== i) denominator = mod(denominator * (x - A[j]));
      return inverse[denominator];
    });
    for (let C = 1; C < P; C++) {
      const n = kernel.map(x => x * C % P);
      normalizedRows++;
      verifyMoments(A, n);
      assert(n.every(x => x >= 1 && x <= 16), "Nonzero row residues");
      const total = n.reduce((x, y) => x + y, 0);
      rowHistogram[total] = (rowHistogram[total] || 0) + 1;
      if (total !== 17) continue;
      admissibleRows++;

      const variants = [];
      for (let u = 1; u < P; u++) {
        for (let v = 0; v < P; v++) {
          variants.push(A.map((x, i) => [mod(u * x + v), n[i]])
            .sort((x, y) => x[0] - y[0]));
        }
      }
      variants.sort(lexWeighted);
      const canonical = variants[0], key = JSON.stringify(canonical);
      if (!orbits.has(key)) orbits.set(key, {
        A: canonical.map(x => x[0]),
        n: canonical.map(x => x[1]),
        normalized_count: 0
      });
      orbits.get(key).normalized_count++;
    }
  }
}
assert(normalizedRows === 1680 && admissibleRows === 240 && orbits.size === 20,
  "Complete weighted row-orbit census");
assert(JSON.stringify(rowHistogram) === '{"17":240,"34":1200,"51":240}',
  "Complete row-mass histogram");
assert([...orbits.values()].every(o => o.normalized_count === 12),
  "Exact weighted orbit coverage");
for (const orbit of orbits.values()) verifyMoments(orbit.A, orbit.n);

function solve(A, counts, L) {
  const points = [];
  for (let row = 0; row < 4; row++) {
    for (let x = 0; x < P; x++) {
      const columns = L.map((lambda, j) => j * P + (x + lambda * A[row]) % P);
      columns.push(3 * P + row);
      points.push({ x, y: A[row], columns });
    }
  }
  const capacity = Array(3 * P).fill(1).concat(counts);
  const candidates = capacity.map(() => []);
  points.forEach((point, i) => point.columns.forEach(c => candidates[c].push(i)));
  const selected = [], used = Array(points.length).fill(false);
  let nodes = 0, answer = null;

  function recurse() {
    nodes++;
    if (selected.length === 17) {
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
  assert(B.length === 17 && new Set(B.map(p => p.join(","))).size === 17,
    "Seventeen distinct witness points");
  assert(B.every(p => A.includes(p[1]) && p[0] >= 0 && p[0] < P),
    "Literal witness domain");
  const rows = A.map(a => B.filter(p => p[1] === a).length);
  assert(JSON.stringify(rows) === JSON.stringify(n), "Literal witness rows");
  for (const lambda of L) {
    const histogram = Array(P).fill(0);
    for (const [x, y] of B) histogram[(x + lambda * y) % P]++;
    assert(histogram.every(x => x === 1), "Literal uniform projection");
  }
}
function cubicCovariantAtRowDirection(L) {
  const [a, b, c] = L, s1 = a + b + c, s2 = a * b + a * c + b * c;
  const s3 = a * b * c;
  return mod(2 * s1 ** 3 - 9 * s1 * s2 + 27 * s3);
}

let cases = 0, totalNodes = 0, maxNodes = 0;
const feasible = [], decisions = [], feasibleParameters = new Set();
for (const orbit of orbits.values()) {
  for (let s = 2; s < P; s++) {
    const L = [0, 1, s];
    const result = solve(orbit.A, orbit.n, L);
    cases++;
    totalNodes += result.nodes;
    maxNodes = Math.max(maxNodes, result.nodes);
    decisions.push([orbit.A, orbit.n, L, result.answer !== null]);
    if (result.answer !== null) {
      verifyWitness(result.answer, orbit.A, orbit.n, L);
      assert(cubicCovariantAtRowDirection(L) === 0,
        "Necessary cubic covariant condition");
      feasibleParameters.add(s);
      feasible.push({
        A: orbit.A, row_masses: orbit.n, directions: L,
        witness: result.answer, nodes: result.nodes
      });
    }
  }
}
assert(cases === 300 && feasible.length === 15, "Complete local census");
assert(totalNodes === 41895 && maxNodes === 364, "Deterministic search transcript");
assert(JSON.stringify([...feasibleParameters].sort((a, b) => a - b)) === "[2,9,16]",
  "Exact feasible normalized parameters");
const covariantZeros = [];
for (let s = 2; s < P; s++)
  if (cubicCovariantAtRowDirection([0, 1, s]) === 0) covariantZeros.push(s);
assert(JSON.stringify(covariantZeros) === "[2,9,16]",
  "All normalized cubic-covariant zeros");
const decisionSha256 = createHash("sha256")
  .update(JSON.stringify(decisions), "utf8").digest("hex");
console.log(JSON.stringify({
  status: "PASS", field: P, normalized_row_coefficient_cases: normalizedRows,
  row_mass_histogram: rowHistogram,
  admissible_row_cases: admissibleRows, affine_weighted_row_orbits: orbits.size,
  direction_cases_per_orbit: 15, cases, total_nodes: totalNodes,
  maximum_nodes: maxNodes, feasible_count: feasible.length,
  feasible_parameters: [...feasibleParameters].sort((a, b) => a - b),
  decision_sha256: decisionSha256, feasible
}, null, 2));

