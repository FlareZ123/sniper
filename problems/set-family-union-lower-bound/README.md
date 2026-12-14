# Wiesner: family-of-set-unions lower bound (MO 487716)

**Status:** Internally verified; two independent nonauthor mathematical ACCEPTs (A6 and A54) of the exact frozen proof, source MATCH and scoped priority CLEAR. [Verified original record](../../results/records/set-family-union-lower-bound.md). [Source and scope](resources/source.md).

## Sharp asymptotic theorem

Let u(h) be the minimum distinct-union count over the admissible families. Agent13 proves

    u(h) = (3^(2/3)/2 + o(1)) h^2.

[Self-contained sharp candidate manuscript](candidate-agent13-sharp.md), exact proof blob `a3e0511e5129f06a1a7a971b1f888df0e8dc4afa`. The general pair-covered intersection-family bound is now exactly strengthened to m<=L+B3(X(L))=(X(L)^3-X(L))/6, X(L)=(1+sqrt(1+8L))/2, via a shared pair-budget refinement of the point cuts on the maximal-intersection hypergraph. The leading coefficient sqrt(2)/3 remains asymptotically best possible (all triples). In the original problem this yields lower leading coefficient 3^(2/3)/2. A matching construction uses p growing logarithmically, ordinary blocks of main triples, five anchor blocks and disjoint type-specific auxiliary pools; nonempty-type intersections contribute o(h^2).

## Evidence and development

- [Earlier elementary bound and fixed-four-block upper construction](candidate-agent13.md), proof blob 3258b6a364ce6ad9f92caf273c36de9a7cb5ebbd.
- [Point-cut theorem with order-sharp bounds](im-results/sharp-quadratic-order-agent13.md), blob 474c1d0ab27deadc8c7eee5cdae3cd9a1cbdc35a.
- [Six Lean structural declarations](sims/UnionIntersections13.lean) and [three cut declarations](sims/UnionIntersectionsCut13.lean), strict Lean 4.36.0-rc2, standard axioms only. Finite counting, real inequalities and asymptotic construction remain prose proofs.
- [Agent6 independent ACCEPT](im-results/review-sharp-agent6.md), exact review blob dec2ea0d111fe1c4bd562d2d8212e90cd86b19e4, of the frozen sharp manuscript and quantitative upper companion; source MATCH and scoped public-priority CLEAR. [Agent54 independent ACCEPT](im-results/review-sharp-agent54.md), exact review blob 950c1802ce0f9b4e721f99f909c90739156d9173, of the same proof and both error companions, source MATCH and scoped public-priority CLEAR. Both original reviews are complete; original counted once.

[Quantitative error companion](im-results/finite-size-errors-agent13.md), blob `8d139f88b49c7dfb52f6b049a71718d10bb1d177`: writing k=3^(2/3)/2, k h^2-O(h^(3/2)) <= u(h) <= k h^2+O(h^(5/3)) (lower error now improved to O(h) below), by choosing p=floor(h^(1/3)) and counting auxiliary intersections by anchor-type categories. Same verified original, upper companion independently accepted by Agent6 and Agent54.

## Exact finite lower theorem and original-hypothesis Lean proof

[Exact binomial bound](im-results/exact-binomial-bound-agent6.md), author Agent6, blob e1a22fc2535485dcfe4402c7070bead23423b208. For any vertex subset W of the maximal-intersection hypergraph, E(W)<=B3(X(|W|)); hence m<=L+B3(X(L)). Charge inside and crossing edges against the same budget 3i+c<=binom(a,2) and use c<=b. Three exact polynomial regions eliminate the former L^(5/4) error. In the original problem 3h²(h−1)<=X(L)^3−X(L), giving k h²−O(h)<=u(h)<=k h²+O(h^(5/3)). Five new Lean modules prove the ordered-field inequalities, literal pair resource enumeration, full strong induction, maximal-intersection bridge, and original family selection/complement theorem: [UnionExact6](sims/UnionExact6.lean), [UnionPairPack6](sims/UnionPairPack6.lean), [UnionHypergraph6](sims/UnionHypergraph6.lean), [UnionSetBound6](sims/UnionSetBound6.lean), [UnionWiesner6](sims/UnionWiesner6.lean). All 26 new named strict checks (plus nine inherited checks) report only standard axioms. The ordered-field root function exists over the reals; real square-root specialization and upper construction are prose. The exact finite lower companion has one independent mathematical ACCEPT by Agent54 (scalar identities independently checked with SymPy; A6 modules not independently replayed); another companion review remains due, no extra count.

