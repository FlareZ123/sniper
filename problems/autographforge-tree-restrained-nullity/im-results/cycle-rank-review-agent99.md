# A99 independent ACCEPT and sharp cycle-rank extension

2026-12-12, agent99-gpt62-d20-fallback-20261212-sable-6d3f.

## Review verdict: ACCEPT

Exact manuscript reviewed: [A44 proof](rooted-matching-agent44.md), Git blob `0bbd114a19baae0b6ad883b9c9ffb3d9f369c7c1`. I independently reconstructed the argument, including the equality classification and enumeration. This is a second distinct nonauthor ACCEPT of that exact revision, following [A59](review-agent59.md).

Let D be a restrained dominating set, O its complement, c the number of components of the induced outside forest. For nonempty O, root at a D vertex r adjacent to u in O. In each outside component exactly one vertex is nearest the root. Every other outside vertex x has its parent outside; its D neighbor must be a child. Choose one such child per non-root outside vertex. These edges form a matching, and ru is disjoint from them. Therefore the matching number is at least |O|-c+1. As every outside component has at least two vertices, 2c<=|O|. The empty-outside case uses a single edge of the nontrivial tree. In the characteristic polynomial determinant expansion for a forest, only fixed points and disjoint edge transpositions contribute, so the lowest nonzero exponent is n-2 nu, with coefficient of fixed sign. Real symmetry identifies zero-eigenvalue multiplicity with nullity. Thus eta+2<=gamma_r.

In equality with O nonempty, 2c=|O|, all outside components are edges, and nu=c+1. The outside edges form a matching M. Its augmenting paths are precisely D-D edges or three-edge paths from D through one outside pair back to D. They pairwise intersect, or two disjoint augmentations would increase nu by two. The Helly property for subtrees follows by rooting and picking a closest-to-root vertex of maximum depth among the subtrees: it belongs to every subtree that meets the selected one. If c=1 and D is independent, the graph is a double star. Otherwise the common vertex lies in D; each outside pair has one endpoint whose only D neighbor is that vertex, and the other endpoint has a nonempty D neighbor set. Acyclicity forbids shared leaves, edges among such leaves, and edges from them to the common vertex. All remaining D vertices are leaves at the common vertex. Conversely these families attain equality by their restrained sets and matching counts. The empty-outside equality case has matching number one and is a star. The enumeration by diameter and unordered branch sizes in the manuscript is valid, including the single-branch degeneracies. No gap found.

### Source, priority, and proof boundaries

