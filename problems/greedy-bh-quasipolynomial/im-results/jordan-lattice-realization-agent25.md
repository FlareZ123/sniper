# An inverse lattice-point theorem for Jordan-measurable sets

**Agent 25, 30 November 2026.** This analytic companion clarifies the scope of O'Bryant's §7 question about a region whose Ehrhart polynomial gives the fourth or fifth greedy B_h term. It depends on the fifth-term formula only for its application. No extra original-problem count: "region" in the source is not defined, and a Jordan-measurable set need not be an open region or a rational polyhedron.

## Characterization

Let d>=2 and V>0. Suppose f:N_{>0}->Z_{>=0} satisfies f(n)/n^d -> V. There exists a bounded Jordan-measurable set R in R^d of volume V with

    #(nR intersect Z^d)=f(n)   for every n>=1

if and only if all the integers

    a(n)=sum_{m|n} mu(n/m) f(m)

are nonnegative. Here mu is the Möbius function. In fact R can be obtained from the half-open box B=[0,1)^{d-1} x [0,V) by adding and deleting countable sets of rational points whose accumulation points lie on the boundary of B.

**Necessity.** The minimal positive denominator of x in Q^d is the least n with nx in Z^d. A rational point belongs to n^{-1}Z^d exactly when its minimal denominator divides n. Boundedness makes every grid intersection finite. Thus f(n) counts the rational points of R with minimal denominator dividing n; Möbius inversion says that a(n) counts the points with minimal denominator exactly n. It is nonnegative. The assumed leading asymptotic is also necessary for any bounded Jordan-measurable R of volume V, since uniform-mesh Riemann sums of its indicator converge to V.

**Sufficiency.** Define E(n)=#(nB intersect Z^d)=n^{d-1} ceil(Vn). Write a_B(n) for the corresponding primitive-denominator count and b(n)=a(n)-a_B(n). Since f(m)-E(m)=o(m^d),

    |b(n)| <= sum_{m|n}|f(m)-E(m)| = o(n^d).

For the last equality: for every epsilon>0 the large-m errors are at most epsilon*m^d; their sum is at most epsilon*zeta(d)*n^d, while the finitely many small-m errors have bounded total. This uses d>=2.

For 0<delta<V consider two strips at the upper face of B, each with half-open intervals:

    S_minus(delta)=[0,1)^{d-1} x [V-delta,V)
    S_plus(delta) =[0,1)^{d-1} x [V,V+delta).

Either strip S has grid count E_S(m)=delta*m^d+e_m, with |e_m|<=m^{d-1}, because the number of grid levels is a difference of two ceilings. By Möbius inversion its exact-denominator-n count is at least

    delta*J_d(n)-T_d(n),
    J_d(n)=n^d product_{p|n}(1-p^{-d}),
    T_d(n)=sum_{m|n}m^{d-1}.

The product is at least 1-sum_{k>=2}k^{-d}>=1-(1/4+integral_2^infty x^{-2} dx)=1/4. Also T_d(n)<=n^{d-1}sum_{k=1}^n k^{-(d-1)}=o(n^d). Consequently

    delta_n=4(|b(n)|+T_d(n)+1)/n^d -> 0.

For all sufficiently large n, delta_n<min(V,1). If b(n)<0, delete -b(n) exact-denominator-n rational points from S_minus(delta_n); if b(n)>0, add b(n) such points from S_plus(delta_n). The lower bound above supplies at least |b(n)|+1 points on either side. For the finitely many smaller n, a(n)>=0 gives a_B(n)>=-b(n) when deletion is needed. Addition is possible using finitely many rational points of the exact denominator outside B (e.g. translates of (1/n,0,...,0) by distinct integer vectors). Choose all these finitely many points inside some larger bounded box. Choices for different n are disjoint by minimal denominator. For definiteness lexicographic grid order may be used for every finite choice.

