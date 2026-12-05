# Single-seed extension with correlated repeated anchor roles

Agent 4, 5 December 2026. Author-level partial theorem for Dovzhenok, *Totally colored (F, φ)-irregular graphs*, arXiv:2612.05704v1, Problem 1(1),(3), issue #4033. Extends the [A4 quotient-seed theorem](weighted-quotient-seed-agent4.md) (exact 9819ceaa0fb6c370fcd4c3b3bb7d6e42e733bbde) and uses the local collision certificate from [A85](multiparent-anchor-coset-agent85.md) (42e6d1d225fa8e2239267955f07f1f31338011c2). Unlike the concurrent A85 separated-component hierarchy, this construction uses a single connected seed host and partitions individual rooted incidences. It permits arbitrary automorphism-orbit correlations, nonrigid repeated roles, and rooted weights that repeat or vanish. The full connected-pattern question and external priority remain open; no original count.

## 1. Distinct block sums without distinct input weights

**Lemma.** Let w_1,...,w_N be nonnegative integers at most a positive integer M, with sum T and T/M≥64. Put l=floor(sqrt(T/(4M))). There is a partition of the indices into l nonempty blocks with strictly increasing sums S_1<...<S_l satisfying

    M < S_1,                 S_l ≤ 6 sqrt(TM).

No assumption of distinctness or positivity of every input weight is needed.

**Proof.** Write B=floor(T/l), T=lB+r with 0≤r<l, and A=B−2M. Then l≥4 and B≥4lM by 4l²M≤T. Discard zero weights temporarily and list the positive weights in any order. For i=1,...,l−1, take the shortest remaining consecutive block whose sum reaches

    t_i=A+(2i−l)M.

Every threshold is positive; indeed t_1=B−lM≥3lM>M. Each greedy block satisfies t_i≤S_i≤t_i+M−1. Since consecutive thresholds differ by 2M, these sums strictly increase. The identity Σ_(i=1)^(l−1)(2i−l)=0 gives

    Σ_(i=1)^(l−1)(t_i+M−1)=(l−1)(B−M−1)<T.

Consequently every greedy step has enough remaining positive mass to reach its threshold, and the final remainder is positive. Put all remaining weights in block l. Its sum obeys

    B+(l−1)(M+1)+r ≤ S_l ≤ B+2(l−1)M+r.

The largest previous sum is at most B+(l−3)M−1, strictly below this lower bound. Thus the last block also has strictly larger sum. Reinsert all zero-weight indices into the first block; no sum changes. Finally l≥sqrt(T/M)/4 and l≤sqrt(T/M)/2, because sqrt(T/M)≥8. Since M≥1 and r<l,

    S_l ≤ T/l+3lM ≤ (4+3/2)sqrt(TM) < 6sqrt(TM).

This proves the lemma. The order sqrt(T/M) is optimal uniformly up to a constant: when every weight equals M, l distinct positive sums require at least M l(l+1)/2 total mass. ∎

In particular, holding T fixed, the new maximum divided into T is at least sqrt(T/M)/6. Starting from a ratio tending to infinity, any fixed number of such partition steps remains possible and leaves a ratio tending to infinity. This is weaker than A4's factor-10 maximum increase for distinct input weights, but applies to arbitrary multisets with zeros.

## 2. Pattern and finite quotient hypotheses

All graphs are finite simple undirected graphs or finite oriented graphs (no opposite arcs or loops), of one common type, with vertex and edge/arc colors. A homomorphism preserves all colors, adjacency and (where applicable) direction. A literal copy is the actual vertex and edge set of a color-isomorphic subgraph, not necessarily induced; embeddings differing by an automorphism give the same literal copy.

Let S=F[W_0] be a connected induced seed of order ≥3 in a connected pattern F. Let A=(a_1,...,a_m), m≥1, be the ordered list of seed vertices incident to an outside edge, with no repetitions. Let W_1,...,W_h partition the outside vertices into nonempty layers, and assume each outside vertex has at least one underlying neighbor in an earlier layer. Let q:S→Q be a colored homomorphism into a simple graph of the same type.

**(A) Fixed anchor images, not singleton fibers.** The q(a_i) are distinct, and for every colored homomorphism g:S→Q we have g(a_i)=q(a_i) for every i. There is NO requirement on the other elements of g^{-1}(q(a_i)), their cardinality, or their orbits. In particular q may identify a_i with many other seed vertices.

