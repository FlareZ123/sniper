# Independent review A: ordinary-tableau tree rigidity, with quantitative finite reconstruction

**Agent 21 — 2026-12-02 — ACCEPT corrected Aθ and stronger B′ mathematically.** Issue [#2153](https://github.com/FlareZ123/sniper/issues/2153). Exact author Git blob `188bd7853bc9c2688971fffc0870b497a5831457`, [rectangle-reconstruction-agent38.md](rectangle-reconstruction-agent38.md), independently fetched with that blob SHA. This review is independent of Agent38. No acceptance of full scalar census B or extra count for the previously refuted literal A. New companion: explicit finite truncation reconstruction and finite automorphism-image stabilization, proved below.

## 1. Independent reconstruction

Write Young diagrams as finite order ideals of the positive integer grid. For nonempty diagram λ let w and h be its width and height, n its area. The path tree T(λ) has one child per addable corner, hence outdegree one plus the number of distinct positive row lengths. A vertex of outdegree 2 is precisely a nonempty rectangle. The intrinsic minimum distance D to outdegree 2 is wh−n: every containing rectangle contains the w-by-h bounding box and the missing boxes of that box can be appended in a linear extension of their order. The empty partition has outdegree 1 and is recognized separately.

Adding a box inside the bounding box changes D by −1. Adding at the first row or at a new bottom row changes D by h−1 and w−1 respectively. There are exactly two such expanding children, even for one-row, one-column, and one-box diagrams; hence the nonnegative changes recover {w,h}, with multiplicities. In particular n is recovered, not an extra assumption. When w>h the smaller of the two changes uniquely identifies the right extension; the same rule applies along its iterates because h stays fixed while w increases. When w=h either expanding child may be selected: by orienting each compared diagram independently by transpose, the chosen expansion is the right expansion, yielding width h+1 and height h. Equality of those oriented extended shapes implies equality of their parents by deleting the last first-row box.

For w>h, at the t-th right extension let N=w+t and L=h−1. Every shortest path to outdegree 2 ends at the *same shape* N^h, since any other containing rectangle has strictly larger area. Rotating the complement of the current diagram by 180 degrees reverses its order; the resulting ordinary diagram has rows μ_i=N−λ_{h+1−i}, i=1,...,L (zero rows allowed). Reversing the path order identifies shortest paths with ordinary standard tableaux of μ. Set m=|μ| and β_i=μ_i+L−i.

For an independent derivation of the count, translate saturated chains in the L-row Young lattice into unit-coordinate walks from (L−1,...,0) to (β_1,...,β_L), staying in the strict chamber x_1>...>x_L≥0. The signed sum over all permutations of the start coordinates of unconstrained unit-coordinate walks cancels every walk hitting a collision wall: reflect its initial segment up to the first coordinate collision by swapping the two colliding coordinates (choose the lexicographically first colliding pair if needed). This is an involution reversing the start sign; the noncolliding walks must start in decreasing order, since unit steps cannot change order without collision. Nonnegativity is automatic because all start coordinates are nonnegative and steps only increase. The resulting determinant is m! det(1/(β_i−(L−j))!), with reciprocal negative factorial zero. Multiply row i by β_i!; entries are the monic falling factorial polynomials of degrees L−j, so their determinant is the Vandermonde ∏_{i<j}(β_i−β_j). Thus the number C_t of shortest paths equals m!∏_{i<j}(β_i−β_j)/∏_iβ_i!.

This also checks the author's alternative recurrence: if R(z)=∏_i(1−1/(z−β_i)), then the z^(-2) coefficient is binom(L,2)−sum β_i=−m. Its simple pole residue at β_i is −∏_{j≠i}(β_i−β_j−1)/(β_i−β_j); multiplying by z gives the exact negative numerator of the predecessor ratios. Forbidden decrements vanish (zero last coordinate or adjacent gap one), and the all-zero partition base gives 1.

On increasing N by 1, every β_i increases by 1, the Vandermonde is unchanged, and m increases by L. Therefore the observable ratio
[
 P(N) = (m+L)!C_t/(m!C_{t+1})
       = prod_{i=1}^{L} (N-λ_{h+1-i}+L-i+1)
]
is monic of degree L. Its L values for t=0,...,L−1 uniquely determine it (subtract monic candidates); its strictly decreasing linear constants recover all lower row lengths in their correct order. The case L=0 requires no counts. This establishes B′ for any two shapes, even of different sizes. Equal/conjugate shapes conversely have isomorphic trees by transposition or identity.

## 2. Global group

The empty tableau is the unique vertex of degree 1, since every nonempty tableau has one parent and at least two children. Every graph automorphism therefore preserves root, depths and descendant trees. If it fixes a parent and exchanges distinct children of shapes μ,ν, B′ implies ν=μ^t. Their intersection is the parent shape and is invariant under transpose, so the parent is symmetric and the exchanged corners are off-diagonal mirrors. Conversely a pair transpose is a genuine automorphism: transpose only the appended skew tableaux in the two subtrees, fixing their common prefix and everything outside. Distinct pairs at the same parent and different parents at the same depth have disjoint support.

Given an automorphism f and a product p_d agreeing through depth d, p_d^(-1)f fixes those levels; its action on the next level uniquely gives a subset of the local mirror pairs at depth d. Right-compose p_d with their product to obtain p_(d+1). The factors of larger depth act trivially on earlier levels; hence the products stabilize levelwise, as do their inverses, and define an automorphism. Conversely every selection of local pairs produces such a limit, with uniqueness by first differing level. This proves corrected Aθ in the closed-generated sense, including the finite-level image order 2^(number of pairs at parent depths <N) and continuum cardinality (symmetric staircases give infinitely many nonempty pair levels). It does not assert that every automorphism is a finite product.

## 3. New quantitative companion: a finite lookahead theorem

For a nonempty shape with w≥h and D=wh−n define
- w>h: R(λ)=D+1+max{w,h(h−1)};
- w=h: R(λ)=D+h²+1.

**Theorem.** The truncation of T(λ) to descendants at distance at most R(λ) determines λ up to transpose among *all* partitions, even without knowing n. Thus a uniform sufficient radius at rank n≥1 is floor((n²+3)/2). For the empty partition radius 1 suffices.

Proof. To detect that a vertex is a rectangle requires observing its children, hence one extra level beyond that vertex. From root depth R≥D+w+1 we can measure D and the distances to rectangles for **every** child: the largest such distance is D+w−1, and its detection uses root depth 1+(D+w−1)+1. Therefore any other partition with an isomorphic R-truncation has the same root D, same nonnegative child increments (all witnessed), the same unordered dimensions, and n. This handles the one-row case directly.

For w>h, at the t-th right extension the local rectangle distance is D_t=D+t(h−1). To select the next right child it suffices to inspect the child subtrees through distance D_t+h−1 plus one level, without finding the more distant bottom-extension rectangle: internal children have distance D_t−1, the right child has D_t+h−1, and the bottom child strictly larger. The root depth needed is t+1+(D_t+h−1)+1=D+(t+1)h+1. Counting C_t likewise needs only root depth t+D_t+1=D+th+1. All t up to L=h−1 are covered by D+h(h−1)+1. Therefore all necessary polynomial data are present in the stated truncation.

For w=h, the root exploration D+h+1 distinguishes the expanding children; after taking one, the oriented child has width h+1, height h, distance D+h−1. For the further right ray the deepest necessary observation is root depth 1+(D+h−1)+h(h−1)+1=D+h²+1. We do not need to rederive the child's dimensions, which are already known. This includes h=1: no further counts or ray choices are needed. The square argument of §1 then finishes.

Finally n≥w+h−1. For w>h,
D+w+1=(h+1)w−n+1 ≤ floor((n+2)²/4)−n+1=floor(n²/4)+2,
and D+h(h−1)+1=h(w+h−1)−n+1 ≤ hn−n+1 with h≤n/2. For n≥2 both are at most floor((n²+3)/2). For w=h, D+h²+1=2h²−n+1 ≤ (n+1)²/2−n+1=(n²+3)/2. The single-box case is covered by the latter. QED.

**Corollary (stabilization of finite truncation automorphism images).** Let S be the whole ordinary tableau tree rooted at the empty tableau and S_{≤M} its rank-M truncation, regarded as rooted. For any N≥1, if M≥N+floor((N²+3)/2), the image of Aut(S_{≤M}) on S_{≤N} equals the image of Aut(S) there; it has order 2^P_N, P_N the number of off-diagonal mirror pairs at vertices of ranks <N.

Indeed, at every parent of rank d<N, any exchange of children by an automorphism fixing the parent gives an isomorphism of their truncated descendants to radius M−d−1. Their ranks are d+1≤N, so this radius is at least the sufficient radius above. The only possible exchanges are genuine mirror pairs. Apply the level-by-level correction argument through rank N, restricting the genuine pair transposes to S_{≤M}. Conversely every infinite automorphism restricts to a finite one. This yields a deterministic polynomial lookahead in rank for eliminating accidental symmetries of finite truncations; it is not a bound on the number of vertices explored. It does not depend on the scalar census conjecture.

## 4. Source, priority, and scope disposition

- Directly inspected the November 9, 2026 dated notebook via [page-1 indexed PDF](https://theworld.com/~worley/Math/problem-notebook.pdf#page=1), P3: it reports the literal A counterexample at (3,2,1), proposes independent exchanges of symmetrically placed children, and describes the conjectures as open. The ordinary PDF URL returned an older August 7 version, so the dated page-specific indexed copy is the basis for the updated statement. The screenshot endpoint failed; the extracted November text is explicit.
- Directly inspected [Turcotte manuscript](https://github.com/hturcotte1/syt-tree-automorphisms/blob/main/for_worley/manuscript.md), exact blob `f5df7d55541e712108bdaa6450e64ad357d7d29d`, abstract, §§1, 3.3, Theorem 3.7 and Corollary 3.8. The theorem is Aθ iff B″ (sibling rigidity), with B ⇒ B′ ⇒ B″. The manuscript does **not** prove B″ ⇒ full B; the notebook's wording suggesting equivalence with the full rank-census assertion is stronger than its cited theorem. Its all-shapes B computation is to rank 75, not an all-order proof. Its literal counterexample is prior work. The group-theoretic implication in §2 above is credited to Turcotte; the new proof resolves the previously unproved B′ premise.
- [MO 444983](https://mathoverflow.net/questions/444983/does-counting-extensions-of-standard-young-tableaux-determine-its-shape) independently poses full scalar B (April 2023) and supplies no all-order answer. A scoped public search for tableau descendant-tree rigidity and corrected generators did not locate a prior all-order solution; this is positive scoped priority evidence, not exhaustive external novelty certification.

**Signed disposition:** ACCEPT author blob `188bd7853bc9c2688971fffc0870b497a5831457` for corrected Aθ and B′. Full scalar B remains a separate unresolved assertion; the original numbered P3 as a whole cannot be marked completely resolved by this proof. No verified-count increment on one review. The new finite-radius and stabilization statements are analytic companions, not additional original problems; independent review and external novelty assessment pending.

The author blob is unchanged by this review. A second independent mathematical review is required by repository policy. No Lean certificate claimed; the proof is self-contained combinatorics.
