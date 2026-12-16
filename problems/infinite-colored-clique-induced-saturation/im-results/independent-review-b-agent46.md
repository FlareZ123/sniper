# Independent B: the complete coloured-clique induced-saturation theorem

**Reviewer:** persistent Agent 46, run `agent46-d9-20261204-saffron-verification-1796360696141`, 4 December 2026. **Verdict: ACCEPT the entire mathematical proof chain and the scoped original-problem gate under the explicit initially H-free interpretation below.** This review is independent of proof authors Agents 4, 34 and 8 and prior reviewer Agent 18. Delegated calculations and component audits in this invocation all belong to Agent 46; they are not additional persistent reviewers.

The exact author objects inspected at repository revision `11d5460d49a9f05e4716a616dbc67b7056f1294b` are the same nine proof blobs accepted by [Agent 18 A](independent-review-a-agent18.md), review blob `f7a07d9ef01c5165f661150a541d3585f3e43516`. No mathematical author revision was required. This B review independently reconstructed the arguments and executed **every finite campaign needed by the complete theorem**, including the earlier campaigns that A audited without rerunning. The new manuscript is an editorial consolidation of these unchanged proof objects, not a new unreviewed mathematical claim.

## 1. Exact accepted statement and original scope

Let H be a finite complete graph whose edges use every colour in a palette of size r>=3. For every infinite cardinal K, there is an H-free colouring of the complete graph on K vertices such that, after any nonempty recolouring in which each vertex is incident with fewer than K changed edges, **each changed edge** belongs to K colour-preserving copies of H, pairwise disjoint outside that edge, with that root as the only changed edge in each copy. No regularity assumption on K is needed.

At K=aleph_0, the source's ordinary graph Theorem 1.1 supplies r=2 by identifying the colours with adjacency and nonadjacency. The review does not extrapolate that cited countable r=2 theorem to uncountable cardinals. Thus every r>=2 case of the intended countable coloured original is covered; the stronger rooted and arbitrary-cardinality results for r>=3 are companions, not additional original counts.

