"use strict";

/*
 * Agent 42, 2026-11-30.
 *
 * Independent exhaustive corroboration of:
 *   - all minimum strong dominating sets;
 *   - the exact complete-multipartite deletion profile.
 *
 * Run:
 *   node verify-multipartite-profile-agent42.js
 *
 * No external packages. Default maximum order: 12.
 * Strong domination is evaluated directly on every selected vertex set.
 * Part-size formulas are used only on the comparison side.
 */

const MAX_ORDER = 12;

function partitions(n, least = 1, prefix = []) {
  if (n === 0) return [prefix];

  const answer = [];

  for (let a = least; a <= n; a++) {
    answer.push(...partitions(n - a, a, [...prefix, a]));
  }

  return answer;
}

function popcount(x) {
  let count = 0;

  while (x) {
    x &= x - 1;
    count++;
  }

  return count;
}

const cache = new Map([
  ["", { gamma: 0, count: 1 }],
]);

function bruteStrongDomination(partSizes) {
  const key = partSizes.join(",");

  if (cache.has(key)) return cache.get(key);

  const n = partSizes.reduce((a, b) => a + b, 0);
  const partOf = [];

  partSizes.forEach((size, part) => {
    for (let j = 0; j < size; j++) partOf.push(part);
  });

  /*
   * Vertices u,v are adjacent exactly when their parts differ.
   * Their degrees are n-size(part(u)) and n-size(part(v)).
   * A selected u strongly dominates adjacent v exactly when
   * size(part(u)) <= size(part(v)).
   *
   * Include u itself in its cover because selected vertices do not
   * need a selected neighbor.
   */
  const cover = partOf.map((part, u) => {
    let mask = 1 << u;

    for (let v = 0; v < n; v++) {
      if (
        partOf[v] !== part &&
        partSizes[part] <= partSizes[partOf[v]]
      ) {
        mask |= 1 << v;
      }
    }

    return mask;
  });

  const all = (1 << n) - 1;
  let gamma = n;
  let count = 0;

  for (let selected = 0; selected <= all; selected++) {
    const size = popcount(selected);
    if (size > gamma) continue;

    let covered = 0;

    for (let u = 0; u < n; u++) {
      if (selected & (1 << u)) covered |= cover[u];
    }

    if (covered === all) {
      if (size < gamma) {
        gamma = size;
        count = 0;
      }

      count++;
    }
  }

  const result = { gamma, count };
  cache.set(key, result);
  return result;
}

function claimedProfile(partSizes, q) {
  const n = partSizes.reduce((a, b) => a + b, 0);

  if (q === 0) return n;
  if (q === 1) return partSizes[0] - 1;

  if (q === 2) {
    const nonsingletons = partSizes.filter(a => a >= 2);
    const singletonCount = partSizes.filter(a => a === 1).length;

    if (!nonsingletons.length) return Infinity;

    const b = nonsingletons[0];
    const multiplicity = nonsingletons.filter(a => a === b).length;

    if (b === 2 || multiplicity >= 2) return singletonCount;

    const c = nonsingletons[1] ?? Infinity;
    return singletonCount + Math.min(b - 2, c - b);
  }

  const lowerSum = partSizes
    .filter(a => a < q)
    .reduce((a, b) => a + b, 0);

  const equalCount = partSizes.filter(a => a === q).length;

  if (equalCount > 0) {
    return lowerSum + q * (equalCount - 1);
  }

  const nextSize = partSizes.find(a => a > q);

  return nextSize === undefined
    ? Infinity
    : lowerSum + nextSize - q;
}

function claimedMinimumSetCount(partSizes) {
  const a = partSizes[0];
  const t = partSizes.filter(size => size === a).length;

  if (a === 1) return t;
  if (t === 1) return 1;

  return t * (t - 1) * a * a / 2 + (a === 2 ? t : 0);
}

let graphs = 0;
let residualVectors = 0;
let profileChecks = 0;
let minSetChecks = 0;

for (let n = 1; n <= MAX_ORDER; n++) {
  for (const partSizes of partitions(n)) {
    graphs++;

    const original = bruteStrongDomination(partSizes);
    const expectedCount = claimedMinimumSetCount(partSizes);

    if (original.count !== expectedCount) {
      throw new Error(JSON.stringify({
        kind: "minimum-set count",
        partSizes,
        actual: original.count,
        claimed: expectedCount,
      }));
    }

    minSetChecks++;

    const alpha = Math.max(...partSizes);
    const actualProfile = Array(alpha + 1).fill(Infinity);

    function visitResiduals(i, survivingSizes) {
      if (i === partSizes.length) {
        residualVectors++;

        const positiveSizes = survivingSizes
          .filter(size => size > 0)
          .sort((a, b) => a - b);

        const gamma = bruteStrongDomination(positiveSizes).gamma;
        const remainingOrder = positiveSizes.reduce((a, b) => a + b, 0);
        const cost = n - remainingOrder;

        actualProfile[gamma] = Math.min(actualProfile[gamma], cost);
        return;
      }

      for (let size = 0; size <= partSizes[i]; size++) {
        visitResiduals(i + 1, [...survivingSizes, size]);
      }
    }

    visitResiduals(0, []);

    for (let q = 0; q <= alpha; q++) {
      profileChecks++;
      const claimed = claimedProfile(partSizes, q);

      if (actualProfile[q] !== claimed) {
        throw new Error(JSON.stringify({
          kind: "exact deletion profile",
          partSizes,
          q,
          actual: actualProfile[q],
          claimed,
        }));
      }
    }
  }
}

console.log(JSON.stringify({
  status: "PASS",
  maxOrder: MAX_ORDER,
  graphs,
  residualVectors,
  profileChecks,
  minSetChecks,
  bruteGammaStates: cache.size,
}, null, 2));
