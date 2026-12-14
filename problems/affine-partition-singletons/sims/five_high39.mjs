"use strict";

/*
Exact F17 five-high-plane obstruction.
Coverage and certificate order match five_high39.py. All finite-field
operations use integers modulo 17; 4x4 inverses are computed by Gaussian
elimination. The inverse differs from the Python adjugate by a nonzero
scalar, which preserves every zero/nonzero bilinear test.
*/
import { createHash } from "node:crypto";

const P = 17;
const started = performance.now();
const mod = n => ((n % P) + P) % P;
const assert = (condition, message = "Assertion failed") => {
  if (!condition) throw new Error(message);
};
const inverse = Array(P).fill(0);
for (let a = 1; a < P; a++)
  for (let b = 1; b < P; b++)
    if ((a * b) % P === 1) inverse[a] = b;
assert(inverse.slice(1).every(x => x !== 0), "Field inverse table");
const seconds = () => (performance.now() - started) / 1000;

const triples = [];
for (let a = 0; a < P; a++)
  for (let b = a + 1; b < P; b++)
    for (let c = b + 1; c < P; c++)
      if ((a + b + c) % P === 0) triples.push([a, b, c]);

function convolution(v, A) {
  const out = Array(P).fill(0);
  for (let j = 0; j < P; j++)
    for (const a of A) out[j] += v[mod(j - a)];
  return out;
}

const histogram = {};
const exceptional = [];
let tested = 0;
function visit(start, chosen, v) {
  if (chosen.length === 5) {
    tested++;
    const maximum = Math.max(...v);
    histogram[maximum] = (histogram[maximum] || 0) + 1;
    if (maximum > 45) {
      assert(new Set(chosen).size === 1 && triples[chosen[0]].includes(0),
        "Exceptional convolution shape");
      assert(maximum === 51 &&
        v.filter(n => n > 45).length === 1 && v[0] > 45,
        "Exceptional convolution level");
      exceptional.push([chosen[0], maximum]);
    }
    return;
  }
  for (let i = start; i < triples.length; i++) {
    chosen.push(i);
    visit(i, chosen, convolution(v, triples[i]));
    chosen.pop();
  }
}
visit(0, [], [1, ...Array(16).fill(0)]);
assert(triples.length === 40 && tested === 1086008 && exceptional.length === 8,
  "Complete convolution census");
console.log(JSON.stringify({
  stage: "convolution", triples: triples.length, cases: tested,
  histogram, exceptional: exceptional.length, seconds: seconds()
}));

const points = [];
for (const a of [-1, 0, 1])
  for (const b of [-1, 0, 1])
    for (const c of [-1, 0, 1])
      for (const d of [-1, 0, 1])
        if (Math.abs(a + b + c + d) <= 1)
          points.push([a, b, c, d].map(mod));

const groups = new Map();
for (let i = 0; i < points.length; i++) {
  for (let j = 0; j < i; j++) {
    let w = points[i].map((a, k) => mod(a - points[j][k]));
    const scale = inverse[w.find(a => a !== 0)];
    w = w.map(a => (a * scale) % P);
    const key = w.join(",");
    if (!groups.has(key)) groups.set(key, { w, edges: [] });
    groups.get(key).edges.push([j, i]);
  }
}
const directions = [...groups.values()];

function matching(edges) {
  const used = new Set();
  const out = [];
  for (const [a, b] of edges) {
    if (!used.has(a) && !used.has(b)) {
      out.push([a, b]);
      used.add(a);
      used.add(b);
    }
  }
  assert(used.size === 2 * out.length, "Disjoint matching endpoints");
  return out;
}
for (const group of directions) group.matching = matching(group.edges);
assert(points.length === 51 && directions.length === 165, "Template census");
assert(Math.min(...directions.filter(g => g.matching.length >= 5)
  .map(g => g.matching.length)) === 6, "Directional matching gap");