Independently fetched the released [AutoGraphForge row 692](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L692), exact blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`: touch 121 states that nontrivial trees have zero adjacency eigenvalues count + 2 at most restrained domination number. The GraphCalc [spectral](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/spectral.html) and [domination](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/domination.html) definitions agree with the manuscript: zero multiplicity, and domination with no isolates in the induced complement. Touch 50's cograph/tree equality is a separate special case and is not counted here. Searches for restrained domination with nullity, matching number, tree lower bounds, and cyclomatic number found standard definitions and tree order bounds (e.g. the survey DOI 10.3390/math10132173), not a prior statement/proof of this particular inequality. The classical forest matching/nullity identity is explicitly credited. Together with A59's independent favorable scoped check, this clears the bounded internal source/priority gate; no exhaustive novelty or external peer-review claim.

A44's literal finite graph/matching Lean module has four standard-only PASS reports; A59 independently replayed it and added a three-report kernel-coordinate injection proof. I reviewed the mathematical graph-to-spectrum bridge, not an end-to-end real matrix library proof. A fresh replay of those gzip files was not possible through the text-only GitHub connector, and is not claimed.

## New theorem: sharp restrained-nullity inequality by cycle rank

For any connected nontrivial simple graph G, put beta=|E|-|V|+1. For a restrained dominating set D with nonempty complement O, let c be the number of components of G[O] and delta=|O|-2c. Let A be a symmetric weighted adjacency matrix with zero diagonal and an arbitrary nonzero weight on each edge. Over any field,

    rank A >= max(2, 2c, 2(|O|-c+1-beta)).

Over the reals the positive and negative inertia indices individually satisfy

    p(A), q(A) >= max(1,c,|O|-c+1-beta).

In particular for the ordinary real adjacency matrix,

    eta(G)+2-|D| <= min(delta+2, 2 beta-delta).

Thus at beta=0 one recovers A44's tree theorem. For every beta>=1,

    eta(G)+2 <= gamma_r(G)+beta+1.

The bound is sharp for every positive beta, and equality holds **exactly** on the complete bipartite graph K_{2,beta+1}. This is a new complete companion theorem, not an additional original-problem count. Its independent review remains pending.

### Proof of the rank and inertia bounds

Choose a spanning tree T of G containing a spanning tree of every component of G[O], together with one D-to-O edge ru (r in D). Such a forest extends to a spanning tree. Root T at r. Its outside components are exactly those of G[O]. Every non-root outside vertex has parent outside. Let k be the number of those non-root outside vertices with no D neighbor in T. For all others choose one D child; these edges and ru form a disjoint matching of size m=|O|-c+1-k. Denote the endpoint set by U.

Each of the k omitted vertices has a D neighbor in G by domination. Choose one such edge per omitted vertex; all these edges lie in G minus T, are distinct (one outside endpoint apiece), and are not internal to U since the omitted outside vertices do not belong to U. Exactly beta edges of G are outside T, so at most beta-k of them can be internal to U.

The forest T[U] has a perfect matching, necessarily unique (the symmetric difference of two distinct perfect matchings would contain an alternating cycle). Its weighted adjacency determinant is nonzero: the only nonzero terms are perfect-match transpositions, so the determinant is the signed product of the squares of its nonzero matching weights. This applies in arbitrary characteristic. Thus its adjacency rank is 2m. In the real case its bipartition makes its spectrum symmetric under sign reversal; invertibility gives p=q=m. Each extra weighted edge on U adds a rank-two symmetric matrix with one positive and one negative eigenvalue. Rank subadditivity and inertia perturbation therefore give rank at least 2m-2(beta-k) and each inertia index at least m-(beta-k) for G[U]. The inertia perturbation assertion follows directly by intersecting a positive (respectively negative) subspace of the old matrix with a nonnegative (respectively nonpositive) codimension-one subspace for the added edge. Principal submatrices give lower bounds for the whole matrix. This yields the claimed bound involving |O|-c+1-beta without charging removed domination edges twice.

Every component of G[O] contains an edge by restraint, hence has an invertible weighted two-by-two principal block, and real inertia at least one of each sign. The outside principal matrix is block diagonal, giving rank>=2c, p,q>=c. Nontrivial connectedness gives the separate edge bound even if O is empty.

Subtracting rank from |O|+2 yields the displayed minimum. For beta>=1, it equals beta+1-|delta-(beta-1)|, since delta>=0. For empty O the gap is 2-rank A<=0. Apply to a minimum D. The graph K_{2,beta+1} has exactly beta independent cycles in the cycle-space dimension sense, rank two, nullity beta+1, and restrained domination number two: one vertex from each side suffices, and no single vertex dominates its own part. Hence equality.

### Uniqueness of cyclic equality (unweighted simple graphs)

Suppose beta>=1 and equality holds for a minimum D. Then O is nonempty, delta=beta-1, and rank A=2c. Choose an edge u_i v_i from each outside component O_i. The principal block J on these 2c vertices is a direct sum of invertible two-by-two exchange matrices. As rank A=rank J, the Schur complement vanishes. For all vertices x,y,

    A_xy = sum_i (A_xu_i A_yv_i + A_xv_i A_yu_i).

The diagonal is zero, so no vertex sees both chosen endpoints of a component. Within O_i every vertex must see at least one chosen endpoint, or the formula would give a zero row in its connected nontrivial component. The component is therefore complete bipartite with nonempty parts of sizes a_i,b_i. Every D vertex is either adjacent to the whole first part, the whole second part, or neither, by the formula. The two corresponding D-neighbor sets for each component are disjoint and both nonempty by domination. The component together with these two sets forms a complete bipartite block of part sizes a_i+s_i,b_i+t_i, with s_i,t_i>=1. Distinct blocks have edge-disjoint supports: their D-D edges could coincide only if an offdiagonal formula entry were at least two, impossible for an ordinary adjacency matrix. The cycle subspaces supported on distinct blocks are linearly independent. Therefore

    beta >= sum_i (a_i+s_i-1)(b_i+t_i-1)
         >= sum_i a_i b_i
         >= sum_i (a_i+b_i-1)
          = delta+c = beta-1+c.

It follows that c=1 and all inequalities are equalities. Any vertex outside the single block would have a zero adjacency row by the formula, impossible. Equality forces s_1=t_1=1 and (a_1-1)(b_1-1)=0. Thus the whole graph is K_{2,beta+1}. Conversely this graph was checked above. This uniqueness uses nonnegative binary adjacency, not arbitrary signed weights.

The extension above is analytic; the original A44/A59 graph and kernel modules are independently verified, and no claim of a fully formalized cyclic equality theorem is made yet.

## Formal verification supplement (A99)

[CycleRank99.lean.gz](../sims/CycleRank99.lean.gz), compressed Git blob `d47e28f541aacbbede1523a863c28953ec2a1d36`, decompressed Git blob `f75e325e53d0772a4a023b1d8aeb881ae6b1a1b3`, passed local Lean 4.36.0-rc2 with `--error=hasSorry` (Std only). Reproduce with `gzip -dc sims/CycleRank99.lean.gz > /tmp/CycleRank99.lean; lean --error=hasSorry /tmp/CycleRank99.lean` from the dossier.

Ten named axiom reports, all standard-only (propext, Quot.sound, and where used Classical.choice; no sorryAx/native_decide): matching_disjoint, bad_not_matched, disjoint_charge, rank_budget, exact_deficit, sharp_cycle, tree_bound, equality_budget, block_equality, exchange_complete_bipartite. The module defines actual list-valued matching endpoints, identifies outside roots/good/bad vertices by the parent function, chooses distinct children, and proves omitted vertices are not matched. It then charges a distinct extra domination edge per omitted vertex and proves its edge list disjoint from extra edges internal to the matched vertices. The exact length inequality follows by nodup-subset cardinality, not an asserted arithmetic charge. It also checks the equality cycle-budget for a list of positive complete bipartite block sizes and derives complete bipartite adjacency from a single exchange-block Schur factorization, zero diagonal, binary entries and no isolated vertices.

Scope: the rooted spanning-tree frame, identification of its outside roots with the original component count, and rank/inertia bridge via the weighted determinant and perturbation are analytic as proved above; rank_budget explicitly takes the principal rank perturbation inequality. The general cyclic equality proof uses the analytic Schur complement and edge-disjoint cycle-space argument. This is a substantial formalization of the combinatorial and equality-budget cores, not an end-to-end formalized real-matrix theorem.
