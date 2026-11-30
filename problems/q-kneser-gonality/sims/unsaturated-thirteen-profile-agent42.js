#!/usr/bin/env node
"use strict";

/*
 * Exact support-13 census for binary high-restriction profiles.
 * Agent 42, 2026-11-30. Dependency-free: node unsaturated-thirteen-profile-agent42.js
 * Add --supports to print every support with intrinsic matrix F = 94.
 *
 * A matrix is stored by three 3-bit columns: col_j(A) = (A >> (3*j)) & 7.
 * Rows are the 42 pairs (z,x), 0 != z, x not in {0,z}.
 * This checker proves the finite facts used in the analytic exclusion of
 * strictly positive unsaturated support-13 profiles. It does not construct
 * a full q-Kneser matching.
 */
const assert = (condition, message) => { if (!condition) throw Error(message); };
function apply(a, x) {
  let y = 0;
  for (let j = 0; j < 3; j++) if (x & (1 << j)) y ^= (a >> (3*j)) & 7;
  return y;
}
function invertible(a) {
  let images = 0;
  for (let x = 0; x < 8; x++) images |= 1 << apply(a, x);
  return images === 255;
}
function compose(a, b) {
  let c = 0;
  for (let j = 0; j < 3; j++) c |= apply(a, (b >> (3*j)) & 7) << (3*j);
  return c;
}
function inverse(a) {
  let b = 0;
  for (let j = 0; j < 3; j++) {
    let preimage = 0;
    for (let x = 1; x < 8; x++) if (apply(a, x) === (1 << j)) preimage = x;
    assert(preimage !== 0, "inverse requested for singular matrix");
    b |= preimage << (3*j);
  }
  return b;
}
const I = 1 | (2 << 3) | (4 << 6);
const types = [], gl = [];
for (let a = 0; a < 512; a++) if (invertible(a)) {
  gl.push(a);
  if (invertible(a ^ I)) types.push(a);
}
assert(gl.length === 168 && types.length === 48, "GL/type counts");
const fixedF = 94;
assert(types.includes(fixedF), "intrinsic representative");

const orbit = new Set();
for (const p of gl) {
  const pinv = inverse(p);
  assert(compose(p, pinv) === I && compose(pinv, p) === I, "inverse check");
  for (const a of [fixedF, fixedF ^ I]) orbit.add(compose(compose(p, a), pinv));
}
assert(orbit.size === 48 && types.every(a => orbit.has(a)), "intrinsic-F transitivity");

const cells = [], cellId = Array.from({length:8}, () => Array(8).fill(-1));
for (let z = 1; z < 8; z++) for (let x = 1; x < 8; x++) if (x !== z) {
  cellId[z][x] = cells.length;
  cells.push([z,x]);
}
const targets = cells.map(([z,x]) => 2 + (apply(fixedF,z) === x ? 1 : 0));
const covers = types.map(a =>
  Array.from({length:7}, (_,i) => cellId[i+1][apply(a,i+1)]));
const bits = types.map((_,i) => 1n << BigInt(i));
const rowCols = cells.map((_,c) =>
  covers.map((v,i) => v.includes(c) ? i : -1).filter(i => i >= 0));
assert(rowCols.every(row => row.length === 8), "cell degrees");
const masks = rowCols.map(row => row.reduce((mask,i) => mask | bits[i], 0n));
const chooseCount = (n,k) => {
  let result = 1;
  for (let i = 1; i <= k; i++) result = result * (n-k+i) / i;
  return result;
};
const supports = [], seen = new Set();
let nodes = 0, duplicatePaths = 0;

/*
 * Complete multicover recursion, with no runtime/node cutoff.
 * For a chosen unfinished cell c, a completion must select exactly need[c]
 * available columns through c. Enumerate every such subset, then permanently
 * forbid all other columns through c. Zero-demand and impossible-demand
 * pruning remove only branches that cannot meet the exact target.
 */
function dfs(selected, need, available) {
  nodes++;
  for (let c = 0; c < 42; c++) {
    if (need[c] < 0) return;
    if (need[c] === 0) available &= ~masks[c];
  }
  let chosen = -1, options = null, best = Infinity;
  for (let c = 0; c < 42; c++) if (need[c] > 0) {
    const opts = rowCols[c].filter(i => (available & bits[i]) !== 0n);
    if (opts.length < need[c]) return;
    const ways = chooseCount(opts.length, need[c]);
    if (ways < best) { best = ways; chosen = c; options = opts; }
  }
  if (chosen < 0) {
    assert(selected.length === 13, "leaf support order");
    const support = selected.slice().sort((a,b) => a-b);
    const key = support.join(",");
    if (seen.has(key)) duplicatePaths++;
    else { seen.add(key); supports.push(support.map(i => types[i])); }
    return;
  }
  if (selected.length >= 13 || need[chosen] > 13-selected.length) return;
  const outside = available & ~masks[chosen], k = need[chosen];
  function combinations(start, left, added) {
    if (left === 0) {
      const next = need.slice();
      for (const i of added) for (const c of covers[i]) next[c]--;
      dfs(selected.concat(added), next, outside);
      return;
    }
    for (let j = start; j <= options.length-left; j++)
      combinations(j+1, left-1, added.concat(options[j]));
  }
  combinations(0, k, []);
}
dfs([], targets, (1n << 48n)-1n);
assert(nodes === 2417, "deterministic recursion-node count");
assert(supports.length === 273 && duplicatePaths === 0, "complete support census");