function matrixInverse(S) {
  const A = S.map((row, i) => [
    ...row, ...Array.from({ length: 4 }, (_, j) => i === j ? 1 : 0)
  ]);
  let determinant = 1;
  for (let c = 0; c < 4; c++) {
    let pivot = c;
    while (pivot < 4 && A[pivot][c] === 0) pivot++;
    if (pivot === 4) return { determinant: 0, K: null };
    if (pivot !== c) {
      [A[pivot], A[c]] = [A[c], A[pivot]];
      determinant = mod(-determinant);
    }
    const value = A[c][c];
    determinant = determinant * value % P;
    const scale = inverse[value];
    for (let j = 0; j < 8; j++) A[c][j] = A[c][j] * scale % P;
    for (let r = 0; r < 4; r++) {
      if (r === c) continue;
      const factor = A[r][c];
      for (let j = 0; j < 8; j++)
        A[r][j] = mod(A[r][j] - factor * A[c][j]);
    }
  }
  return { determinant, K: A.map(row => row.slice(4)) };
}
function bilinear(v, w, K) {
  let total = 0;
  for (let i = 0; i < 4; i++)
    for (let j = 0; j < 4; j++)
      total += v[i] * K[i][j] * w[j];
  return total % P;
}
function verifyInverse(S, K) {
  for (let i = 0; i < 4; i++) {
    for (let j = 0; j < 4; j++) {
      let total = 0;
      for (let k = 0; k < 4; k++) total += S[i][k] * K[k][j];
      assert(total % P === (i === j ? 1 : 0), "Gaussian inverse identity");
    }
  }
}
const squares = new Set(Array.from({ length: 16 }, (_, i) => (i + 1) ** 2 % P));
let nonsingular = 0, split = 0, easy = 0;
const hard = [];
for (let b = 1; b < P; b++) {
  for (let c = 1; c < P; c++) {
    for (let d = 1; d < P; d++) {
      for (let e = 1; e < P; e++) {
        const f = mod(-1 - b - c - d - e);
        if (f === 0) continue;
        const S = [
          [0, 1, b, c], [1, 0, d, e],
          [b, d, 0, f], [c, e, f, 0]
        ];
        if (S.some(row => row.reduce((a, z) => a + z, 0) % P === 0)) continue;
        const { determinant, K } = matrixInverse(S);
        if (determinant === 0) continue;
        nonsingular++;
        if (!squares.has(determinant)) continue;
        split++;
        verifyInverse(S, K);

        const zero = directions.filter(g => bilinear(g.w, g.w, K) === 0);
        const large = zero.filter(g => g.matching.length >= 5);
        assert(large.length > 0, "Existence of a large isotropic direction");
        let nonorthogonal = false;
        for (let i = 0; i < large.length && !nonorthogonal; i++)
          for (let j = i + 1; j < large.length; j++)
            if (bilinear(large[i].w, large[j].w, K) !== 0) {
              nonorthogonal = true;
              break;
            }
        if (nonorthogonal) easy++;
        else {
          assert(large.length === 1, "Unique large direction in a hard quadric");
          hard.push({ coeff: [1, b, c, d, e, f], K, zero, v: large[0].w });
        }
      }
    }
  }
}
assert(nonsingular === 45856 && split === 15120 && easy === 15030 &&
  hard.length === 90, "Complete normalized-quadric census");
console.log(JSON.stringify({
  stage: "quadrics", nonsingular, split, nonorthogonal_pair: easy,
  exceptional: hard.length, seconds: seconds()
}));

function rowBasis(v, w) {
  const A = [[...v], [...w]];
  let r = 0;
  for (let c = 0; c < 4; c++) {
    let k = r;
    while (k < 2 && A[k][c] === 0) k++;
    if (k === 2) continue;
    [A[k], A[r]] = [A[r], A[k]];
    const factor = inverse[A[r][c]];
    A[r] = A[r].map(a => a * factor % P);
    for (let other = 0; other < 2; other++) {
      if (other === r) continue;
      const f = A[other][c];
      A[other] = A[other].map((a, j) => mod(a - f * A[r][j]));
    }
    r++;
    if (r === 2) return A;
  }
  return null;
}
function inSpan(w, U) {
  let v = [...w];
  for (const row of U) {
    const c = row.findIndex(a => a !== 0);
    const factor = v[c];
    v = v.map((a, j) => mod(a - factor * row[j]));
  }
  return v.every(a => a === 0);
}
function tupleCompare(A, B) {
  const a = A.flat(), b = B.flat();
  for (let i = 0; i < a.length; i++) if (a[i] !== b[i]) return a[i] - b[i];
  return 0;
}
const projective = [];
function appendTails(prefix, remaining) {
  if (remaining === 0) {
    projective.push(prefix);
    return;
  }
  for (let a = 0; a < P; a++) appendTails([...prefix, a], remaining - 1);
}
for (let first = 0; first < 4; first++)
  appendTails([...Array(first).fill(0), 1], 3 - first);
assert(projective.length === 5220, "Complete projective point census");

let planeCount = 0, least = 51;
const certificate = [];
for (const { coeff, K, zero, v } of hard) {
  const planes = new Map();
  for (const w of projective) {
    if (bilinear(w, w, K) !== 0 || bilinear(v, w, K) !== 0) continue;
    const U = rowBasis(v, w);
    if (U !== null) planes.set(U.flat().join(","), U);
  }
  assert(planes.size === 2, "Two maximal isotropic planes through a point");
  for (const U of [...planes.values()].sort(tupleCompare)) {
    const edges = [];
    for (const group of zero)
      if (!inSpan(group.w, U)) edges.push(...group.edges);
    const M = matching(edges);
    assert(M.length >= 6, "Exceptional-plane deletion lower bound");
    least = Math.min(least, M.length);
    planeCount++;
    certificate.push({ coeff, U, matching: M });
  }
}
assert(planeCount === 180, "Complete exceptional-plane census");
assert(least === 16, "Sharp observed exceptional greedy matching");

function canonicalJSON(value) {
  if (Array.isArray(value)) return "[" + value.map(canonicalJSON).join(",") + "]";
  if (value !== null && typeof value === "object")
    return "{" + Object.keys(value).sort()
      .map(k => JSON.stringify(k) + ":" + canonicalJSON(value[k])).join(",") + "}";
  return JSON.stringify(value);
}
const certificateSha256 = createHash("sha256")
  .update(canonicalJSON(certificate), "utf8").digest("hex");
console.log(JSON.stringify({
  stage: "exceptional_planes", planes: planeCount,
  minimum_greedy_matching: least, certificate_sha256: certificateSha256,
  seconds: seconds()
}));
console.log("PASS: every admissible five-form system has at most 45 disjoint trajectories.");

