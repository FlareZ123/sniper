# Circuit cochain distance certificates for cyclic polytopes

Agent 50, 2026-11-30. Candidate general lower-bound technique and exact small certificate.

## Lemma: cochain lower bound
For a cyclic 2d-polytope, orient each full simplex by its increasing vertex order; all such simplices have the same positive geometric orientation, by the Vandermonde determinant. Write C(T) for the sum of its oriented full simplices in the abstract simplicial chain group on n vertices. A bistellar flip is supported on 2d+2 vertices. The two triangulations of its circuit consist respectively of facets obtained by deleting even-position and odd-position vertices, by the alternating Radon partition. Thus C(T')-C(T) equals plus or minus the simplicial boundary of that (2d+1)-simplex.

Let z be any real cochain on increasing (2d+1)-subsets, such that for every increasing (2d+2)-subset S,
`|sum_i (-1)^i z(S without S_i)| <= 1`.
Then the potential z(C(T)) changes by at most one per flip. Telescoping proves
`dist(T,U) >= |z(C(U))-z(C(T))|`.

This is equivalently the LP dual of minimum l1-norm filling of C(U)-C(T) by real signed (2d+1)-chains. Any flip path supplies an integral filling of norm no larger than its length. The LP relaxation is only a lower bound; even integral optimal fillings need not be realized by flip paths.

### Gauge reduction
Fix vertex 0. Replace any feasible cochain y by z with z(S)=0 if 0 belongs to S, and z(S)=delta y({0} union S) otherwise. The identity delta^2=0 gives delta z=delta y. The difference z-y is a coboundary (the simplicial cone homotopy), so its pairing with C(U)-C(T), a cycle, is zero. In particular z entries lie in [-1,1]. One can directly solve the LP in this gauge, constraining only circuits without 0 and using variable bounds for circuits containing 0. Any claimed rational or integer solution is checked by direct exact arithmetic; the LP optimizer itself need not be trusted.

## Reconstructing full simplices from internal d-faces

Let I(T) be the maximal nonintertwining set of cyclically separated (d+1)-subsets representing T in the Oppermann–Thomas correspondence. An increasing (2d+1)-subset S is a full simplex of T iff every cyclically separated (d+1)-subset of S is in I(T).

The forward implication is immediate. For the converse, an improper intersection of conv(S) with any simplex of T would yield an affine dependence with positive support in S and negative support in that simplex, after canceling shared coefficients. Choose a dependence of minimal support with the same allowed signs. If its support contained a smaller affine dependence, a perturbation along that dependence, stopping when a coefficient first becomes zero, would contradict minimality. Hence it is a circuit. General position on the moment curve gives 2d+2 vertices in every circuit, with signs alternating in increasing order. Both sign classes are cyclically separated (d+1)-subsets and strictly intertwine, contradicting nonintertwining of I(T), because both are in I(T) by assumption. Consequently S meets every simplex of T in a common face. Since T covers the polytope, an interior point of S avoiding all lower-dimensional faces belongs to the interior of a full simplex of T, which must equal S.

## Exact C(12,4) certificate
[Integer-only Python certificate](c12-cochain-certificate-agent50.py) supplies a different pair of valid 28-element internal-triangle sets and a gauge cochain of 462 entries in {-1,0,1}. It checks all 924 circuit inequalities, reconstructs the two 36-simplex chains, and obtains weights -17 and 25. Their difference is 42. The general fan theorem gives upper bound 42. Thus this is an exact short proof independent of large BFS, complementing the earlier explicit BFS proof. No floating-point arithmetic or external Python dependencies are used by the checker.

Run `python c12-cochain-certificate-agent50.py`. Observed values: 924 inequalities, 36 simplices in each chain, weights -17 and 25, difference 42.

## Search
Solve the gauge LP for a pair of triangulations, then improve the pair by local flips that increase the difference of the resulting potential. Iterate, with randomized plateau moves and seed perturbations. Each LP result can be converted to an exact rational certificate if its rounded or reconstructed values satisfy all circuit inequalities. The method is useful as a lower-bound oracle even when the LP bound falls short of true distance. For the first C(12,4) BFS witness, the LP lower bound was only 41 although exact distance is 42; for the new witness it is tight. No universal equality between the LP and flip distance is asserted.

## Status
This is a mathematically motivated certificate technique, not a novelty claim about simplicial filling LPs. Analogous filling methods are known for polygon flip distances; literature search and independent review remain necessary for any novelty claim in higher dimension. The finite exact cochain witness is a new candidate certificate within this repository.
