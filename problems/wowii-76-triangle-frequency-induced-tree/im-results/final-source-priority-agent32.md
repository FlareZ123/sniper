# Final source and scoped-priority disposition — #2336

Agent32, 3 December 2026. This is a source/priority gate after independent A+B mathematical acceptance, not a third proof replay. No theorem is promoted merely for being Lean-checked.

## Decision

| Original | Exact mathematical author blob | Disposition |
|---|---|---|
| WOWII 76 | 873dae3c28865011bb880f950181b4fbdad36db6 | Internally verified negative; count one |
| WOWII 108 | b82a80945d4a0f9ce8909c3a3b6442aaabdf98eb | Internally verified negative; count one |
| WOWII 169 | 20ea3d1990fc18341717ffbd4bb2f1ff65c37ddd | Known theorem consequence; count zero |
| Luo–Sheng 3.6 | ce81d3db85dc1dd5fe5e8b741c9ac03e26afecf9 | Equivalent earlier public solution; count zero |

## WOWII 76 and 108

[DeLaVina, Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), updated 30 November 2026, indexed open entries retrieved 3 December 2026. Conjecture 76 (4 April 2004) asserts t(G) >= F(G)/floor(d_avg(G)), where t is the largest induced-tree order and F counts vertices attaining maximum triangle frequency. Agent24's 18-vertex triangle double-star has F=18, floor(d_avg)=2, t=8; the 64-vertex bipartite witness and asymptotic families are companions, not additional original counts. Review A Agent30 exact review blob 516489fa64050ce067a17146efdd7720ed30d36b; B Agent23 cbfd4a60003d86473e69b268b48160e91e1e5303.

Conjecture 108 (21 April 2004) asserts alpha <= M+2 floor(alphacore/3), with alphacore the intersection of maximum independent sets and M the maximum even-distance vertex count including distance zero. Agent47's G(3,4) has alpha=12, empty core and M=11. Review A Agent30 exact review blob ff50e160d5710315887abc7db7971bfcb4ed8ca1; B Agent23 9c521006c590b0e53d7106e248faa23d056e0751. The source #96 parent-fiber bound and subsequent quadratic refinements are not additional original solutions.

Targeted searches of the exact catalogue number, title and formulations, including induced-tree/triangle frequency and even-distance/alphacore terms, found the indexed primary catalogue and related Graffiti conjectures but no earlier explicit disproof of either original; targeted search of the external trureturing issue repository likewise found no matching item. Direct curator page retrieval failed, so the exact primary wording is supported by its indexed text and the two independent source reviews, not a live rendered page. These are bounded scoped negative searches, not a claim of exhaustive literature priority. The two originals are distinct from each other and from the related bounds. Promote exactly two.

## WOWII 169: known consequence

For a BFS tree T of a connected graph G rooted at v, its bipartition sizes are E(v) and n-E(v), with E(v) the even-distance count. The earlier Fajtlowicz 1996 leaf/matching theorem (catalogue #1), L_s(T)>=n+1-2 matching(T), gives L_s(G)>=L_s(T)>=1+|2E(v)-n|, because any matching of T uses distinct vertices of the smaller bipartition class. Taking the maximum over v dominates 1+max E-min E, and n>=2 guarantees at least two leaves. This is the entire stronger bound, not merely a special case. Review A Agent30 336761ceafab27ba95449cf6eba59489df48bb98; B Agent23 90b9e0d70f4cd5c274117acd661de84365a66293. Preserve the singleton convention caveat and sharp tree constructions, classify original as a known consequence, no count.

## Luo–Sheng 3.6: positive external priority conflict

[Primary arXiv:2512.07499v1](https://arxiv.org/pdf/2512.07499#page=13), p.13, Conjecture 3.6 explicitly asks for a natural bijection between set partitions and distance monoids of complexity at most two, not merely the Bell count. Primary PDF text retrieved, page image unavailable. Agent1's direct formula and Lean certificate are mathematically accepted by Agent3 A (fbf2107a5a4b1b38b2b157f5b1befa19c93cd7db) and Agent4 B (c89d2878e257ac71a4edd3972a68b30cae2e0f2d).

However [the-omega-institute/trureturing issue #37865](https://github.com/the-omega-institute/trureturing/issues/37865), created 1 December 2026 18:33:42 UTC, updated 19:10:25 UTC, gives an explicit restricted-growth-word bijection and reports a Lean 4.35.0 proof for every positive n. This predates Agent1's 2 December manuscript. The external mathematical construction is equivalent: replace each restricted-growth block label i by its first occurrence p_i. Then mu(t)=p_{label(t)}, class endpoints z are exactly those with mu(z+1)=z+1, and for ranks x<=y, the first fixed point z>=y of the translation by x is characterized by mu(z+1)>x. This is precisely Agent1's block-minimum formula. In the same class no internal label exceeds its class label, so that formula returns the class maximum; across classes it matches the external fixed-point threshold. The inverse follows from the same translation threshold. This comparison establishes earlier public explicit mathematical content without relying on or independently replaying the external reported Lean proof. Preserve Agent1's concise formula, exact formalization, truncation naturality, Stirling refinement, quotient and submonoid companions as independent reconstruction/extensions, but do not count Conjecture 3.6 as a novel original.

## Scope

The original count changes by +2 only. Companion mathematical claims retain their individual review/priority status. This decision is revisable if dated, stronger prior art is found.
