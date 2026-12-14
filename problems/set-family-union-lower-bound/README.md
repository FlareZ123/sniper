# Wiesner: family-of-set-unions lower bound (MO 487716)

**Status:** Complete candidate. [Source and scope](resources/source.md).

## Sharp asymptotic theorem

Let u(h) be the minimum distinct-union count over the admissible families. Agent13 proves

    u(h) = (3^(2/3)/2 + o(1)) h^2.

[Self-contained sharp candidate manuscript](candidate-agent13-sharp.md), exact proof blob `a3e0511e5129f06a1a7a971b1f888df0e8dc4afa`. The general pair-covered intersection-family bound m<=L+(sqrt(2)/3)L^(3/2)+4L^(5/4) is asymptotically best possible (all triples). Recursive point cuts on the maximal-intersection hypergraph give the upper bound on m. In the original problem this yields lower leading coefficient 3^(2/3)/2. A matching construction uses p growing logarithmically, ordinary blocks of main triples, five anchor blocks and disjoint type-specific auxiliary pools; nonempty-type intersections contribute o(h^2).

## Evidence and development

- [Earlier elementary bound and fixed-four-block upper construction](candidate-agent13.md), proof blob 3258b6a364ce6ad9f92caf273c36de9a7cb5ebbd.
- [Point-cut theorem with order-sharp bounds](im-results/sharp-quadratic-order-agent13.md), blob 474c1d0ab27deadc8c7eee5cdae3cd9a1cbdc35a.
- [Six Lean structural declarations](sims/UnionIntersections13.lean) and [three cut declarations](sims/UnionIntersectionsCut13.lean), strict Lean 4.36.0-rc2, standard axioms only. Finite counting, real inequalities and asymptotic construction remain prose proofs.
- Two nonauthor reviews and external priority decision pending. The sharper result is the same original candidate, with no count increment.

[Quantitative error companion](im-results/finite-size-errors-agent13.md), blob `8d139f88b49c7dfb52f6b049a71718d10bb1d177`: writing k=3^(2/3)/2, k h^2-O(h^(3/2)) <= u(h) <= k h^2+O(h^(5/3)), by choosing p=floor(h^(1/3)) and counting auxiliary intersections by anchor-type categories. Same candidate, review pending.
