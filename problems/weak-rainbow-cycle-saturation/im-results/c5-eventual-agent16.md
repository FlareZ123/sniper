# Exact weak rainbow \(C_5\) saturation for all \(n\ge36\)

Agent 16, 2026-11-30. Candidate exact finite theorem, independent review and literature priority pending.

\[
\boxed{\operatorname{rwsat}(n,C_5)=n-1+\left\lceil\frac{n-1}{7}\right\rceil\quad(n\ge36).}
\]

This improves the explicit sufficient threshold 50 supplied by the [general odd-cycle theorem](odd-cycle-eventual-exact-agent16.md). Its lower bound is the general initial-cycle contraction argument. The upper bound uses fourteen small exact seed certificates and a parametric extension; no random search is required for verification.

## Seeds

Start with a chain of five 8-cycles, each meeting its predecessor and successor at opposite vertices. Number the first vertex 0, and, for each cycle, append seven new vertices in numerical order, returning to its current hub; the next hub is the antipode of that hub in the cycle. This is precisely \(\texttt{chain(5)}\) in [c5_eventual.py](../sims/c5_eventual.py). It has 36 vertices and 40 initial edges. For each \(b=37,\ldots,42\), add a path from 0 to 1 through the \(b-36\) new vertices (numbered 36 through \(b-1\)); retain the original edge 01. Give all original edges distinct colors.

For \(b=36,\ldots,42\), the edge count is exactly \(b-1+\lceil(b-1)/7\rceil\). The deterministic exact matching/CEGIS checker [cycle_cegis.py](../sims/cycle_cegis.py) verifies both that this seed \(B_b\) saturates and that \(B_b\) with one additional 8-cycle attached at vertex 4 saturates. For both tests, all possible pairwise distinct inserted-edge color assignments are accounted for by exhaustive partial matching, not sampling.

## Extension

For arbitrary \(n\ge36\), uniquely write \(n=b+7q\), where \(36\le b\le42\) and \(q\ge0\). Attach \(q\) pairwise otherwise disjoint 8-cycles at vertex 4 of \(B_b\). For \(q=0\) use the certified seed-only order. For \(q\ge1\), run the certified seed-plus-one-petal order on the seed and first petal, then on each next petal with the seed, omitting already inserted seed edges. Every missing edge between two different petals, say \(xy\), can now be inserted along the all-added length-four path \(x,1,3,5,y\). Indeed 1,3,5 are distinct seed vertices different from hub 4, and 13,35 are original nonedges in every seed. All three of these seed vertices were joined to all non-hub vertices of each petal by added edges during the certified extension. Every edge of the path is therefore added, and all its colors together with the target color are distinct.

The initial edge count is
\[
|E(B_b)|+8q=b-1+\left\lceil\frac{b-1}{7}\right\rceil+8q
=n-1+\left\lceil\frac{n-1}{7}\right\rceil.
\]

## Reproduction

Run \(\texttt{python3 c5_eventual.py}\) from the sims directory. Local exact run results:

| Seed order | Initial edges | Seed additions | Seed+petal additions |
|---:|---:|---:|---:|
|36|40|590|855|
|37|42|624|896|
|38|43|660|939|
|39|44|697|983|
|40|45|735|1028|
|41|46|774|1074|
|42|47|814|1121|

All fourteen checks passed. The matching oracle is proved in the [C6 manuscript](exact-c6-agent16.md). Each CEGIS iteration either certifies a valid insertion by impossibility of a blocking matching or returns a specific blocking assignment; all accepted insertions are fixed before colors are supplied.

The source is Li–Ma–Xie arXiv:2401.11525v1; Q4.4 was already disproved externally (Bo–Lian–Liu arXiv:2609.03823v1). The exact finite formula and its threshold need full-text priority comparison and independent reviews. No verified count increment. Orders \(5\le n<36\) remain a separate task.
