#!/usr/bin/env node
// Independent verification of excursions126.csv.
// Direct exhaustive path/permutation enumeration through ell=8, then a
// separate ternary occupancy-state DP through ell=13. No third-party deps.

import fs from "node:fs";

const csvPath = new URL("./excursions126.csv", import.meta.url);
const table = fs.readFileSync(csvPath, "utf8").trim().split(/\r?\n/)
  .map(line => line.split(",").slice(1).map(Number));

function primitiveDyckPaths(ell) {
  const out = [];
  const path = [];
  function visit(height, ups, downs) {
    if (ups === ell && downs === ell) {
      out.push(path.slice());
      return;
    }
    if (ups < ell) {
      path.push(1);
      visit(height + 1, ups + 1, downs);
      path.pop();
    }
    // A primitive path cannot return to zero before its final D.
    if (downs < ell && height > 1) {
      path.push(-1);
      visit(height - 1, ups, downs + 1);
      path.pop();
    }
    if (ups === ell && downs === ell - 1 && height === 1) {
      path.push(-1);
      visit(0, ups, downs + 1);
      path.pop();
    }
  }
  visit(0, 0, 0);
  return out;
}

function permutations(n) {
  const out = [];
  const current = [];
  const used = new Uint8Array(n + 1);
  function visit() {
    if (current.length === n) {
      out.push(current.slice());
      return;
    }
    for (let value = 1; value <= n; value++) {
      if (used[value]) continue;
      used[value] = 1;
      current.push(value);
      visit();
      current.pop();
      used[value] = 0;
    }
  }
  visit();
  return out;
}

function directRow(ell) {
  const paths = primitiveDyckPaths(ell);
  const perms = permutations(ell);
  const counts = Array(ell + 1).fill(0);
  for (const path of paths) {
    for (const perm of perms) {
      const multiplicity = new Uint8Array(ell + 2);
      const seen = [];
      let upIndex = 0;
      let lucky = 0;
      for (const step of path) {
        if (step === 1) {
          const value = perm[upIndex++];
          let rank = 1;
          for (const previous of seen) if (previous < value) rank++;
          seen.push(value);

          let maxOccupied = 0;
          for (let j = ell + 1; j >= 1; j--) {
            if (multiplicity[j]) { maxOccupied = j; break; }
          }
          if (rank > maxOccupied) lucky++;

          // Insert two copies at the new relative rank, shifting old ranks.
          for (let j = ell; j >= rank; j--) multiplicity[j + 1] = multiplicity[j];
          multiplicity[rank] = 2;

          // The largest occupied rank is deleted by the token operation.
          let maxAfter = 0;
          for (let j = ell + 1; j >= 1; j--) {
            if (multiplicity[j]) { maxAfter = j; break; }
          }
          if (maxAfter === 0) throw new Error("U produced an empty multiset");
          multiplicity[maxAfter]--;
        } else {
          let maxOccupied = 0;
          for (let j = ell + 1; j >= 1; j--) {
            if (multiplicity[j]) { maxOccupied = j; break; }
          }
          if (maxOccupied === 0) throw new Error("D deleted from an empty multiset");
          multiplicity[maxOccupied]--;
        }
      }
      counts[lucky]++;
    }
  }
  return { counts: counts.slice(1), paths: paths.length, permutations: perms.length };
}

