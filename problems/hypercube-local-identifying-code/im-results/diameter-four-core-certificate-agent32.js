"use strict";

// Exhaustive certificate: every same-parity diameter-four subset of Q6
// with distance-two independence at most three has an open-ball cover
// using at most four centers. Run with Node.js; no dependencies.
// Agent 32, 30 November 2026.

function run() {
  const assert = (condition, message) => {
    if (!condition) throw new Error(message);
  };
  const popcount = value => {
    let count = 0;
    for (; value; value &= value - 1) count++;
    return count;
  };
  const words = Array.from({length: 64}, (_, i) => i)
    .filter(x => popcount(x) % 2 === 0);
  const centers = Array.from({length: 64}, (_, i) => i)
    .filter(x => popcount(x) % 2 === 1);
  const index = new Map(words.map((word, i) => [word, i]));
  const pairs = words.filter(word => word < (word ^ 63))
    .map(word => [word, word ^ 63]);
  const balls = centers.map(center =>
    words.reduce((mask, word, i) =>
      popcount(center ^ word) === 1 ? (mask | (1 << i)) >>> 0 : mask, 0));
  assert(words.length === 32 && pairs.length === 16, "parity inventory");
  assert(balls.every(mask => popcount(mask) === 6), "ball inventory");

  const coveredTransversals = new Uint8Array(1 << 16);
  const unions = [];
  let eligibleChoices = 0;
  for (let a = 0; a < 29; a++)
    for (let b = a + 1; b < 30; b++)
      for (let c = b + 1; c < 31; c++)
        for (let d = c + 1; d < 32; d++) {
          const mask = (balls[a] | balls[b] | balls[c] | balls[d]) >>> 0;
          unions.push(mask);
          let forced = 0, free = 0, valid = true;
          for (let i = 0; i < 16; i++) {
            const left = Boolean(mask & (1 << index.get(pairs[i][0])));
            const right = Boolean(mask & (1 << index.get(pairs[i][1])));
            if (!left && !right) { valid = false; break; }
            if (right && !left) forced |= 1 << i;
            if (left && right) free |= 1 << i;
          }
          if (!valid) continue;
          eligibleChoices++;
          for (let sub = free; ; sub = (sub - 1) & free) {
            coveredTransversals[forced | sub] = 1;
            if (sub === 0) break;
          }
        }
  assert(unions.length === 35960, "all four-center choices");
  assert(eligibleChoices === 1280, "transversal-cover choices");
  const coveredCount = coveredTransversals.reduce((sum, bit) => sum + bit, 0);
  assert(coveredCount === 6636, "covered transversals");

  const independentFour = [];
  for (let a = 0; a < 29; a++)
    for (let b = a + 1; b < 30; b++) {
      if (popcount(words[a] ^ words[b]) < 4) continue;
      for (let c = b + 1; c < 31; c++) {
        if (popcount(words[a] ^ words[c]) < 4 ||
            popcount(words[b] ^ words[c]) < 4) continue;
        for (let d = c + 1; d < 32; d++) {
          if ([a,b,c].some(i => popcount(words[d] ^ words[i]) < 4)) continue;
          independentFour.push(((1 << a) | (1 << b) | (1 << c) | (1 << d)) >>> 0);
        }
      }
    }
  assert(independentFour.length === 120, "all independent four-sets");

  // A ternary digit is 0 (neither antipode), 1 (left), or 2 (right).
  // Thus these 3^16 states are exactly all diameter-at-most-four sets.
  const powers = Array.from({length: 17}, (_, i) => 3 ** i);
  const stateCount = powers[16];
  const extendsToCover = new Uint8Array(stateCount);
  const containsIndependentFour = new Uint8Array(stateCount);
  const position = new Map();
  pairs.forEach((pair, i) => pair.forEach((word, j) =>
    position.set(index.get(word), [i, j + 1])));

  for (let transversal = 0; transversal < 65536; transversal++) {
    if (!coveredTransversals[transversal]) continue;
    let code = 0;
    for (let i = 0; i < 16; i++)
      code += powers[i] * (1 + ((transversal >>> i) & 1));
    extendsToCover[code] = 1;
  }
  // Downward closure: forgetting either choice at one antipodal pair.
  for (let i = 0; i < 16; i++) {
    const step = powers[i];
    for (let block = 0; block < stateCount; block += 3 * step)
      for (let code = block; code < block + step; code++)
        extendsToCover[code] |=
          extendsToCover[code + step] | extendsToCover[code + 2 * step];
  }

  // Mark exactly the sets containing an independent four-set.
  for (const mask of independentFour) {
    let base = 0, used = 0;
    for (let vertex = 0; vertex < 32; vertex++) if (mask & (1 << vertex)) {
      const [i, digit] = position.get(vertex);
      assert(!(used & (1 << i)), "independent block has no antipodal pair");
      base += powers[i] * digit;
      used |= 1 << i;
    }
    const free = Array.from({length: 16}, (_, i) => i)
      .filter(i => !(used & (1 << i)));
    assert(free.length === 12, "four fixed ternary positions");
    let left = [0], right = [0];
    for (const i of free.slice(0, 6))
      left = left.flatMap(offset => [offset, offset + powers[i], offset + 2 * powers[i]]);
    for (const i of free.slice(6))
      right = right.flatMap(offset => [offset, offset + powers[i], offset + 2 * powers[i]]);
    for (const a of left) for (const b of right)
      containsIndependentFour[base + a + b] = 1;
  }

  let alphaThreeCount = 0, residualCount = 0, directCoverCount = 0;
  const residualSizes = {};
  for (let code = 0; code < stateCount; code++) {
    if (containsIndependentFour[code]) continue;
    alphaThreeCount++;
    if (extendsToCover[code]) continue;
    residualCount++;
    let value = code, mask = 0, size = 0;
    for (let i = 0; i < 16; i++) {
      const digit = value % 3;
      value = (value - digit) / 3;
      if (digit) {
        mask = (mask | (1 << index.get(pairs[i][digit - 1]))) >>> 0;
        size++;
      }
    }
    residualSizes[size] = (residualSizes[size] || 0) + 1;
    const covered = unions.some(union => ((mask & union) >>> 0) === mask);
    assert(covered, "uncovered anticode: " + mask);
    directCoverCount++;
  }
  assert(alphaThreeCount === 18753617, "alpha-three anticode count");
  assert(residualCount === 960 && residualSizes[12] === 960, "residual inventory");
  assert(directCoverCount === residualCount, "every residual has four-ball cover");
  return {
    dimension: 6,
    parity_words: 32,
    antipodal_transversals: 65536,
    four_center_choices: unions.length,
    four_center_choices_covering_a_transversal: eligibleChoices,
    transversals_with_four_ball_cover: coveredCount,
    independent_four_sets: independentFour.length,
    diameter_four_sets: stateCount,
    diameter_four_sets_with_alpha_at_most_three: alphaThreeCount,
    residual_sets: residualCount,
    residual_sizes: residualSizes,
    residual_sets_with_direct_four_ball_cover: directCoverCount,
    uncovered_sets: residualCount - directCoverCount
  };
}
console.log(JSON.stringify(run(), null, 2));
