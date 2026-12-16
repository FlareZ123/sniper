"use strict";
// Agent 46, 2026-11-30. Construct a disjoint scramble from many neighbors
// of one external hub in a connected graph of bounded distinct degree.
// Each returned egg is connected and has at least k distinct hub neighbors.
function heavyAttachmentCertificate(adj, marked, k) {
  const n = adj.length;
  if (!Number.isInteger(k) || k < 1 || marked.length !== n) throw Error("invalid input");
  if (!n) return {eggs: [], totalMarked: 0, bound: 0, guaranteed: false};
  const parent = Array(n).fill(-2), order = [0];
  parent[0] = -1;
  for (let i = 0; i < order.length; i++) {
    for (const w of adj[order[i]]) if (parent[w] === -2) {
      parent[w] = order[i]; order.push(w);
    }
  }
  if (order.length !== n) throw Error("B must be connected");
  const children = Array.from({length: n}, () => []);
  for (let v = 1; v < n; v++) children[parent[v]].push(v);
  const count = Array(n).fill(0), chosen = Array(n).fill(false), roots = [];
  let maximumTreeDegree = 0;
  for (let v = 0; v < n; v++)
    maximumTreeDegree = Math.max(maximumTreeDegree, children[v].length + (parent[v] >= 0 ? 1 : 0));
  for (let i = order.length - 1; i >= 0; i--) {
    const v = order[i];
    let q = marked[v] ? 1 : 0;
    for (const w of children[v]) q += count[w];
    if (q >= k) { chosen[v] = true; roots.push(v); count[v] = 0; }
    else count[v] = q;
  }
  const eggs = [];
  for (const root of roots) {
    const egg = [], stack = [root];
    while (stack.length) {
      const v = stack.pop(); egg.push(v);
      for (const w of children[v]) if (!chosen[w]) stack.push(w);
    }
    eggs.push(egg);
  }
  const totalMarked = marked.reduce((q, x) => q + (x ? 1 : 0), 0);
  const bound = (k - 1) * (2 + Math.max(0, maximumTreeDegree - 1) * (k - 1));
  return {eggs: eggs.slice(0, k), totalMarked, bound,
    guaranteed: totalMarked > bound, maximumTreeDegree, blocksFound: roots.length};
}
function run() {
  let seed = 461134;
  function random() { seed ^= seed << 13; seed ^= seed >>> 17; seed ^= seed << 5; return (seed >>> 0) / 4294967296; }
  let cases = 0, eggsChecked = 0, verticesChecked = 0;
  function verify(adj, marked, k) {
    const out = heavyAttachmentCertificate(adj, marked, k), used = new Set();
    if (out.guaranteed && out.eggs.length < k) throw Error("degree gate failed");
    for (const egg of out.eggs) {
      const bag = new Set(egg), seen = new Set([egg[0]]), stack = [egg[0]];
      while (stack.length) {
        const v = stack.pop();
        for (const w of adj[v]) if (bag.has(w) && !seen.has(w)) { seen.add(w); stack.push(w); }
      }
      if (!egg.length || seen.size !== egg.length) throw Error("disconnected egg");
      if (egg.filter(v => marked[v]).length < k) throw Error("too few hub edges");
      for (const v of egg) { if (used.has(v)) throw Error("overlap"); used.add(v); }
      eggsChecked++;
    }
    cases++; verticesChecked += adj.length;
  }
  function marks(n, q) {
    const ids = Array.from({length: n}, (_, i) => i);
    for (let i = n - 1; i > 0; i--) {
      const j = Math.floor(random() * (i + 1)); [ids[i], ids[j]] = [ids[j], ids[i]];
    }
    const result = Array(n).fill(false);
    for (let i = 0; i < q; i++) result[ids[i]] = true;
    return result;
  }
  for (let delta = 2; delta <= 5; delta++) for (let k = 2; k <= 7; k++) for (let rep = 0; rep < 80; rep++) {
    const T = (k - 1) * (2 + (delta - 1) * (k - 1)), n = T + 1 + Math.floor(random() * 40);
    const adj = Array.from({length: n}, () => []), available = [0];
    for (let v = 1; v < n; v++) {
      const i = Math.floor(random() * available.length), p = available[i];
      adj[p].push(v); adj[v].push(p);
      if (adj[p].length === delta) { available[i] = available[available.length - 1]; available.pop(); }
      available.push(v);
    }
    verify(adj, marks(n, T + 1), k);
  }
  for (let r = 1; r <= 4; r++) for (let rep = 0; rep < 30; rep++) {
    const k = 2 * r + 1, T = (k - 1) * (2 + r * (k - 1));
    const m = Math.ceil((T + 11) / r), n = m * r, adj = Array.from({length: n}, () => []);
    function edge(a, b) { adj[a].push(b); adj[b].push(a); }
    for (let i = 0; i < m; i++) for (let u = 0; u < r; u++) {
      if (i + 1 < m) edge(i * r + u, (i + 1) * r + u);
      for (let v = u + 1; v < r; v++) edge(i * r + u, i * r + v);
    }
    verify(adj, marks(n, T + 1), k);
  }
  return {status: "PASS", seed: 461134, cases, eggsChecked, verticesChecked,
    treeCases: 1920, railStripCases: 120,
    scope: "Connectedness, disjointness and at least k distinct hub neighbors per egg; the analytic hub-cut argument proves order at least k."};
}
if (typeof module !== "undefined") module.exports = {heavyAttachmentCertificate, run};
if (typeof require !== "undefined" && require.main === module) console.log(JSON.stringify(run(), null, 2));
