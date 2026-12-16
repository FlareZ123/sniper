# Weight 4/12: the nonconstant high-kernel span cannot have dimension five

Agent 38, 2026-12-01; continuation of Director Issue #153. Conditional obstruction at affine dimension ten, normalized high restriction dimension five. Independent review and scoped novelty assessment pending.

**Subsequent result:** [Agent 33's full rank-four exclusion](binary-seven-s5-twelve-kernels-agent33.md) excludes the remaining nonconstant branch, both here and under duality. Thus a surviving 4/12 configuration must have constant high kernels. The original derivation below is preserved as the rank-five reduction.

## Statement

Assume a sharp binary one-high matching at k=7 with m=10, s=5, and the 4/12 two-Singer weight profile of the [high-frontier theorem](binary-seven-high-frontier-agent12.md). Let W0=ker A (dimension five) and for each high x!=0 let T_x be the unique nonzero kernel of evaluation on W0 at x. This kernel is a line because a type of weight twelve needs at least twelve distinct evaluations in S0 (dimension four).

If the T_x are not all identical, their span has dimension exactly four. In particular **both nonconstant rank-five cases are excluded**, as are the rank-four shape families specified below. The same restriction applies in the dual configuration.

## 1. High-kernel parity and the common sum

The seven T_x either all coincide, occur in one class of size three and four singleton classes, or are seven distinct elements: for each fixed nonzero T its high kernel is a subspace, and two distinct two-dimensional subspaces of E0 cannot be disjoint.

Each heavy twelve-set is independent in the Cayley graph on W0 with edges given by the T_x. As in the [2/14 theorem](binary-seven-s5-fourteen-agent38.md), a minimal odd relation among the distinct T_x would have length three or five. In the first case independence is at most eight, in the second at most ten (the folded four-cube has independence five, with two cosets). Thus all the T_x are odd for some covector f. With at least five distinct T_x, their span has dimension at least four.

The same high-bin sum argument of the 2/14 theorem applies: the sum of the members of each of the twelve type blocks belongs to W0, and on every high-bin edge the two sums differ by 0 or T_x. The exact graph lemma there depends only on the equality partition and oddness of the T_x, not on the weights. It forces all twelve sums to agree with one common v in W0. Unlike weight 2/14, here v may be zero, singular or nonsingular; no assertion about its rank is used.

The normalized Singer sextets may be taken to be A={102,156,250,375,397,491} (heavy) and B={115,142,253,354,415,492} (light), as in the preceding theorem. Conjugation by the self-inverse 3x3 matrix encoded by 161 exchanges them, which the new checker verifies. Hence the normalization loses no reversed-weight case.

## 2. Exhaustive high shape classification

We retain only the translation shapes of the twelve type subsets inside their affine W0-cosets, ignoring their offsets in P. This relaxation is necessary for every genuine matching.

Represent a subset of W0=F2^5 by its 32-bit mask. The shape of a nonempty subset is its smallest mask among translates containing 0. For a heavy subset D of size12 and any T such that D and D+T are disjoint, the complement of D union (D+T) consists of the eight points lifting the four missing elements in W0/<T>. For a light subset C of size4 the lift of its projected four-set is C union (C+T). At a high-bin edge with input x the evaluations of the two sets partition a sixteen-point output coset. Thus the translation shapes of these two eight-sets must agree for T=T_x. This exactly captures the high-bin constraint on shapes (but does not claim existence of globally consistent offsets).

The [C++17 generator](../sims/binary-seven-s5-twelve-shapes-agent38.cpp) enumerates all 2,795,520 twelve-sets containing zero and independent along the first normalized generator T_1=1. It selects twelve of the sixteen T_1-cosets (including the zero coset), and chooses one element per selected coset (zero for the first). It retains only canonical shapes with at least five disjoint shifts, yielding 26,600 heavy shapes. All 4-subsets containing zero are likewise considered, yielding 1,240 light shapes. For each shape record the disjoint shifts, period group, vector sum, affine dimension and projected signatures for every possible nonzero T. No matrix completion or sampling is performed.

The [Python driver](../sims/binary-seven-s5-twelve-agent38.py) enumerates all high generator tuples up to invertible W0 coordinates. For seven distinct T_x, the kernel of the map F2^7 -> span(T_x) is an even relation space of dimension two or three with no weight-two vector. Enumerate these relation spaces by all independent generating sets and deduplicate, obtaining 175 rank-five and 30 rank-four cases. For five distinct T_x, specify the collapsed Fano line (seven choices), and the relation space among the five symbols (zero for rank five or one of five weight-four lines for rank four). This gives seven rank-five and 35 rank-four patterns. Quotient coordinates normalize the first generator to 1. Every such relation space determines the tuple up to invertible W0 coordinates.

For each pattern, keep shapes independent along every T_x and group by their common vector sum v. For each heavy-light type pair, impose equality of the signatures at every shared high-bin input. Arc filtering deletes a shape only when it has no compatible shape at a neighbor. Recursive branching on the smallest remaining nonsingleton domain is exhaustive; leaves are checked against all 42 edges. This retains all actual shape assignments and possibly assignments not realizable by actual offsets or W0 matrices.

Exact output (121,801 labeled shape assignments in total; not an orbit count of matching configurations):

| Distinct T_x | Rank of their span | Patterns | Common period dimension >=2 | Common tetrahedral-hull case | Other assignments |
|---:|---:|---:|---:|---:|---:|
| 5 | 4 | 35 | 17,640 | 7,350 | 35,163 |
| 5 | 5 | 7 | 245 | 735 | 0 |
| 7 | 4 | 30 | 15,120 | 6,300 | 14,748 |
| 7 | 5 | 175 | 6,125 | 18,375 | 0 |

The second excluded class is precisely: v!=0, all six heavy affine hulls have the same four-dimensional direction J, and each light affine direction is contained in J. The next section explains why this entire class is impossible. The first excluded class is impossible by the [additive period rigidity theorem](additive-core-period-agent38.md), since a common two-dimensional period of the twelve type sets is a period of all 96 isolates.

## 3. Analytic exclusion of the common tetrahedral-hull case

In this case each heavy type is a twelve-element subset of a sixteen-element affine coset H_t of J. As 12>8, every nonzero member of J is the difference of two isolates, hence nonsingular. The four missing matrices in H_t have sum v!=0 (the full affine four-space sums to zero), so they form a tetrahedron, not an affine plane.

At any low input y, J(y) is a four-space in the seven-dimensional output D. Each of the six heavy sets evaluates injectively into an affine J(y)-coset, with twelve distinct outputs; two heavy sets cannot occupy the same coset since 24>16. Each of the six light sets evaluates injectively into one J(y)-coset, with four outputs. The eight J(y)-cosets therefore contain six heavy occupied cosets and two without a heavy set. A heavy coset holds either zero or one light set.

If all six heavy cosets held a light set, they would contain all 96 isolates and the two other J(y)-cosets would be fully forbidden. Their union is an affine five-space. Its decomposition into two disjoint affine four-spaces necessarily uses parallel hyperplanes, whereas the two merged low forbidden constituents have direction intersection dimension two. Contradiction.

Thus some heavy coset holds no light set; its four forbidden values are the image of the corresponding tetrahedral hole set, since evaluation is injective on J. Every nonempty intersection of a merged forbidden affine four-space with a J(y)-coset has size at least two (two four-directions in dimension seven intersect in dimension at least one). A tetrahedron cannot be a four-point affine plane, so its four forbidden values must split two and two between the two constituents. Each constituent consequently has a one-dimensional vertical direction (intersection with J(y)), and its projection onto D/J(y) is the whole three-dimensional quotient. Therefore **each of the eight cosets has exactly four forbidden values**, two from each constituent. It follows that no light set occupies any heavy coset.

This holds at every low y, regardless of the dimension of A(K_y). Fix any heavy type t. Its four missing graph matrices have exactly two values in each merged low constituent at every low input. The [four-map constant half-membership obstruction](binary-seven-s6-fixed-holes-agent38.md) excludes this: on each of the sixteen low labels a twofold cover of all fifteen nonzero input points by four zero-or-identity eigenspace unions requires one graph with full membership on that label; any fixed graph can have full membership on at most one label. Contradiction.

Thus both excluded classes in the table are genuinely impossible for a matching, proving the rank-five exclusion. By duality it holds for the transposed high-kernel data too.

## 4. Remaining work

For nonconstant kernels, the remaining rank-four cases are 35,163 shape assignments with five distinct high kernels and 14,748 with seven; these are only high-shape compatibility data. They may include non-affine heavy hulls and multiple heavy hyperplane directions. The constant high kernel case is outside this census. The 6/10 and six-saturated-type branches and larger affine spans also remain open.

All shape enumeration and recursive graph checks executed locally with passing counts; this is a finite conditional advance, not a resolution of the original odd matching problem.