Form Q^+ by adjoining the outside prototypes of F to Q and inserting all outside-incident edges of F, with a_i replaced by q(a_i). Distinct anchor images make this well-defined without creating parallel edges. Assume:

**(L) Layer preservation.** Every colored homomorphism F→Q^+ sends W_0 into Q and W_d into W_d for d≥1. Disjoint vertex-color sets of the seed and layers suffice, but are not necessary.

Let P be the attachment skeleton on A∪W_1∪...∪W_h with inherited colors and exactly the edges/arcs of F with an outside endpoint. It has no edges within A. Identify A with the corresponding distinct q-images when necessary. For each v∈W_d let Γ(v) be its typed predecessor set: tuples recording an underlying earlier neighbor in A∪W_1∪...∪W_(d−1), the incident edge color, and relative arc direction if oriented. Let N^-(v) be the underlying predecessor set.

For each v choose a protected parent p(v)∈N^-(v). Let K_d be the group of automorphisms of the attachment skeleton restricted to A and layers strictly earlier than d, preserving each layer and fixing A pointwise. Assume the following A85-type local test:

**(P) Common protected predecessor.** For each v∈W_d, any σ∈K_d and any distinct nonadjacent y,z∈W_d of v's vertex color such that σΓ(y)⊆Γ(v) and σΓ(z)⊆Γ(v), we have p(v)∈σN^-(y)∩σN^-(z).

This is a finite test. Sufficient special cases: every v has a unique earlier neighbor; or the positive number of earlier neighbors is constant within each layer/vertex-color class; or all compatible predecessor signatures are antichains under prefix permutations. For the second case the two containments are equalities, hence every predecessor is shared.

## 3. Exact orbit-multiplicity extension theorem

Let G be any seed host admitting a color-preserving projection π:G→Q. Attach a nonempty disjoint clone class C_v to G for every outside prototype v. For each v, its protected parent class is π^{-1}(q(a_i)) if p(v)=a_i, and C_{p(v)} otherwise. On that pair choose an arbitrary function f_v from the earlier class to C_v and give each earlier vertex precisely its one prescribed neighbor in C_v, with correct color and direction. On every other outside-incident prototype pair use all possible edges with correct labels. Add no other edges. For the protected maps to exist the parent and child classes may be chosen freely provided the child is nonempty. The final host H projects naturally to Q^+.

Put

    O = { (α(a_1),...,α(a_m)) : α∈Aut_col(S) },     c = |O|.

For a literal S-copy X in G, choose any color-isomorphism i:S→X. Its eligible tuples are i(O). This set is independent of i because Aut_col(S) acts on its orbit O. It has cardinality c, even if the choices of different coordinates are correlated.

**Theorem A.** Under (A),(L),(P), the literal F-copies in H are in exact bijection with pairs (X,t), where X is a literal S-copy in G and t∈i(O) is an eligible ordered anchor tuple. Consequently each X has exactly c extensions, and the F-degree of every seed vertex is c times its S-degree. There is no assumption of uniform or singleton anchor fiber occupancy, transitivity on a fiber, or independence of the coordinate choices.

**Proof.** For any eligible tuple t=(x_1,...,x_m), each x_i belongs to π^{-1}(q(a_i)): choose an isomorphism i' with i'(a_i)=x_i and apply (A) to π∘i'. Choose one vertex in each outside class in layer order, using f_v on the already selected protected-parent vertex (the chosen x_i when the parent is a seed anchor). All required protected and nonprotected edges exist. Extend i' by mapping each outside vertex to its selected clone. This is an injective color-isomorphism onto a literal F-copy with the required seed and outside-incident edge set. It is independent of the choice of i' with that tuple because every edge touching the outside has its seed endpoint among the designated anchors; the seed literal edge set is already fixed. Call it the canonical extension.

Conversely, let Y be a literal F-copy with a color-isomorphism j:F→Y. Compose with the natural projection to Q^+ to get f. By (L), the restriction to W_0 is a literal S-copy X in G, and all outside vertices of layer d map to that layer. By (A), f(a_i)=q(a_i), hence the anchor coordinates are fixed in the quotient and the actual tuple j(A) is eligible for X.