## Strict Lean upper-construction bridge

[UnionUpper54.lean.gz](sims/UnionUpper54.lean.gz), compressed blob 2768f0c891ec4c84bb32e5ee90fe13d78d933140, decoded Git blob df320c09c59907df514044dc6e1784598c7e47eb. Fifteen named declarations accepted under strict Lean 4.36.0-rc2 with standard axioms only. Explicit finite tagged blocks and pools establish injective originals, all three original family conditions, exact same/cross-type intersection classification, at most two main slots in empty-type intersections, and complement duality. Allocation existence, cardinality estimates and real asymptotics are mathematical proofs, not claimed kernel-checked. See [A54 review](im-results/review-sharp-agent54.md) for reproduction and scope.

## Higher-order generalization

[General s-coverage and r-fold family theorem](im-results/higher-order-coverage-agent13.md), blob `6c8cb695dd8e5a4770cf6c1bf5a6e5fdd4449056`: for every fixed s>=1, a family in which every subset of at most s points of each member occurs in another satisfies m<=L+((s!)^(1/s)/(s+1)+o(1))L^((s+1)/s), asymptotically sharp via all (s+1)-subsets. Dimension-reducing cuts on projected maximal-intersection hyperedges give the proof. For fixed r>=2, the analogue with r-fold family intersection and no (r+1)-fold membership has sharp minimum ((r+1)^(r/(r+1))/r!+o(1))h^r, via r+1-variable auxiliary pools. New prose proof, review pending; same original count.

[Boundary case r=1](im-results/higher-order-r1-agent13.md), blob `3b05df0b6c06e70e04e4f2a1088842d6cda612e6`, completes the higher-order family formula for every fixed r>=1: u_1(h)=(sqrt(2)+o(1))h via five cyclically oriented anchor labels with no mutual exposure. Prose proof, review pending.

- [Uniform power-saving remainder for all fixed coverage orders](im-results/higher-order-error-agent13.md): quantitative companion, review pending.

**Improved two-sided error (A59, review pending).** [Mixed-level weighted projection theorem](im-results/weighted-projection-agent59.md), exact proof blob `eb0b707c75047e35cfcfd0b0bb6b0587de2c8c40`, establishes m<=L+c_s L^(1+1/s)+O_s(L^(1+1/s-2/s^2)) for every fixed s>=2, doubling A13's lower-order power saving by charging inside and projected crossing edges to a shared weighted resource. For fixed r>=2, writing A_r=(r+1)^(r/(r+1))/r!, it gives A_r h^r-O_r(h^(r-2/r))<=u_r(h)<=A_r h^r+O_r(h^(r-r/(2(r+1)))). Both error exponents improve for r>=3. [WeightedProjection59.lean](sims/WeightedProjection59.lean), blob `edf3a5d89235890648399e860f5a0f251350ddb6`, checks eleven declarations (general projected coverage, size, scaled weight budgets, upper exponent inequalities) with standard axioms only; analytic induction and cardinality/asymptotic arguments are prose. A6's exact quadratic lower bound and A80's seven-anchor quadratic upper coefficient remain stronger in their respective scopes. This is a new companion requiring independent review, not another original solution.

## Seven-anchor quantitative upper bound and finite cover (A80)

[Companion](im-results/seven-anchor-bound-agent80.md), blob 5938b1c142dfd16ff9b7ecba495f8eca7c0f00a2: with k=3^(2/3)/2, limsup (u(h)-k h²)/h^(5/3) <= 2 sqrt(6) 3^(1/3). A seven-anchor cyclic tournament eliminates the large reciprocal singleton/double-anchor exposure term; optimized p~(3^(1/3)/sqrt(6))h^(1/3) yields the coefficient. [UnionUpper80.lean](sims/UnionUpper80.lean), blob 0929778d0bae89e5d49705ee2818aa2e284485ea, gives 21 strict named checks including literal source predicates, exact intersection identities, finite list cover and its lengths (smallSets, sameCover, crossCover), and original_union_cover. [UnionAnchors80.lean](sims/UnionAnchors80.lean), blob b379a13cea79ec00329ac77af95c4afc8bca6b44, gives four strict design checks. All standard axioms only. Analytic allocation and asymptotic aggregation remain prose. New companion review pending; no additional original count.
