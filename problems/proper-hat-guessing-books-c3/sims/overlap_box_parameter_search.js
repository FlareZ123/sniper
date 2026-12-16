// Exact parameter search for one-overlap box obstructions.
// Enumerates nondecreasing support sizes 2 <= m_i <= k+3, every shared pair,
// and every intersection size t. This is a bounded search, not a global optimum proof.
function search(k, cap) {
  let best = null, vectors = 0, cases = 0;
  function consider(m, pair, t) {
    const M = m.reduce((a, b) => a * b, 1);
    const sumM = m.reduce((a, b) => a + b, 0);
    const sumProj = m.reduce((s, x) => s + M / x, 0);
    let removed = 0, restored = 0;
    if (t > 0) {
      const [r, s] = pair, denom = m[r] * m[s];
      removed = t * M / denom;
      for (let i = 0; i < k; i++)
        if (i !== r && i !== s) restored += t * M / (denom * m[i]);
    }
    const deficiency = M - removed - sumProj + restored;
    const support = sumM - t;
    const cost = M - removed + support;
    cases++;
    if (deficiency > 0 && (!best || cost < best.cost ||
        (cost === best.cost && deficiency > best.deficiency))) {
      best = { k, sizes: [...m],
        sharedPair: pair ? [pair[0] + 1, pair[1] + 1] : null,
        overlap: t, tuples: M - removed, deficiency, support, cost, baseProduct: M };
    }
  }
  function rec(m, min) {
    if (m.length === k) {
      vectors++;
      consider(m, null, 0);
      for (let i = 0; i < k; i++)
        for (let j = i + 1; j < k; j++)
          for (let t = 1; t <= Math.min(m[i], m[j]); t++) consider(m, [i, j], t);
      return;
    }
    for (let x = min; x <= cap; x++) rec([...m, x], x);
  }
  rec([], 2);
  return { k, cap, vectors, cases, best };
}
for (let k = 3; k <= 8; k++) console.log(JSON.stringify(search(k, k + 3)));
