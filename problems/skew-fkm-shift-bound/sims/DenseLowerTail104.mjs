#!/usr/bin/env node
"use strict";

// Independent BigInt reconstruction of the exact negative-evaluation tail
// used to rule out cap m+1. No floating point and no external packages.
const assert = require("node:assert/strict");

function choose(n, k) {
  if (k < 0 || k > n) return 0n;
  k = Math.min(k, n - k);
  let z = 1n;
  for (let i = 1; i <= k; i++) z = z * BigInt(n - k + i) / BigInt(i);
  return z;
}
function permutations(xs) {
  if (!xs.length) return [[]];
  return xs.flatMap((x, i) =>
    permutations(xs.filter((_, j) => j !== i)).map(p => [x, ...p]));
}
function parity(p) {
  let inversions = 0;
  for (let i = 0; i < 4; i++) for (let j = i + 1; j < 4; j++)
    if (p[i] > p[j]) inversions++;
  return inversions % 2 ? -1n : 1n;
}
function add(poly, key, value) {
  const next = (poly.get(key) || 0n) + value;
  if (next === 0n) poly.delete(key);
  else poly.set(key, next);
}
function multiply(a, b) {
  const out = new Map();
  for (const [ka, va] of a) for (const [kb, vb] of b) {
    const [i, j] = ka.split(",").map(Number);
    const [k, l] = kb.split(",").map(Number);
    add(out, (i + k) + "," + (j + l), va * vb);
  }
  return out;
}
function symbolicRoot(d, c) {
  const q = [2 * d, d, d, 0], K = 2 * d + 3;
  const terms = [];
  for (const p of permutations([0, 1, 2, 3])) {
    const ks = p.map((j, i) => q[i] - q[j] - i + j);
    const lo = new Map(), hi = new Map(), fac = new Map();
    for (let i = 0; i < 4; i++) for (let h = -3; h < 3; h++)
      if (h >= i - p[i]) lo.set(h, (lo.get(h) || 0) + 1);
    for (let i = 0; i < 4; i++) for (let z = -2 * d; z < 2 * d; z++)
      if (z < q[i] - q[p[i]]) hi.set(z, (hi.get(z) || 0) + 1);
    for (const k of ks) for (let z = k + 1; z <= K; z++)
      fac.set(z, (fac.get(z) || 0) + 1);
    terms.push({ sign: parity(p), lo, hi, fac });
  }
  const minima = (keys, field) => new Map(keys.map(k =>
    [k, Math.min(...terms.map(t => t[field].get(k) || 0))]));
  const lows = minima(Array.from({ length: 6 }, (_, i) => i - 3), "lo");
  const highs = minima(Array.from({ length: 4 * d }, (_, i) => i - 2 * d), "hi");
  const fs = minima(Array.from({ length: 4 * d + 6 }, (_, i) => i - 2 * d - 2), "fac");
  const F = new Map();
  for (const t of terms) {
    let a = new Map([["0,0", t.sign]]);
    for (const [z, n] of t.fac) for (let r = 0; r < n - (fs.get(z) || 0); r++)
      a = multiply(a, new Map([["1,0", 1n], ["0,0", BigInt(z)]]));
    for (const [h, n] of t.lo) for (let r = 0; r < n - (lows.get(h) || 0); r++)
      a = multiply(a, new Map([
        ["1,0", 1n], ["0,0", BigInt(c - h)], ["0,1", BigInt(h)]
      ]));
    for (const [z, n] of t.hi) for (let r = 0; r < n - (highs.get(z) || 0); r++)
      a = multiply(a, new Map([
        ["0,0", BigInt(c - z)], ["1,1", 1n], ["0,1", BigInt(z)]
      ]));
    for (const [key, value] of a) add(F, key, value);
  }
  return { polynomial: F, degree: 3 * d + 6 };
}
function evaluateAtRational(polynomial, degree, d, c, numerator = 6, denominator = 5) {
  // Evaluate F(m,w) at w=(u-c)/(m+u), u=numerator/denominator,
  // after multiplying by (denominator*m+numerator)^degree.
  const out = new Map();
  for (const [key, value] of polynomial) {
    const [i, j] = key.split(",").map(Number);
    for (let k = 0; k <= degree - j; k++) {
      const term = value * BigInt(numerator - denominator * c) ** BigInt(j)
        * choose(degree - j, k) * BigInt(denominator) ** BigInt(k)
        * BigInt(numerator) ** BigInt(degree - j - k);
      add(out, (i + k) + ",0", term);
    }
  }
  return out;
}
function shift(poly, base) {
  const out = new Map();
  for (const [key, value] of poly) {
    const degree = Number(key.split(",")[0]);
    for (let k = 0; k <= degree; k++)
      add(out, k + ",0", value * choose(degree, k) * BigInt(base) ** BigInt(degree - k));
  }
  return out;
}
function negativeTail(d, c = 1) {
  const { polynomial, degree } = symbolicRoot(d, c);
  const [numerator, denominator] = d === 20 ? [11, 10] : [6, 5];
  const evaluated = evaluateAtRational(polynomial, degree, d, c, numerator, denominator);
  const first = 2 * d + 3;
  let previousPass = null;
  for (let base = first; base <= 1000; base++) {
    const shifted = shift(evaluated, base);
    const values = [...shifted.values()];
    const pass = values.every(x => x <= 0n) && (shifted.get("0,0") || 0n) < 0n;
    if (pass) return { d, c, u: numerator + "/" + denominator, base, degree: Math.max(...[...evaluated.keys()].map(k => Number(k.split(",")[0]))),
      nonzeroCoefficients: values.length, constant: String(shifted.get("0,0")), previousPass };
    previousPass = pass;
  }
  throw new Error("No exact negative shifted tail found through base 1000 for d=" + d);
}
const expected = new Map([[18, 86], [19, 86], [20, 85]]);
for (const d of process.argv.slice(2).map(Number).length ? process.argv.slice(2).map(Number) : [18, 19, 20]) {
  const result = negativeTail(d);
  assert.equal(result.base, expected.get(d), "unexpected exact lower-tail base");
  if (d === 20) {
    const { polynomial, degree } = symbolicRoot(d, 1);
    const before = shift(evaluateAtRational(polynomial, degree, d, 1, 11, 10), result.base - 1);
    assert.ok([...before.values()].some(x => x > 0n) || (before.get("0,0") || 0n) >= 0n,
      "base 84 unexpectedly passes");
  }
  console.log(JSON.stringify({ ...result, constant: result.constant.slice(0, 80) }));
}
