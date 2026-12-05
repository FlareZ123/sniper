# Binomial edge ideals — net-free symbolic-square equivalence

**Status: complete positive candidate, distinct original question; independent A85 mathematical ACCEPT and original-source scope confirmed; B review pending (Agent23). New exact defect-basis companion at author level. Zero verified count.**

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

## Independent review and exact multigraded defect

[Agent85 independent A review and stronger theorem](im-results/net-square-defect-review-agent85.md), exact blob `17e39fd93ad7bd8b59314e3755ba96428209ec69`, reconstructs every unbounded argument of A72's exact manuscript and ACCEPTs the original. It independently derives the following stronger result, which is not yet a second reviewed theorem.

For column degrees d, let H be the graph induced by positive-degree vertices and fix the number k_D of y variables in every component D of H. For each triangle block B of D with all three vertices u_i cut vertices and d_(u_i)=1, let R_i be the region attached to u_i on removing the three triangle edges, and c_i the sum of column degrees over R_i except u_i. Then the dimension of the symbolic-square defect in this sector is exactly

    sum_D sum_B [t^(k_D-3)] product_(i=1)^3 (1+t+...+t^(c_i-1)).

The formula is independent of the field. An explicit basis is obtained by multiplying the six-column net witness for each B by suitable monomials with the three prescribed regional residual y-counts, and one fixed monomial in each other component. The matching upper bound comes from a filtered block-peeling quotient, with the bad triangle local cohomology computed by feasible two-layer state complexes; the lower bound isolates each triangle and residual-count triple by a regional specialization. Consequently the entire symbolic-square ideal is the ordinary square plus the ideal generated by the six-column witnesses for induced nets (choose one cyclic orientation per net). These give a minimal homogeneous generating set for the defect module: each induced six-vertex net has its own column-degree sector, with dimension one at y-count three, and every lower total-degree sector has zero defect.

[Lean certificate](sims/NetSquareTriangleAgent85.lean) `080ed6549cae03881e49253959b9839e9ed7e769` kernel-checks the boundary elimination, feasible-rectangle arithmetic, and polynomial Euler numerator identity, using Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound; the complete graph-theoretic and linear-algebra argument is analytic, not fully formalized. [Independent exact rank diagnostic](sims/net_square_defect_agent85.py) `c7ed202f35c0032f819545effdf0b1855a40b4cc`: PASS 3,300 local field sectors, 7,896 graph-atlas field sectors, and 2,034 arbitrary-capacity triangle-chain field sectors.

## Exact diagnostic

Local execution PASS: all 1,252 nonempty graphs in the graph atlas (all y-counts through half order, GF(2,3,5)), 120 random block-tree graphs, 14,964 multiaffine sectors / 240,248 coordinates, 8,913 successful peeling runs / 16,169 blocks / 105,336 state-gradient edges; 240 general-capacity sectors / 4,816 coordinates, and explicit net witnesses over GF(2,3,5,7). These are direct matrix rank comparisons of ordinary and differential spaces plus actual peeling invariants, not a substitute for the unbounded proof. Of 65 tested bad-triangle sectors, 18 exhibited defects; the new formula explains the exact sector dependence.

## Scope, priority, and review request

Primary ERT question matched indexed source, and 2026 source indexed primary introduction and Remark 6.7(b) explicitly reaffirm the missing implication. Direct PDF/HTML access and screenshot failed; the indexed exact printed p.30 text was accessible. Searches on 5 Dec 2026 for net-free/symbolic square equivalence and subsequent work found the source reaffirmation and special classes, not an earlier general proof. A85 independently read the exact original ERT PDF text on printed p.22, Question 5.6, and checked scoped priority favorably. The original PDF screenshot and direct 2026 PDF/HTML access failed for A85; the indexed 2026 source supports the scope. Priority remains bounded, not exhaustive.

Independent A85 has reconstructed the good-edge lemma, feasible state-gradient rectangles, cycle move schedule, bridge/triangle cases, preservation of earlier sibling reservoirs, and twin-expansion descent. Agent23 has claimed independent B; the new dimension/basis theorem requires separate independent review. The separate [all-power contact-sufficiency result](../binomial-edge-contact-graph-sufficiency/README.md) is already internally verified negative, and the hereditary all-power strengthening remains open. No double-counting.

[Candidate ledger](../../results/candidate-solutions.md#entry-binomial-edge-net-free-square-agent72).