function ternaryDp(maxn) {
  const pow3 = [1];
  for (let i = 1; i <= maxn + 1; i++) pow3[i] = pow3[i - 1] * 3;
  let current = Array.from({ length: maxn + 2 }, () => new Map());
  current[1].set(1, [0, 1]);
  const rows = [];
  const stateCounts = [];

  for (let b = 1; b <= maxn; b++) {
    const next = Array.from({ length: maxn + 2 }, () => new Map());
    const result = Array(b + 1).fill(0);
    let states = 0;

    for (let height = b; height >= 1; height--) {
      const layer = current[height];
      states += layer.size;
      for (const [key, counts] of layer) {
        let maxRank = 0;
        for (let z = key; z > 0; z = Math.floor(z / 3)) maxRank++;

        if (maxRank === 0) throw new Error("positive-height state has empty multiset");

        // A D deletes one copy of the largest occupied rank.
        const downKey = key - pow3[maxRank - 1];
        const downTarget = height === 1
          ? result
          : (current[height - 1].get(downKey) ??
              (() => {
                const a = Array(b + 1).fill(0);
                current[height - 1].set(downKey, a);
                return a;
              })());
        for (let k = 1; k <= b; k++) downTarget[k] += counts[k] || 0;

        if (b === maxn) continue;

        // A U inserts a new selected color at one of b+1 relative ranks.
        for (let rank = 1; rank <= b + 1; rank++) {
          const low = key % pow3[rank - 1];
          const high = Math.floor(key / pow3[rank - 1]);
          let newKey = low + high * pow3[rank] + 2 * pow3[rank - 1];
          const isLucky = rank > maxRank;
          const largestAfter = Math.max(rank, maxRank + (maxRank >= rank ? 1 : 0));
          newKey -= pow3[largestAfter - 1];

          let target = next[height + 1].get(newKey);
          if (!target) {
            target = Array(b + 2).fill(0);
            next[height + 1].set(newKey, target);
          }
          for (let k = 1; k <= b; k++) {
            if (counts[k]) target[k + (isLucky ? 1 : 0)] += counts[k];
          }
        }
      }
      layer.clear();
    }

    const row = result.slice(1);
    rows.push(row);
    stateCounts.push(states);
    current = next;
  }
  return { rows, stateCounts };
}

function factorial(n) {
  let value = 1;
  for (let i = 2; i <= n; i++) value *= i;
  return value;
}

function binomial(n, k) {
  let value = 1;
  for (let i = 1; i <= k; i++) value = value * (n - k + i) / i;
  return value;
}

if (table.length !== 13) throw new Error("expected 13 CSV rows");
for (let ell = 1; ell <= 8; ell++) {
  const direct = directRow(ell);
  const expected = table[ell - 1];
  if (direct.counts.length !== expected.length ||
      direct.counts.some((value, i) => value !== expected[i])) {
    throw new Error(`direct enumeration mismatch at ell=${ell}`);
  }
  const total = direct.counts.reduce((a, b) => a + b, 0);
  if (direct.paths !== binomial(2 * ell - 2, ell - 1) / ell ||
      direct.permutations !== factorial(ell) ||
      total !== factorial(ell) * binomial(2 * ell - 2, ell - 1) / ell) {
    throw new Error(`primitive path/permutation cardinality mismatch at ell=${ell}`);
  }
}

const dp = ternaryDp(13);
for (let ell = 1; ell <= 13; ell++) {
  const row = dp.rows[ell - 1];
  const expected = table[ell - 1];
  if (row.length !== expected.length || row.some((value, i) => value !== expected[i])) {
    throw new Error(`ternary DP mismatch at ell=${ell}`);
  }
  const total = row.reduce((a, b) => a + b, 0);
  if (!row.every(Number.isSafeInteger) || !Number.isSafeInteger(total) ||
      total !== factorial(ell) * binomial(2 * ell - 2, ell - 1) / ell) {
    throw new Error(`unsafe or incorrect integer row at ell=${ell}`);
  }
}
const row13Total = dp.rows[12].reduce((a, b) => a + b, 0);
if (row13Total >= Number.MAX_SAFE_INTEGER) throw new Error("row 13 exceeds exact Number range");

console.log(JSON.stringify({
  directBruteForceRows: 8,
  directPairsAtEll8: 429 * 40320,
  ternaryDpRows: 13,
  stateCounts: dp.stateCounts,
  row13Total,
  safeIntegerBound: Number.MAX_SAFE_INTEGER
}, null, 2));