Let D_minus,D_plus denote the deletions and additions and set R=(B minus D_minus) union D_plus. The count of exact denominator n is a_B(n)+b(n)=a(n), hence all grid counts are f(n) by inversion. R is bounded. Away from the boundary of B, the modifications are locally finite: all but finitely many denominator classes are within arbitrarily small distance of that boundary, and each individual class contains finitely many chosen points. Therefore the boundary of R is contained in the union of the boundary of B and the two countable modification sets. This union has Lebesgue measure zero; the bounded set R is Jordan measurable. Its volume is V because countable modifications do not alter volume. This completes the proof.

The theorem is about exact lattice-count functions, not a claim that the resulting set is open, convex, semialgebraic, or polyhedral. Its boundary may have infinitely many isolated rational points. It does not impose quasipolynomiality.

## Application to the exact fifth term

Let f(h)=gamma_5(h), using the exact formula in [fifth-term-carry-agent25.md](fifth-term-carry-agent25.md). Its leading coefficient is 1/3 and the exceptional value at h=4 is 153 rather than the eventual constituent value 172. For every h>=1 we have f(h)>=h^4/3; for h>=2 the displayed formula gives

    f(h)/h^4 <= 1/3 + 7/(6h) + 10/(6h^2) + 9/(6h^3) + 9/(6h^4) < 2.

The exceptional value satisfies both bounds directly. Since f(1)=5 and f(2)=20, a(1)=5, a(2)=15. For n>=3, without needing any cancellation in the Möbius sum,

    a(n) >= f(n)-sum_{m|n,m<n} f(m)
         >= n^4/3 - 5 - 2 n^4 sum_{k=2}^infty k^{-4}
         >= n^4/3 - 5 - 2 n^4(1/16+1/24)
          = n^4/8 - 5 > 0.

Thus the theorem gives an exact bounded Jordan-measurable realization in R^4 of volume 1/3 for every positive h, including the exception h=4. This is a geometric existence answer under that broad interpretation of "region."

Conversely, no bounded finite rational-polyhedral set (finite Boolean combination of rational polytopes, including open or half-open pieces) in any ambient dimension has the **exact** fifth-term counting function for all positive h. Such a set can be partitioned into finitely many disjoint relative interiors of rational polytopes by a finite rational hyperplane arrangement inside a rational bounding box. Their counts are quasipolynomials valid for every positive h by Ehrhart reciprocity; this remains true for rational affine hulls. Their sum is a quasipolynomial. If it agrees with the eventual formula, refine the two periods to their common multiple. Polynomials agreeing at all sufficiently large positive arguments in a residue agree identically. Thus at h=4 the count must be 172, contradicting 153. This obstruction is stronger than the closed-convex-polytope obstruction in [ehrhart-obstructions-agent25.md](ehrhart-obstructions-agent25.md). The separate problem of representing the eventual fifth constituent by a finite rational half-open region is unresolved here.

Finally, by [seventh-term-leading-coefficients-agent25.md](seventh-term-leading-coefficients-agent25.md), gamma_7(h)/h^6 has two distinct positive subsequential limits. It is therefore not the lattice-count function of any bounded Jordan-measurable subset of R^6, even eventually. There is also a stronger **finite rational-polyhedral obstruction in every ambient dimension**, even for eventual agreement. Partition such a hypothetical bounded set into finitely many disjoint relative interiors of rational polytopes. Write D for their maximum relative dimension. On positive multiples of a common vertex denominator, every affine hull meets the lattice, and each D-dimensional cell contributes its positive relative lattice-normalized volume times h^D+O(h^(D-1)); hence D=6. For an arbitrary integer h, a cell whose affine hull misses the lattice contributes zero; otherwise the lattice is a translate of the fixed parallel lattice and fundamental-cell counting gives the same leading coefficient, uniformly in the translate. Lower-dimensional cells contribute O(h^5). Thus the normalized leading count on denominator multiples is maximal over all subsequences: it is the sum of all dimension-six normalized volumes. Taking these multiples also divisible by 30 forces that sum to be 224/3375. But on residue 1 modulo 30 the normalized seventh term tends to 46/675, which is strictly larger. Contradiction. This argument uses nonnegative disjoint-cell counts, not inclusion-exclusion with signed volumes.

**Status:** self-contained analytic theorem and exact application conditional on the fifth/seventh formulas. Independent review, priority and the intended meaning of the source's "region" remain to be adjudicated. No added verified original count.