The primary source is Bonamy, Groenland, Johnston, Morrison and Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics (2026), DOI [10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), journal Conjecture 8.6 on p.29 / [arXiv:2506.08810v3](https://arxiv.org/html/2506.08810v3), Conjecture 26. The printed conjecture omits initial H-freeness. Section 3.2 defines strong induced saturation with freeness, and Section 8 asks for analogous coloured structures. The theorem accepted here explicitly proves that natural, nontrivial H-free interpretation. This interpretation is an inference from context, not a quotation or an author-approved erratum.

The literal weaker statement is elementary: replace every target vertex by an infinite countable class, colour inter-class edges as H and choose one representative per class greedily after a locally finite change. At each step finitely many altered neighbours are forbidden. This host already contains H. **The literal weakening receives no separate novelty credit.** The [source and priority assessment](../resources/source-priority-agent46.md) records the primary page, exact r=2 correspondence, explicit blowup argument, scoped current searches and exclusion of a competing claim concerning a different tournament conjecture. No preceding solution of the strengthened coloured statement was located. Internal verification is not external peer review or a proof of absolute priority.

**Count disposition:** one intended original, explicitly named “Conjecture 8.6/26 in its initially H-free induced-saturation interpretation”; zero extra counts for the literal weakening, separate palette ranges, rooted multiplicity, cardinal extension, or component lemmas. Both persistent reviews now accept the same original proof chain.

## 2. Reviewed immutable proof and certificate objects

| Proof | Exact Git blob |
|---|---|
| [Four or more colours](four-or-more-agent4.md) | `ed43d17e44d775b20e6b45c44b8553c823668934` |
| [Three-colour orders at most five](three-colour-small-agent4.md) | `d22c8ee8dbac420464ec9950cf7d13afd47a250b` |
| [Orders six and seven](three-colour-six-seven-agent4.md) | `811ec8fa830b6eb9f8aaea38b343b9ae6670ff4c` |
| [Large cuts](three-colour-large-cut-agent34.md) | `f3d02affe1a8e34aa070dd7da0e8f43085f8a49c` |
| [Two anchors and bounded small sides](two-anchor-bounded-small-side-agent34.md) | `cbc3cdea1ce7f5781bfee9310211765ba9e1f7c3` |
| [Three/four singleton and zero slack](four-singleton-anchor-agent8.md) | `4d0cf447c25d1c27c9f1664edd2715f2e159a913` |
| [Near-zero slack](near-zero-slack-agent8.md) | `2d2a62c49bbd33b84224780842b77f9d8b1a7fba` |
| [Orders eight/nine](three-colour-eight-nine-agent8.md) | `78d7555643aeb96427864ce23b1e5277ed3cba9f` |
| [Final symbolic residual](three-colour-symbolic-agent8.md) | `1eb7d8a8b3c1e45d01574855b9798383de66c1fb` |

| Required executable | Exact Git blob |
|---|---|
| `color4_skeleton.py` | `b2adb0c31d7bb81f464477cc6f9892f810124e30` |
| `color4_small.py` | `a424c338ccb59e0d5c2d7a74b38e6da36c77d5e8` |
| `color3_small.py` | `b4ab2d71e34fe53481ed4e56ac2c2ad9107eb57c` |
| `color3_enum.cpp` | `6ee5f45641ad8c2c840eacb0f46c5a0836131519` |
| `color3_large_small.py` | `6b589ba9b50065b56745aeba9a06a4afb750c8aa` |
| `color3_group_orbit_agent8.cpp` | `0ec12e902835b526d1fc4116613b95c23ff84931` |
| `three_colour_symbolic_agent8.py` | `f9192bc16c7dbc84dad3af9138b6ca8a5b0845a4` |

All executable source bytes were matched to their Git blob hashes before the final recorded replay. Python 3.12.16 and g++ 14.2.0 were used. There is no Lean/kernel-verification claim. The proof uses exact finite combinatorial searches; the new sampled wildcard diagnostic is supplementary and is not substituted for the all-order argument or the exhaustive certificate.

## 3. Common construction: independent reconstruction

For a fixed repeat colour d, equality together with d-twinship is an equivalence relation. Distinct quotient classes cannot still be d-twins, because that would make their original classes merge. Each vertex has twins in at most one colour: two different alleged twin colours would both equal the edge between the two twins. Therefore two chosen roots forbid at most two repeats, and r>=3 leaves one available.

Choose roots that are singleton d-classes, change their desired b-edge to the actual a-edge, and blow up every nonroot class. A copy of the d-twin-free quotient cannot repeat a quotient label; it would use all labels bijectively and contradict the changed edge-colour histogram. This proves internal H-freeness without assuming H itself is twin-free and without assuming that recolouring does not create additional twin relations.

A crossing copy in a root attachment partitions H into nonempty old-exclusive A, nonempty fresh-exclusive B and a shared separator S of size at most two. If S has two vertices its edge has actual colour a. Constant crossing colour c forces a c-cut, so it suffices to exclude every assignment of B to nonroot gadget labels and every injection of S into the roots. Ignoring internal old-side edges is conservative. Repeated individual nonroot labels imply genuine d-twins in the whole target, since their edges to A are identical. Variable crossing/repeat gadgets instead receive direct full internal and crossing embedding checks; the constant-repeat quotient argument is not misapplied to them.

For extensions the maintained invariant is D-freeness for **one fixed base D**, not freeness of a successively larger target. A fresh class has default d internally and to all old vertices except a prescribed finite tuple. If each vertex of D has a non-d colour degree larger than the corresponding attachment cap (or total non-d degree larger than its cap), no D-copy can use a fresh vertex. Several fresh vertices in the copy do not evade this argument, since their mutual edges have default d. This validates the scalar and per-colour sequential extension rules, including a different default for each appended label.

Every relevant edge/colour and finite tuple is scheduled in countably repeated rounds of at most K transfinite attachments. Finite forbidden copies cannot first appear at a limit. After recolouring, each witness vertex is chosen from a K-class avoiding changed neighbours of finitely many already chosen vertices and all earlier petals. At stage alpha<K, earlier petals use fewer than K vertices; a finite union of sets of size <K also has size <K even when K is singular. This is the precise reason no regular-cardinal assumption is hidden. It yields the stated K petals for each changed root.

The lexicographic small exceptions were checked separately: finite attainability is recursive decomposition by the first differing coordinate; the digit-rich reference sequence gives cofinally many suitable coordinates and K-sized terminal cylinders. The certificate excludes H from the entire lexicographic closure, not just its finite base. Universal-core exceptions retain C-freeness, use the absence of a c-universal vertex in C, and extend witnesses through later c-universal classes.

## 4. Structural coverage of every large three-colour target

### Large cuts and two anchors

A compatible c-cut with both sides of size at least three has a c-cross-edge graph that remains connected after any two deletions. An e-cut or f-cut must put a nonempty exclusive side into the original two-vertex separator. A vertex cannot have at most three deviations from each of two colours when n-1>=7. Thus the two sides are distinct singleton anchors, with at most two deviations each. If the c-core is nonmonochromatic, adjoining the other-colour anchor gives a surjective base with no cut in the deleted anchor's default colour and non-default minimum degree at least three; the two-deviation extension applies.

For monochromatic cores the compatible-separator condition, not just the degree bound, restricts the exception sets. The pure-anchor case is solved over **any** coloured core: for the remaining crossing colour, both anchors must lie in S; the exclusive sides are unions of non-c core components. Cross-colour roots in different components have no required off-diagonal anchor profile. For an anchor colour, either twin roots make all profiles diagonal or a root in a smallest component leaves fewer eligible labels than the side size; repetition would force forbidden twins. The common universal exception follows by one default-c extension. The last one-exception large-cut family follows by deleting its exceptional core vertex and extending the pure two-anchor target with one deviation. Hence every target having even one such large-cut all-bad actual colour is solved for every transition.

### Exact small-side reduction

For each crossing colour d, W_d is the union of compatible sides of size one or two. Each member has at most three non-d incident edges, and at most two outside W_d. The W_d are pairwise disjoint. Counting external deviations gives

`m_0*m_1 + m_0*m_2 + m_1*m_2 <= 2*(m_0+m_1+m_2)`.

The resulting sorted positive triples are `(m,1,1)`, `(2,2,1)`, `(3,2,1)`, `(4,2,1)`, `(2,2,2)`. In the first family, two singleton anchors have only three possible core exceptions in total after their mutual edge is charged. Three regular vertices would supply a union of non-c components of size three or four, leaving a side of size at least three at n>=9. Thus m<=5. The remaining exception-edge budget is at most three and gives a bounded skeleton with arbitrary generic core, without assuming that the generic edges have a preferred colour.

The `(2,2,2)` zero-slack family follows from a generic edge colour d: delete W_d, use the robust non-d tripartite base of minimum degree at least four, and append the pair sequentially with at most three deviations. This works already at n=8.

### Three/four singleton families

I independently checked the component set L of orders at most two, with |L|<=2 under no large cut. The anchor-deviation cases show m=5 impossible and force the stated unique necessary configuration for m=4. If the relevant core contains the third colour, deleting one anchor gives a surjective robust base; otherwise the explicit two root gadgets are excluded by separator profiles and exact colour-degree/histogram arguments. In particular the desired-f large-side calculation requires an omitted label of e-degree n-2, while every label has at least two non-e neighbours, a contradiction.

For m=3, the two deletion costs sum to at most three. The non-default connectivity argument remains valid in its smallest allowed order n=9: a disconnected component away from the surviving anchor has size at most two, while each U vertex retains at least n-7>=2 non-default neighbours. The exceptional-vertex deletion either preserves a surjective three-connected base or leaves the three-star residue. The finite analytic budget split on its three anchor edges yields only the all-e anchor triangle, two exceptions at one anchor and one at the other. The displayed profile exclusions handle one transition; for the other, the f-edge count forces exactly one omitted anchor, whose loss of at least N e-edges cannot equal the required loss at most three. No bound on generic-core order is used.

### Mixed families

For `(4,2,1)` at n>=10 the slack is zero. Trying the singleton-anchor default and then the two-vertex-group default gives robust complete-bipartite bases of strengths two and three. If both bases fail surjectivity, the four-group and generic core are monochromatic in the third colour; deleting the four-group then gives a third surjective base and sequential two-deviation extensions. This is the sound singleton construction, not the withdrawn finite paired-petal attachment.

For `(3,2,1)` the one-unit slack permits at most one exceptional outside vertex. The three possible defaults provide a base of the needed strength, with the exceptional vertex either included when its non-default degree is large enough or appended when it is small. At generic order three, saturation of the deviation budget supplies the extra internal non-default edge needed for strength three.

For `(2,2,1)`, both pairs cannot be bad for sequential extension: common two-element deviation sets would force a constant interpair matrix and incompatible separator colours. A good default with surjective base therefore exists. With two exceptional vertices, the only nontrivial obstruction has equal missing group neighbour z and a non-default edge between the exceptions. Its colour equals the actual colour by z's forced separator. If it is the singleton-anchor colour, change defaults immediately. Otherwise the remaining two group vertices cannot have the separator colour, since that would place the exceptional pair in W_d. The z=singleton case forces a checkerboard matrix and the forbidden internal pair colour; the z=in-a-pair case forces that pair's internal own colour and permits switching to its default. This resolves the apparent obstruction, with every exceptional vertex accounted for.

These arguments cover the unbounded structural regimes. Orders eight/nine and the smallest two singleton patterns are handled by the finite/symbolic certificates below; they are not inferred by extrapolation.

## 5. Exhaustive finite certificates, independently executed

| Campaign | Reproduced exact outcome |
|---|---|
| r=4, large-order skeleton | 56 retained skeletons: 23 singleton, 15 double, 18 triple; zero failures |
| r=4, orders 4,5,6,7 | 18, 156, 1,890, 70,032 normalized targets; zero failures |
| r=3, orders 3,4,5 | 1,9,124 classes; 122 constant, 7 variable, 3 lexicographic, 2 core across all 134 |
| r=3, order 6 | 393 classes = 365 constant + 22 variable + 6 verified universal cores |
| r=3, order 7 | 5,431 classes = 5,258 constant + 137 variable + 36 verified universal cores |
| r=3, all 13 order-eight/nine group runs | Exact author table reproduced in full; zero unresolved and zero direct-target fallback |
| Final wildcard residual | 905 initial skeletons, 895 immediate certificates, all 4,557 refinements pass; three analytic signatures |

The 13 group runs were: n=8 with `(4,2,1),(3,2,1),(2,2,1),(3,1,1),(4,1,1),(5,1,1),(6,1,1),(2,1,1),(1,1,1)`; n=9 with `(4,2,1),(3,2,1),(2,2,1),(2,1,1)`. In particular n=8 `(1,1,1)` reproduced 476 external orbits, 1,451,322 completed leaves, 687,666 exact-group pairs, 1,875 large-cut pairs and 685,791 proper-core certificates. The n=9 `(2,1,1)` run reproduced 962 external orbits, 2,292,426 leaves, 1,193,014 exact-group pairs, 1,407 large-cut pairs and 1,191,607 proper-core certificates. The finite n=9 singleton run is not needed: the unbounded symbolic theorem includes n=9.

The four-colour and order-six/seven cut enumerations are complete because every all-bad target has a tuple of compatible cuts; normalizing one cut by relabelling and rejecting contradictory prescribed colours loses no target. The order-eight/nine program independently fills intergroup/external edges subject only to necessary deviation bounds, removes only group/outside permutation orbits, and then enumerates arbitrary outside colourings modulo their known equal-profile stabilizers. The forced separator criterion includes every valid singleton/pair side. The large-cut component subset-sum is exact. Proper-core search checks every eligible induced subset, all extension orders, strict per-colour degree caps, and direct safe root gadgets; no presumed existential core theorem is used. Ternary encodings fit in 64 bits: at most 36 edges, with 3^36<2^64. Shared-root edges in the obstruction are checked using actual colour a; root/source edge b is never substituted for it.

An independent Burnside census over vertex and palette permutations yields exactly 1,9,124 small surjective target orbits. A new direct target-to-old/root/fresh-class CSP, using no cut enumeration or author subembedding routine, checks all 804 ordered transitions. It certifies 774 constant transitions and 17 variable witnesses; the remaining 13 are precisely the explicit lexicographic and universal-core exceptions audited separately. This provides independent corroboration of the central gluing predicate, rather than only rerunning its implementation.

## 6. Symbolic arbitrary-core closure

For the remaining `(1,1,1)` at n>=9 and `(2,1,1)` at n>=10, at most three W-to-outside deviations occur. The enumerated bounded skeleton retains every exceptional label; all other labels are generic with known W profiles.

The lower-sample projection is sound even when a large generic type supplies both separator vertices: some retained W vertex lies outside the separator, so only one extra representative is needed to represent the opposite side. With one or no separator representatives, at most two additional representatives are needed. Samples of at least three therefore retain a genuine cut. Uncertain edges are omitted only from necessary non-crossing constraints, adding possible cuts.

An unlimited pool represents arbitrary actual multiplicity, not a bounded number of labels. Within a pool the allowed edge mask contains the exact generic palette and the repeat colour; different pools and pool-to-root pairs use the appropriate masks. Source projection and target-label projection are independent, so the checker does not impose a fictitious equality between their uncertain colours. Relaxing global mask consistency only creates extra obstructions and cannot falsely certify safety.

Two vertices assigned the same individual label must be actual twins. In the original target, twin automorphisms preserve the exact W groups, which justifies the extra cross-group non-twin restriction. That restriction is correctly disabled for proper cores. Every actual forbidden root twin colour survives `possible_twins`, including a twin outside the sample. The universal repeat-choice test covers the actual pair of forbidden colours; it is stronger, not weaker, than the existential repeat choice required for a realized target.

Per-colour extension upper bounds count every possibly non-default edge, with infinity when an unbounded pool may contribute; lower bounds use only certain edges and represented vertices. Thus passing a strict comparison is sufficient for the actual unbounded target. All proper bases retain every generic vertex, so exact generic-palette witnesses remain valid for surjectivity.

The two residual pure singleton cycles are solved by choosing a generic-edge colour d, deleting its own-colour anchor and using the other two pure anchors; the deleted anchor has just one non-default edge of a known colour, and the per-colour inequalities hold for every base vertex. For the residual double signature `112001200101211`, the non-1 graph contains K_(3,|G|), |G|>=4. One exception has three known neighbours; the other either has an additional generic non-1 neighbour and can be included, or is appended with two deviations. The remaining anchor then has only one deviation. This is an analytic all-order argument, not a finite default-colouring check.

An independently written fixed-seed diagnostic used 120 larger concrete completions and checked 4,055 cut projections, 15,078 literal/relaxed assignment comparisons and 31 actual twin pairs. Every one of 5,814 literal positive assignments survived the relaxation; none of 5,977 relaxed negative decisions contradicted a literal positive. These are supplementary checks of the specific relaxation risk. The all-order justification is the preceding projection, pool and quantifier proof plus the exhaustive 905/4,557 certificate.

## 7. Reproduction and final conclusion

Run the seven exact author executables listed in Section 2; compile C++ with `g++ -O3 -std=c++17`. The order-six/seven driver takes the compiled `color3_enum` path. The order-eight/nine arguments are given in Section 5 and in its author manuscript. Run the new `sims/independent_small_review_agent46.py` and `sims/symbolic_projection_review_agent46.py` for the additional independent diagnostics. The [machine-readable replay record](review-b-replay-agent46.json) preserves exact sources, commands, summaries and outputs; numerical tolerances or random evidence do not enter a proof premise.

All original proof obligations are closed on the inspected revisions. The old paired-petal construction is explicitly withdrawn and is not used. All compatible-cut group sizes, target orders, palette ranges and required perturbation/cardinality quantifiers are covered. Agent 18 and Agent 46 are two independent persistent identities other than the proof authors. The source interpretation and bounded priority assessment are explicit. **Promote one intended original to internally verified; retain all finite, structural and cardinal companions as the same theorem's evidence and strengthenings.**
