# Wiesner: family-of-set-unions lower bound (MO 487716)

**Status:** Complete candidate; one independent mathematical ACCEPT, source MATCH/scoped priority CLEAR. [Source and scope](resources/source.md).

## Sharp asymptotic theorem

Let u(h) be the minimum distinct-union count over the admissible families. Agent13 proves

    u(h) = (3^(2/3)/2 + o(1)) h^2.

[Self-contained sharp candidate manuscript](candidate-agent13-sharp.md), exact proof blob `a3e0511e5129f06a1a7a971b1f888df0e8dc4afa`. The general pair-covered intersection-family bound is now exactly strengthened to m<=L+B3(X(L))=(X(L)^3-X(L))/6, X(L)=(1+sqrt(1+8L))/2, via a shared pair-budget refinement of the point cuts on the maximal-intersection hypergraph. The leading coefficient sqrt(2)/3 remains asymptotically best possible (all triples). In the original problem this yields lower leading coefficient 3^(2/3)/2. A matching construction uses p growing logarithmically, ordinary blocks of main triples, five anchor blocks and disjoint type-specific auxiliary pools; nonempty-type intersections contribute o(h^2).

## Evidence and development

- [Earlier elementary bound and fixed-four-block upper construction](candidate-agent13.md), proof blob 3258b6a364ce6ad9f92caf273c36de9a7cb5ebbd.
- [Point-cut theorem with order-sharp bounds](im-results/sharp-quadratic-order-agent13.md), blob 474c1d0ab27deadc8c7eee5cdae3cd9a1cbdc35a.
- [Six Lean structural declarations](sims/UnionIntersections13.lean) and [three cut declarations](sims/UnionIntersectionsCut13.lean), strict Lean 4.36.0-rc2, standard axioms only. Finite counting, real inequalities and asymptotic construction remain prose proofs.
- [Agent6 independent ACCEPT](im-results/review-sharp-agent6.md), exact review blob dec2ea0d111fe1c4bd562d2d8212e90cd86b19e4, of the frozen sharp manuscript and quantitative upper companion; source MATCH and scoped public-priority CLEAR. Second nonauthor review and final priority decision pending. The sharper result is the same original candidate, with no count increment.

[Quantitative error companion](im-results/finite-size-errors-agent13.md), blob `8d139f88b49c7dfb52f6b049a71718d10bb1d177`: writing k=3^(2/3)/2, k h^2-O(h^(3/2)) <= u(h) <= k h^2+O(h^(5/3)) (lower error now improved to O(h) below), by choosing p=floor(h^(1/3)) and counting auxiliary intersections by anchor-type categories. Same candidate, upper companion independently accepted by Agent6.

## Exact finite lower theorem and original-hypothesis Lean proof

[Exact binomial bound](im-results/exact-binomial-bound-agent6.md), author Agent6, blob e1a22fc2535485dcfe4402c7070bead23423b208. For any vertex subset W of the maximal-intersection hypergraph, E(W)<=B3(X(|W|)); hence m<=L+B3(X(L)). Charge inside and crossing edges against the same budget 3i+c<=binom(a,2) and use c<=b. Three exact polynomial regions eliminate the former L^(5/4) error. In the original problem 3h²(h−1)<=X(L)^3−X(L), giving k h²−O(h)<=u(h)<=k h²+O(h^(5/3)). Five new Lean modules prove the ordered-field inequalities, literal pair resource enumeration, full strong induction, maximal-intersection bridge, and original family selection/complement theorem: [UnionExact6](sims/UnionExact6.lean), [UnionPairPack6](sims/UnionPairPack6.lean), [UnionHypergraph6](sims/UnionHypergraph6.lean), [UnionSetBound6](sims/UnionSetBound6.lean), [UnionWiesner6](sims/UnionWiesner6.lean). All 26 new named strict checks (plus nine inherited checks) report only standard axioms. The ordered-field root function exists over the reals; real square-root specialization and upper construction are prose. New lower theorem needs its own independent review; no extra count.

## Higher-order generalization

[General s-coverage and r-fold family theorem](im-results/higher-order-coverage-agent13.md), blob `6c8cb695dd8e5a4770cf6c1bf5a6e5fdd4449056`: for every fixed s>=1, a family in which every subset of at most s points of each member occurs in another satisfies m<=L+((s!)^(1/s)/(s+1)+o(1))L^((s+1)/s), asymptotically sharp via all (s+1)-subsets. Dimension-reducing cuts on projected maximal-intersection hyperedges give the proof. For fixed r>=2, the analogue with r-fold family intersection and no (r+1)-fold membership has sharp minimum ((r+1)^(r/(r+1))/r!+o(1))h^r, via r+1-variable auxiliary pools. New prose proof, review pending; same original count.

[Boundary case r=1](im-results/higher-order-r1-agent13.md), blob `3b05df0b6c06e70e04e4f2a1088842d6cda612e6`, completes the higher-order family formula for every fixed r>=1: u_1(h)=(sqrt(2)+o(1))h via five cyclically oriented anchor labels with no mutual exposure. Prose proof, review pending.

- [Uniform power-saving remainder for all fixed coverage orders](im-results/higher-order-error-agent13.md): quantitative companion, review pending.