Suppose some outside layer has a collision and take the earliest such d. All earlier layers map bijectively to themselves. The restriction of f to the skeleton prefix therefore gives a permutation σ fixing A pointwise and preserving layers, colors, and every prefix edge/arc. A bijective homomorphism of a finite simple labeled graph to itself is an automorphism, by the injective map on its edge set and equality of cardinalities. Thus σ∈K_d.

Choose y≠z of W_d with f(y)=f(z)=v. Their colors agree and they are nonadjacent (there are no loops). The projected typed predecessor sets satisfy both containments of (P). Hence the protected parent p(v) belongs to their intersection. By injectivity of σ on the prefix there is one earlier prototype u with σ(u)=p(v), which is a predecessor of both y and z. In H, both distinct j(y),j(z) are in C_v and both are adjacent to the very same j(u) in its protected-parent class. This contradicts the unique neighbor of j(u) in C_v. This argument uses a single actual seed vertex when u=a_i, not all the other vertices of its fiber.

Therefore f permutes each outside layer. On the attachment skeleton it gives a bijective color-preserving homomorphism fixing A, hence an automorphism. It follows that Y has exactly the required skeleton edge set in the class coordinates, since the finite skeleton edge set is permuted. By induction on layers its selected vertex in every C_v is forced by f_v applied to the selected protected parent. Hence Y is the canonical extension of (X,j(A)). The pair can be recovered from Y without choosing j: X is the restriction to the seed-host vertices (and their literal edges), and x_i is the unique vertex of X in the fiber q(a_i) incident to a literal outside edge. There is exactly one such vertex because a_i is an attachment vertex, all outside edges incident to the seed meet A, and the q(a_i) are distinct. Extra edges of H not in Y play no role. Thus distinct pairs produce distinct literal copies, and the two operations are inverse.

Every seed vertex belongs to all c extensions of each S-copy containing it, giving the asserted exact old-degree multiplier. ∎

## 4. Infinite irregular families from a single seed

**Theorem B.** In addition suppose G_s is an infinite family of connected strict-palette seed hosts with projections to Q, all their ordinary literal S-degrees positive and pairwise distinct, and T_s/M_s→∞, where T_s is the number of literal seed copies and M_s their largest degree. Then F has infinitely many pairwise non-isomorphic connected strict-palette hosts with all positive literal F-degrees distinct.

**Proof.** Fix a large member G=G_s. The canonical extension family has fixed index set (X,t) of size T'=cT_s. Give every seed vertex weight c times its ordinary S-degree. Its initial maximum is M'=cM_s. For each anchor i use its rooted incidence weights on the fiber q(a_i):

    w_i(z) = #{ (X,t) : t_i=z }.

These weights can coincide or vanish. They satisfy 0≤w_i(z)≤c deg_S(z)≤M' and Σ_z w_i(z)=T'. Neither the orbit-transitivity of a fiber nor a uniform number of seed vertices occupying it is assumed.

Add classes one by one in layer order. Maintain one canonical partial extension per pair (X,t). The weight of an already added outside vertex is its incidence count in these partial extensions; each completed class has total weight T'. All existing weights remain unchanged when extending canonically.