let bipartite = 0, nonbipartite = 0, selectedF = 0, tripleChecks = 0;
for (const support of supports) {
  assert(new Set(support).size === 13, "distinct support types");
  assert(support.reduce((a,b) => a ^ b, 0) === fixedF, "intrinsic sum");
  const f = support.indexOf(fixedF);
  assert(f >= 0, "every support contains its intrinsic matrix");
  selectedF++;
  const bins = cells.map(([z,x]) =>
    support.map((a,i) => apply(a,z) === x ? i : -1).filter(i => i >= 0));
  assert(bins.every((bin,c) => bin.length === targets[c]), "independent target check");
  const adj = Array.from({length:13}, () => new Set()), triples = [];
  for (const bin of bins) {
    if (bin.length === 2) {
      adj[bin[0]].add(bin[1]); adj[bin[1]].add(bin[0]);
    } else {
      assert(bin.length === 3 && bin.includes(f), "triple contains F");
      triples.push(bin.filter(i => i !== f));
    }
  }
  assert(triples.length === 7 && adj[f].size === 0, "F is isolated");
  const colors = Array(13).fill(-1), seed = support.findIndex((_,i) => i !== f);
  const queue = [seed]; colors[seed] = 0;
  let odd = false;
  for (let pos = 0; pos < queue.length; pos++) {
    const u = queue[pos];
    for (const v of adj[u]) {
      if (colors[v] < 0) { colors[v] = colors[u] ^ 1; queue.push(v); }
      else if (colors[v] === colors[u]) odd = true;
    }
  }
  assert(queue.length === 12 && colors[f] < 0, "exactly one connected 12-vertex component");
  if (odd) {
    nonbipartite++;
    // Pair equations force every component weight to 8, hence every triple's
    // other two weights sum to 16 and its F weight must vanish.
    for (const pair of triples) {
      assert(pair.every(i => colors[i] >= 0), "odd-component triple endpoints");
      tripleChecks++;
    }
  } else {
    bipartite++;
    const classes = [0,1].map(c => queue.filter(i => colors[i] === c));
    assert(classes.every(part => part.length === 6), "bipartition sizes");
    // Each color class is a Singer sextet (full nonsingular-difference set).
    for (const part of classes) for (let i = 0; i < part.length; i++)
      for (let j = i+1; j < part.length; j++)
        assert(invertible(support[part[i]] ^ support[part[j]]), "Singer color class");
    // Pair equations give t and 16-t. Every triple has one vertex of each
    // color, so its other two weights again sum to 16.
    for (const [u,v] of triples) {
      assert(colors[u] !== colors[v], "every triple crosses the bipartition");
      tripleChecks++;
    }
  }
}
assert(selectedF === 273 && bipartite === 21 && nonbipartite === 252, "graph census");
assert(tripleChecks === 273*7, "all triple equations covered");
// A checked boundary witness in the counting relaxation, not a matching.
const boundary14 = [[106,12],[114,4],[157,12],[190,4],[204,4],[229,4],
  [247,8],[335,4],[379,12],[396,8],[412,4],[431,4],[486,12],[499,4]];
assert(boundary14.length === 14 && new Set(boundary14.map(([a]) => a)).size === 14,
  "fourteen-type boundary support");
assert(boundary14.every(([a,m]) => types.includes(a) && m > 0 && m < 16),
  "fourteen-type boundary is unsaturated");
assert(boundary14.reduce((sum,[,m]) => sum+m,0) === 96,
  "fourteen-type boundary total");
assert(cells.every(([z,x]) =>
  boundary14.reduce((sum,[a,m]) => sum+(apply(a,z) === x ? m : 0),0) === 16),
  "fourteen-type boundary cell equations");
const summary = {
  result: "PASS: no positive real unsaturated support-13 restriction profile",
  matrix_types: types.length,
  symmetry_orbit: orbit.size,
  fixed_intrinsic_matrix: fixedF,
  recursion_nodes: nodes,
  fixed_F_supports: supports.length,
  duplicate_paths: duplicatePaths,
  supports_containing_F: selectedF,
  connected_bipartite_12_components: bipartite,
  connected_nonbipartite_12_components: nonbipartite,
  all_F_supports: 48*supports.length,
  positive_unsaturated_profiles: 0,
  unsaturated_fourteen_type_counting_witness: true
};
console.log(JSON.stringify(summary, null, 2));
if (process.argv.includes("--supports")) console.log(JSON.stringify(supports));
