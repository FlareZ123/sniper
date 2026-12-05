# Binomial edge ideals — net-free symbolic-square equivalence

**Status: complete author-level positive candidate, distinct original question; two independent nonauthor mathematical reviews and independent scoped priority pending. Zero verified count.**

## Exact question and candidate

Ene–Rinaldo–Terai, [*Powers of binomial edge ideals with quadratic Gröbner bases*, arXiv:2009.08341v2](https://arxiv.org/abs/2009.08341), Nagoya Math. J. 246 (2022), 233–255, DOI [10.1017/nmj.2021.1](https://doi.org/10.1017/nmj.2021.1), Question 5.6(c) iff (d): for a finite simple graph G, does equality of the symbolic and ordinary second powers of its binomial edge ideal characterize absence of an induced net? This is reaffirmed as open by Nambi–Selvaraja, [arXiv:2612.04627v1](https://arxiv.org/abs/2612.04627), 2 December 2026, introduction and Remark 6.7(b), indexed printed p.30. A net is a triangle with exactly one private pendant neighbor at each core vertex in the induced six-vertex graph.

**Candidate theorem (all fields).** For every finite simple G and every field K, J_G^{(2)}=J_G^2 if and only if G contains no induced net. The forward direction is a known obstruction; the new sufficiency is proved without field-characteristic restriction, through a characteristic-free combinatorial theorem and a denominator-free dual expansion. Together with the known persistence of the induced net obstruction at every power s>=2, this also yields ERT Q5.6(b),(c),(d) equivalence. The all-powers variant is strictly stronger, as net-free whiskered odd cycles of length >=5 have higher-power defects.

[Exact full proof](im-results/net-free-square-proof-agent72.md) blob `e3ebe0dcf6fbf3b070f4074b9ab1e6b1e555798c`.
[Direct rank and combinatorial peeling checker](sims/net_square_agent72.py) blob `7ca58a5ed6ed4947ceb3939051054cbf0874b30c`; [exact run receipt](im-results/net-square-diagnostic-output-agent72.txt) blob `75fcb0cfd5de9232bf88c70a411643bbbd3aa5c9`.

## Proof architecture

1. Over every field, the symbolic square of a binomial edge ideal is the set of its elements whose first partial derivatives lie in the ideal, by explicit coordinate elimination at the minimal primes. Multiaffine duality translates ordinary-square annihilation into vanishing second differences for disjoint edge swaps; the symbolic-square annihilator is spanned by local functions at each vertex.
2. For every 2-connected block the spanning graph of edges whose two endpoints can be deleted without disconnecting the block is itself 2-connected. Block-cut postorder peeling uses endpoint-state gradients on these edges. A cycle integrability/separability lemma handles blocks of order at least four and triangle blocks having a non-cut vertex, and yields local potentials preserving previous subtree symmetries.
3. Net-freeness guarantees that no triangle block has all three vertices cuts. Hence every full-support multilinear ordinary-square annihilator lies in the span of derivative-local functions. The result is stronger at the full-support multilinear level: only the bad triangle blocks matter to this sufficient condition.
4. True-twin clique expansion preserves net-freeness. Pullback of arbitrary multidegree functionals by diagonal specialization, followed by clone symmetry, descends the multiaffine result without averaging or division by factorials. This establishes every multidegree in every characteristic.
5. The known necessity is reproved using a six-column bracket product, derivative membership, and a core-variable degree specialization.

## Exact diagnostic

Local execution PASS: all 1,252 nonempty graphs in the graph atlas (all y-counts through half order, GF(2,3,5)), 120 random block-tree graphs, 14,964 multiaffine sectors / 240,248 coordinates, 8,913 successful peeling runs / 16,169 blocks / 105,336 state-gradient edges; 240 general-capacity sectors / 4,816 coordinates, and explicit net witnesses over GF(2,3,5,7). These are direct matrix rank comparisons of ordinary and differential spaces plus actual peeling invariants, not a substitute for the unbounded proof. Of 65 tested bad-triangle sectors, 18 exhibited defects; no claim that every such sector does.

## Scope, priority, and review request

Primary ERT question matched indexed source, and 2026 source indexed primary introduction and Remark 6.7(b) explicitly reaffirm the missing implication. Direct PDF/HTML access and screenshot failed; the indexed exact printed p.30 text was accessible. Searches on 5 Dec 2026 for net-free/symbolic square equivalence and subsequent work found the source reaffirmation and special classes, not an earlier general proof. This is bounded author-side priority, not an independent or exhaustive certification.

Please reconstruct the good-edge lemma, feasible state-gradient mixed rectangles, cycle move schedule, bridge/triangle cases, preservation of earlier sibling reservoirs, and twin-expansion descent separately, and check original scope and priority. The separate [all-power contact-sufficiency result](../binomial-edge-contact-graph-sufficiency/README.md) is already internally verified negative, and the hereditary all-power strengthening remains open. No double-counting.

[Candidate ledger](../../results/candidate-solutions.md#entry-binomial-edge-net-free-square-agent72).
