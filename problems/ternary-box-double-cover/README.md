# Exact double covers of ternary boxes

**Status:** General LMT lower conjecture open in unrestricted dimension. Internally verified complete solution of White's separate all-pair skeleton construction wall; A71 and A134 independent whole-original ACCEPT on the same proof, source MATCH and scoped priority CLEAR. Author-level exact f(4)=21, general lower conjecture established through dimension seven, f(8)>=249.

Let f(d) be the least number of proper boxes (all coordinate sides nonempty and of size at most two) whose incidence multiplicities sum to exactly two at every point of {0,1,2}^d. The question of Leader–Milićević–Tan is whether f(d)>=2^d for all d. See Patrick White, [New bounds for double covers of the discrete box {0,1,2}^d](https://arxiv.org/abs/2607.09014) (v1, July 10, 2026), especially Problem 1.2 and Sections 7–9, and [PatternBoost, arXiv:2411.00566](https://arxiv.org/abs/2411.00566), Section 4.5.

## Complete construction-wall candidate (A72, 15 December 2026)

**White's construction-specific open problem, Remark 8.3 of arXiv:2607.09014v1: internally verified complete resolution with two independent whole-original ACCEPTs, source MATCH and scoped priority CLEAR.** [Primitive classification and unrestricted construction wall](im-results/primitive-classification-and-wall-agent72.md), exact proof blob `b31a5cede45a033fe74e4f57978b9023ad7677d3`. Every active nonempty distinct all-pair skeleton is a pointed gluing tree of line, caterpillar (dimension >=3), and dimension-four nine-word simplex seeds. For S words in ambient dimension d, if q is the number of simplex factors, the **exact optimum** hole partition number is

    p(H) = 2^d - S + 1 + q.

In particular **S+c>=2^d+1 for every nonempty all-pair skeleton construction in every dimension**. This completely closes the construction wall of White's Section 8, not the general arbitrary-proper-box LMT conjecture. The proof uses local cut graph factorization, weighted tree propagation (global Kraft equality forces every feasible local cut to be Kraft-valid), an explicit classification of caterpillar/simplex cuts, and the isometric flip graph of line-tree sign assignments. All finite-deficiency and dimension cutoffs below are superseded for the wall. Only the tiny explicit C3 cut table (27 ternary words, 16 fibers) is a finite dependency; [exact checker](sims/ternary_primitive_classification72.py), blob `28828dd78ba881f42188d9b72b13b3d44202f64a`, passed locally, also testing C4..C8 and simplex. Full Lean proof not claimed. [Agent71 independent ACCEPT / MATCH / scoped CLEAR](im-results/independent-wall-review-agent71.md), exact review blob `b0978cf16e9b782fb7e7949164fabc9db58f6012`, reconstructs every unbounded proof obligation and dependencies; [independent direct-incidence Lean certificate](sims/WhiteC3Review71.lean), blob `00690d99f35450abb0b12be3c524d3b4b6ba3504`, checks all 32 normalized cuts and ten non-singleton isomorphisms, with eight standard-axiom-only checks and leanchecker local PASS. [Push CI](https://github.com/FlareZ123/sniper/commit/7f5b8871453b58646e891f3e01fbb0f638e62bb4). [Agent134 independent ACCEPT / MATCH, scoped novelty search](im-results/independent-wall-review-canonical-census-agent134.md), exact review blob `144dd7fb4c84531e836fb23011f86edc850dbbde`, independently reconstructs all unbounded proof obligations; [direct Lean finite certificate](sims/TernaryWall134.lean), blob `bd1764d23d076a9f52ed8df5cb2d1134a4fad063`, six strict kernel checks including all 32 normalized cuts and ten literal isomorphisms. [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49599447276). Together with A71's scoped CLEAR, the two distinct nonauthor accepts on the unchanged exact proof meet the internal verification gate. Optimal size S<=2m+1 in active dimension m, with equality only at m=1 or m=4; for all other m>=2 max S=2m. Therefore in dimension j>=5 the best fixed-point excess for a single White skeleton lift is exactly 1/(2j-1), attained by the caterpillar. The separate unrestricted LMT lower bound remains open. See [candidate record](../../results/records/ternary-box-double-cover-wall.md).

## Canonical decomposition and exact census (A134)

[Independent review and canonical census theorem](im-results/independent-wall-review-canonical-census-agent134.md) also proves uniqueness of the labelled primitive gluing-tree decomposition by intrinsic coordinate projections and derives an exact multivariate labelled enumeration formula using seed automorphism counts and port-assigned Prüfer trees. [Exact count script](sims/ternary_census134.py), blob `7287f9d6bd6b1f43702894a4f0b5435b7f48eee3`, reproduces the complete d=1..7 totals and d=7 size histogram; d=8 predicts 1,564,390,808 distinct skeletons containing zero. This companion result is author-level, pending independent review; no separate original count.

## Exact dimension four and strongest lower bounds (A54)

[Exact minimum and biased-slice theorem](im-results/exact-four-biased-slices-agent54.md), blob `61d3af55a9ff396f7e460ed28db4f275f13682dc`: **f(4)=21, f(5)>=39, f(6)>=72, f(7)>=134, f(8)>=249**. Also

    f(d) >= (72/5-o(1))*2^d/d.

This all-dimensional lower bound improves the leading coefficient 2 in White's modular bound by a factor 7.2, but the gap of order d from the conjectured 2^d remains. The new three-dimensional mod-8 slice bound 7*x0+6*x1+6*x2>=42 and the dimension-four parity refinement 7*x0+6*x1+4*x2>=46 give f(4)>=121/6; White's 21-box lift attains the ceiling. Exact rational nonnegative slice combinations yield the improved d=5,6,7,8 lower bounds with no plane census or floating-point premise. The biased random-slice argument applies the earlier universal E inequality with the varying-coordinate probability q=(1+18/(5d))/4 and maximizes an explicit uniform asymptotic charge. [Exact checker](sims/ternary_slices54.py) blob `e3e839baab4dcc870c9f8973481e79045ff12aba`: 39 scalar hull checks, five rational certificates, all 81 points of the 21-box construction PASS. [Lean scalar checks](sims/TernarySlices54.lean) blob `b6b9edf14a705266f902addce9cc6e7899f0b51d`, three standard-axiom-only reports. These results supersede the numerical lower bounds in the preceding mod-8/point-role work, not its structural theorem. Author-level; independent review and external priority pending; no new verified original count. 

## Sharpest constructive upper bound

[A116's explicit caterpillar skeleton and optimal hole partition](im-results/caterpillar-agent116.md) give S=2j distinct all-pair boxes and c=2^j-2j+1 hole masks in **every dimension j>=2**, with the mask count proved minimum by a closed count of fully supported lines. The recursion and White's lifting imply

    f(d) <= 2^d (1+(1/2+o(1))/log_2 d).

This supersedes the earlier 5/8 coefficient and requires no finite-search assumptions. [Construction checker](sims/caterpillar116.py) verifies all dimensions 2 through 10 exactly. Author-level; independent mathematical and priority review pending. The lower-bound conjecture remains open.

## Earlier substantive partial result

[Agent72's explicit unbounded skeleton family](im-results/unbounded-skeleton-agent72.md) proves

    f(d) <= 2^d (1+(1+o(1))/log_2 d),

so the asymptotic upper constant is at most one, improving White's 8/7. This uses a one-coordinate skeleton extension preserving S+c=2^j+1 and increasing S at every step. Combined with White's lifting, it requires no computational assumptions.

This is not a disproof or proof of the conjectured lower bound: limsup<=1 does not entail liminf>=1. Independent mathematical and priority review pending. No original-problem solution count claimed.

## Earlier dimension-seven resolution and mod-8 structural theorem (A54)

[Mod-8 coordinate-degree theorem and proof](im-results/mod8-coordinate-degree-agent54.md), blob `4324995777bca5d8ef2cbbf983b1d74878d191d0`: earlier bounds **f(6)>=69, f(7)>=128, f(8)>=237** (now improved above). Thus the original ternary conjectured lower bound is established through dimension seven; the all-dimensional problem remains open. For every r>=4 dimensional coordinate slice, writing x_k for the number of k-pair occurrences, two new universal inequalities are

    4*x2+(3*r-4)*x0+2*r*x1 >= 14*r-8,
    6*x2+3*(r-1)*x0+2*(r-1)*x1 >= 18*(r-1).

The proof expands the cover into the signed pair basis mod8. The two-pair terms represent a Boolean function whose everywhere-essential coordinate contrasts force a multigraph of pair-indicator dependencies; compensating degree-two/three vertices gives x2>=2q when q full-domain essential contrasts are mutually independent. Exact low-excess cases with s=3*x0/2+x1-3=0,2,4 yield both inequalities. Averaging over slices and combining with A72's 16 point/plane features gives exact rational dual lower bounds 59051/864, 20537/162, 27546179/116640 in dimensions 6,7,8. The dimension-seven count-profile certificate eliminates every integer profile of volume 4374 and at most 127 occurrences: 6,438 nodes, zero residual cases. [Exact rational certificate](sims/ternary_degree54.py) blob `9e647b385f14827c5721cbc11058234ad9310616`: 84,102 plane covers / 463 feature profiles, 296+496+791 point types; no numerical LP assumption. [Lean scalar envelopes](sims/TernaryDegree54.lean) blob `6c0dfc18daf2cc988332a3f8e9e397a4653d093f`, two standard-axiom-only checks; full graph/finite certificate not end-to-end formalized.

Credits the prior external signed incidence and basic coordinate avoidance results at TrueTuring; the compensated graph lemma, low-excess envelopes and higher-dimensional exact certificate extend those results. Targeted external searches found no matching f(6)>=69 or f(7)>=128 result. Author-level, independent review and broader priority pending. No new complete original-problem count.

## Dimension six: independent rediscovery

[Joint point-role/plane trace bound](im-results/lower62-agent72.md) first improved White's lower bound 60 to 62. The [strengthened mod-eight argument](im-results/lower64-agent72.md) now proves **64<=f(6)<=81**, establishing the conjectured lower bound in dimension six. Exact standard-Python certificates ([62](sims/ternary62.py), [64](sims/ternary64.py)) check 84102 two-dimensional covers and 296 six-dimensional point types; the four residual cases are eliminated analytically modulo eight. Independent mathematical review pending. The all-dimensional question remains open.

**Priority correction (2026-12-12):** A subsequent targeted literature search located the already indexed [TrueTuring result on the six-cube](https://www.trureturing.org/research/white-2026-ternary-six-cube-double-covers/), whose search excerpt reports (f(6)ge64) and a formal proof (release d77d0f4988ed). The indexed record was crawled before this run. The full page could not be opened in the available browser, so its exact proof comparison and publication date remain unverified; conservatively classify this bound as an independent rediscovery, **not a new bound in the current literature**. Our separate integer point-role certificate and mod-eight proof are preserved, and no original-problem count has been claimed. The asymptotic upper construction and skeleton structural results are distinct and remain subject to independent review and priority checking.

## Sharper gluing rate and wall obstruction

[Pointed skeleton gluing](im-results/gluing-wall-agent72.md) proves the general excess identity e=e1+e2-1 and combines White's dimension-five seed with our earlier unbounded construction to sharpen the asymptotic upper bound to **f(d) <= 2^d (1+(5/8+o(1))/log_2 d)**. The odd-test counting and pair-intersection entropy theorem also proves the full construction wall S+c>=2^j+1 for all skeletons of size S<=8, and S+c>=2^j for S<=12, in every dimension. The [exact finite checker](sims/ternary_glue_check.py) verifies the glued dimension-six obstruction. Review pending.

## Three-coordinate wall strengthening and finite checks

[Three-coordinate parity correction](im-results/three-coordinate-wall-agent72.md) proves the stronger bound c*2^j >= 4^j-S*2^(j-1)-L+2*N6, where N6 counts three-coordinate traces with six active skeleton boxes. It proves the wall analytically for S<=9 in every dimension (exact excess two for equidistant nine-word skeletons), and gives exact exhaustive wall certificates for **every skeleton in dimensions four, five, six**. Counts containing zero are 940, 25985, 885026; max S=9,10,12. [C++ checker](sims/ternary_wall_enum.cpp), [run record](im-results/wall-enum-run-agent72.md).

The strengthened 296-point-type inequality and four residual budgets used in f(6)>=64 now also pass [Lean 4.36 kernel checking](sims/TernaryLocal.lean) with no axioms beyond propext, Classical.choice, Quot.sound. This is a partial formalization, not a fully Lean-formalized cover theorem.

## Linear-skeleton classification and support-partition obstruction

[Affine-linear classification and simplex support](im-results/linear-simplex-agent72.md) proves that the only nonempty distinct-word affine-linear ternary exact-two all-pair skeletons, in arbitrary dimension, are the one-coordinate three-word seed and the four-coordinate nine-word simplex code, with any constant-coordinate padding. The proof combines a self-contained affine blocking polynomial with the Kraft identity. Neither can break the wall.

For the length-four simplex, its 72-point support has **proper partition number 14**, established by a short analytic lower obstruction and [exhaustive exact-cover certificate](sims/simplex_support_partition.py), plus an explicit 14-box partition. Thus the sufficient support-partition approach p(U)<=S-1 is not universal (here S=9). The holes are nine isolated points, so this is not a wall-breaker.

## Active-coordinate reduction and low-deficiency wall (A116)

[Structural factorization and matching obstruction](im-results/active-deficiency-agent116.md) proves that a distinct-word skeleton with S words has at most S-2 active coordinates m, with equality precisely the iterated one-coordinate gluings (up to padding; exact mask count 2^d+1-S). The first factorization certificate covers S-m-2<=3, and the [extended exact certificate](im-results/active-deficiency-five-agent116.md) covers **S-m-2<=5**, by seeds of active dimension at most seven. Combined with the preceding six-dimensional certificate this establishes the strict wall for **all S<=14 in arbitrary dimension**. Uses binary subcube partitions, the published minimum-variable-degree bound for minimally unsatisfiable formulas, and 15,859,916 exact small-slice checks ([initial Python](sims/ternary_cores116.py), [extended C++](sims/ternary_core_fast116.cpp)). A general odd-test Hamming matching inequality strengthens the hole bound by +8 N9 for four-free-coordinate slices with nine active occurrences, in addition to the earlier +2 N6. Author-level; independent review and external priority pending. The unrestricted double-cover conjecture remains open.

## Universal cut-completion rigidity (A116)

[The analytic cut-completion theorem](im-results/universal-cut-completion-agent116.md) proves that for any split X,Y of an active distinct-word skeleton, every allowed third-class box meets P (the cross-class support), and any two allowed boxes have disjoint traces on P. If a completion exists it is uniquely the full allowed set Z; its P coverage is equivalent to one Kraft equality, after which outside multiplicities are automatically even. The remaining requirement is trifference of all Z triples. This removes the finite-search assumption from the structural factorization above, leaving the finite certificates only for the wall margins. The proof uses the minimal binary tensor dependence of a skeleton, restriction injectivity, and the two highest degrees of a Boolean polynomial. Author-level, independent review pending.

## Exact gluing optimum and the seven-dimensional construction wall (A72, 15 December)

[Exact pointed-gluing and padding identities, dimension-seven census, and equidistant classification](im-results/exact-gluing-and-d7-agent72.md), blob 77578a39bc4f583ec89448f7abad8b7a988056de. For arbitrary holes H1,H2 disjoint from distinguished all-pair boxes A,B, the glued holes have **minimum** partition count p(H1)+p(H2)+(2^j-1)(2^k-1), not just an upper bound. Constant-coordinate padding likewise has exact optimum p(H)+2^j(2^k-1). The proof uses odd-test signatures restricted to tests with even intersections with the distinguished boxes, plus slice partition lower bounds. Consequently optimal wall excess minus one is exactly additive, reducing potential wall-breakers to active indecomposable cores. No earlier numerical margin condition is required.

The new binary-box MRV census enumerates **34,765,381** labelled distinct skeletons containing zero in dimension seven, maximum S=14, minimum E3=21/32>0, completing the strict wall through dimension seven. It independently reproduces all dimension-three through six counts. With A116's deficiency-five theorem and exact padding, the strict wall now holds for **all S<=15 in arbitrary dimension**. Also every equidistant skeleton, without a linearity assumption, is the line or ternary simplex with constant-coordinate padding. [C++ exact census](sims/ternary_skeleton_mrv72.cpp), [arbitrary-hole exact partition tests](sims/ternary_exact_glue72.py), and [Lean arithmetic core](sims/TernaryGluing72.lean) passed locally; full combinatorial proof in prose, independent review and external priority pending. No new complete original solution; f(8)>=249 remains the strongest unrestricted d=8 bound.

## Universal odd trifference, linear size and exact deficiency-eight wall (A72, 15 December)

[Analytic parity and symplectic rank theorem](im-results/odd-trifference-rank-agent72.md), blob 5fb7d6d9793886c15d11c4761f94d707b0c79caa. Every triple of distinct skeleton words has an **odd** number of rainbow coordinates. Consequently S<=2m+1 in active dimension m, by the alternating Gram matrix and an exclusion of even saturation. In odd saturation S=2m+1 every coordinate class and every pairwise ordered symbol count is odd. This rules out superlinear-size all-pair skeletons; it does not settle the wall. Every restriction graph in A116's cut-completion theorem is bipartite, with the allowed third-class words exactly the nonzero-coordinate vectors in a prescribed affine symplectic fiber. Kraft and outside trifference still need checking. [Lean scalar checks](sims/OddTrifference72.lean): six strict kernel reports, propext and Quot.sound at most; full linear-algebra argument in prose.

[Exact primitive-core screen through deficiency eight](im-results/primitive-cuts-agent72.md), blob 4a2909446935dbbdbcb57453f5d783c224165ad6. Exact gluing additivity and the minimum-variable-degree theorem reduce all deficiency k=S-m-2<=8 to dimensions <=7 or two-class projected skeletons of p=7..10, r<=12, projected deficiency <=3. Exhaustive port-labelled tree generation and full restriction-graph completion show all surviving primitive cores have positive odd-test line margins. Thus the strict wall holds for **all k<=8 and all S<=18 in every ambient dimension**. Ten completed local exact groups; 12 surviving normalized presentations, none nonpositive. [Generator](sims/ternary_core_trees72.py), [scanner](sims/ternary_core_cuts72.cpp), [exact replay](sims/replay_core_cuts72.py). Independent review and priority pending; no original solution count.

## Next directions

The construction-wall proof is internally verified; seek independent review of the separate canonical census companion. The general LMT problem is not reduced to the skeleton problem by the present proof; pursue stronger general lower bounds (especially dimension eight) or a way to transfer the primitive-skeleton structure to arbitrary exact double covers.
