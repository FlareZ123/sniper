"use strict";

// Exact finite certificate for three-valued projections in AG(2,17).
// Two independent projection value sets can be enlarged to size three,
// then independently translated/scaled to {0,1,a}, {0,1,b}.
// Testing minimal forbidden subset sizes suffices by heredity.

function popcount(m) {
  let n = 0;
  while (m) {
    m &= m - 1;
    n++;
  }
  return n;
}

const sizes = [4, 5, 6, 8];
const reports = {};
for (const k of sizes) reports[k] = { cases: 0, maxGood: 0, hist: {} };

for (let a = 2; a < 17; a++) {
  for (let b = 2; b < 17; b++) {
    const points = [];
    for (const x of [0, 1, a])
      for (const y of [0, 1, b])
        points.push([x, y]);

    for (let mask = 0; mask < 512; mask++) {
      const k = popcount(mask);
      if (!sizes.includes(k)) continue;

      const selected = points.filter((_, i) => (mask >> i) & 1);
      let good = 2; // The two coordinate projection directions.

      for (let m = 1; m < 17; m++) {
        let values = 0;
        for (const [x, y] of selected)
          values |= 1 << ((x + m * y) % 17);
        if (popcount(values) <= 3) good++;
      }

      const r = reports[k];
      r.cases++;
      r.maxGood = Math.max(r.maxGood, good);
      r.hist[good] = (r.hist[good] || 0) + 1;
    }
  }
}

const expected = {
  4: { cases: 28350, maxGood: 6, hist: { 4: 11214, 5: 8316, 6: 8820 } },
  5: { cases: 28350, maxGood: 4, hist: { 2: 20808, 3: 7272, 4: 270 } },
  6: { cases: 18900, maxGood: 3, hist: { 2: 18558, 3: 342 } },
  8: { cases: 2025, maxGood: 2, hist: { 2: 2025 } }
};
if (JSON.stringify(reports) !== JSON.stringify(expected))
  throw new Error("Finite projection certificate failed.");

console.log(JSON.stringify({
  status: "PASS",
  field: 17,
  normalizedGridCount: 225,
  totalSubsetCount: 77625,
  reports
}, null, 2));

