// Exact finite covariance certificates for MathOverflow 516934.
// Run: node divisibility_covariance_certificates.js
// All arithmetic used by the certificates is integral (BigInt).

"use strict";

function assert(condition, message) {
  if (!condition) throw new Error(message);
}

function audit(indices, forms, doubledCovariance) {
  const size = indices.length;
  assert(forms.every(f => f.length === size), "Coefficient length mismatch");
  const constants = forms.map(() => 0n);
  const missing = new Map();
  for (let i = 0; i < size; i++) {
    for (let j = 0; j < size; j++) {
      const lo = indices[i] < indices[j] ? indices[i] : indices[j];
      const hi = indices[i] < indices[j] ? indices[j] : indices[i];
      if (hi % lo === 0n) {
        const twiceCov = doubledCovariance(hi / lo);
        for (let f = 0; f < forms.length; f++) {
          constants[f] += twiceCov * forms[f][i] * forms[f][j];
        }
      } else {
        const key = i < j ? i + "," + j : j + "," + i;
        if (!missing.has(key)) missing.set(key, forms.map(() => 0n));
        for (let f = 0; f < forms.length; f++) {
          missing.get(key)[f] += forms[f][i] * forms[f][j];
        }
      }
    }
  }
  for (const [key, values] of missing) {
    assert(values.reduce((a, b) => a + b, 0n) === 0n,
      "Unknown covariance fails to cancel: " + key);
  }
  return {
    twiceConstantVariances: constants,
    twiceVarianceSum: constants.reduce((a, b) => a + b, 0n),
    unknownCovarianceCoefficients: Object.fromEntries(missing)
  };
}

function checkThreeSupport() {
  const indices = [2n, 3n, 12n, 18n, 72n, 108n, 432n, 648n];
  const a = [1n, 0n, -1n, -1n, 0n, 2n, 1n, -1n];
  const b = [0n, 1n, 1n, -1n, -2n, 0n, 1n, 1n];
  const doubledCovariance = n =>
    n === 1n ? 2n : n === 4n ? -1n : n === 6n || n === 9n ? 1n : 0n;
  const report = audit(indices, [a, b], doubledCovariance);
  assert(report.twiceConstantVariances[0] === -2n, "Three-support A");
  assert(report.twiceConstantVariances[1] === -2n, "Three-support B");
  assert(report.twiceVarianceSum === -4n, "Three-support total");
  return {indices, a, b, ...report};
}

function checkTwoSupport() {
  const weights = [2n, 3n, 4n, 4n, 3n, 2n];
  let z = [1n, 0n];
  const coefficients = [];
  for (let t = 0; t < weights.length; t++) {
    const factor = weights[t] * 17n ** BigInt(5 - t);
    coefficients.push([factor * z[0], factor * z[1]]);
    // Multiply by -(15+8i), without floating-point arithmetic.
    z = [-15n * z[0] + 8n * z[1], -8n * z[0] - 15n * z[1]];
  }
  const a = coefficients.flatMap(([re, im]) => [re, -im]);
  const b = coefficients.flatMap(([re, im]) => [im, re]);
  const indices = Array.from({length: 6}, (_, t) => [
    2n * 6n ** BigInt(t), 3n * 6n ** BigInt(t)
  ]).flat();
  const doubledCovariance = n =>
    n === 1n ? 2n : n === 4n || n === 6n ? 1n : 0n;
  const report = audit(indices, [a, b], doubledCovariance);
  assert(report.twiceConstantVariances[0] === 31444032407516n, "Two-support A");
  assert(report.twiceConstantVariances[1] === -32392735419492n, "Two-support B");
  assert(report.twiceVarianceSum === -8n * 17n ** 9n, "Two-support total");
  return {indices, coefficients, a, b, ...report};
}

const results = {
  threeSupport: checkThreeSupport(),
  twoSupport: checkTwoSupport()
};
console.log(JSON.stringify(results, (_, x) => typeof x === "bigint" ? x.toString() : x, 2));