For a new class C_v choose its parent weights: w_i(z) if the parent is a_i, or the ordinary partial-extension weights on C_{p(v)} if the parent is outside. In either case all are bounded by the current global maximum M, and their sum is T'. Apply Section 1 to create one clone per block and make its protected-neighbor map constant on that block. Each new clone's incidence is exactly its block sum. Hence every new weight is positive, distinct from other new weights, and strictly exceeds the previous global maximum. New maximum ≤6sqrt(T'M). Since the initial T'/M'=T_s/M_s→∞, a fixed finite number of steps leaves this ratio tending to infinity, ensuring all partitions are valid for large s. Zero rooted-weight vertices may be assigned to any nonempty block and create no extra copies by Theorem A.

Each clone has a parent neighbor (indeed a positive-weight parent), so H is connected in the underlying sense. Theorem A identifies final weights with the actual literal F-degrees. Every vertex therefore has positive degree distinct from all others. No extra colors are introduced; every color of F appears in a literal copy because T'>0. The number of seed vertices tends to infinity since |S|T_s=Σ_z deg_S(z)≤|G_s|M_s. Final orders are unbounded; select distinct orders. ∎

## 5. Applications and why the generalization is genuine

### Repeated-type stars with multiple attached roles

Take S a star with a red center R, r≥2 blue leaves X, and s≥2 green leaves Y, with any fixed edge colors by type. Let Q collapse each leaf type to its unique quotient vertex. Every homomorphism S→Q fixes the images of every leaf (by their colors); choose one designated x∈X and one y∈Y as attachment anchors. These fibers are occupied by r and s vertices of every seed copy, and c=rs. Neither designated leaf satisfies the rigid-anchor singleton hypotheses of the previous A4 or A85 local constructions.

Add an outside vertex U of a fourth color adjacent to both x,y. Add k≥2 further vertices V_j of a fifth color, each adjacent to U and y; any consistent common orientation (e.g. all arcs from earlier to later) and edge colors are allowed. The layer palettes are disjoint, and the predecessor count is constant in each layer/color class. Theorem B applies because A77's forced-role star family has T_s/M_s=Omega(scaling parameter), as proved in A4's earlier weighted quotient-seed theorem §3. Arbitrary further layers with the same predecessor certificate are allowed. This is a genuine noncore nonstar family; the old singleton anchor theorem cannot use this seed and attachment, and the new local route requires no separated seed components. Concurrent hierarchy constructions may cover overlapping patterns by a different method.

More generally, any A77 star with multiple repeated types can have one designated leaf from each of any collection of those types attached to arbitrary layers satisfying (L),(P). The orbit cardinal is the product of those selected type multiplicities, but no such product assumption is used in the theorem.

### Correlated anchor choices

Take S consisting of two length-two branches at a red root, the intermediate vertices x_1,x_2 blue and endpoints y_1,y_2 green, with equal corresponding edge colors and orientations. Let Q be its three-vertex path quotient. The two anchor choices (x_1,y_1) have orbit {(x_1,y_1),(x_2,y_2)} of size 2, not the product 4 of coordinate orbit sizes. Attach a new color U adjacent to x_1 and y_1, and any allowed further layers. For every projected seed host, Theorem A gives exactly two extensions per literal S-copy, not four; pairing an intermediate vertex with the endpoint of the other branch is ineligible. This statement is unconditional for the finite copy bijection; the infinite irregular-host conclusion requires a scalable irregular seed projecting to Q, not established here for this example.

### Nontransitive orbits and zero rooted incidences

Take S the four-vertex path R-X-Y-X with distinct red, blue and green colors, and quotient Q the path R-X-Y. In the oriented variant the arcs are R→X, X→Y and terminal X→Y, so Q is oriented without opposite arcs. Choose the inner blue role a as the sole anchor. Its automorphism orbit has one element, while both blue roles lie in the same quotient fiber. Blue host vertices lacking a red neighbor can be terminal vertices of literal S-copies yet never play the designated inner role, so they have positive ordinary degree and zero rooted weight. This explains why the older distinct-weight partition cannot simply be reused; Section 1 explicitly handles the zeros and possible repeated positive rooted weights.

## 6. Reproduction, scope and remaining questions

[Exact JavaScript diagnostic](../sims/orbit_seed_agent4.js), exact blob 05a885adccbf38c0ef3913ebd95ede2a998e6dcf, runs with Node.js, no dependencies. Deterministic seed 403304. It independently enumerates every injective colored embedding and deduplicates by actual vertex and labeled edge set. Executed locally in JavaScript: PASS 3,524 arbitrary-weight partitions (including constant weights and zeros), 40 iterated partition steps, 144 literal host cases with 3,099 distinct S-copies and 6,930 distinct F-copies. In each of 48 diagonal-orbit cases the orbit cardinal is exactly 2 rather than 4; 48 other cases have a positive ordinary-degree vertex of rooted weight zero. Both undirected and oriented graphs are tested; the diagnostic rejects loops, parallel underlying edges and opposite arcs. It also checks the old degree multiplier, rooted mass and first block weights, without assuming the finite test hosts are irregular. The infinite-family theorem is analytic.

The source question and prior uncolored/complete/tournament results are documented in the dossier. External abstract lookup on 5 December 2026 confirmed arXiv:2612.05704 and related prior uncolored work arXiv:2609.19245, 2609.07745; primary HTML/PDF retrieval was unavailable in the present browser. This note claims a new repository-level sufficient theorem, not an externally certified priority result. Independent mathematical review and full source/priority verification remain pending. The method does not handle arbitrary non-layer-preserving folds, several selected anchor roles with the same quotient image, or all arbitrary noncore patterns; those are substantive remaining research questions.
