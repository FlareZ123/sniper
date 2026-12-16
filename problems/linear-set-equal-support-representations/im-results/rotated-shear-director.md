# Rotated Frobenius numerators: quadratic-range shear densification

Director, 5 December 2026. **Author-level analytic strengthening of the prime-degree classification; independent review and broader priority pending.** No original count.

## Theorem

Let K=F_(q^n), Q=q^n, M=(Q-1)/(q-1), n>=2. For two equal-support F_q-subspaces of rank kn in K^r, 1<=k<r, the common-complement graphs have the same generated active-exponent subgroup g Z/n (prior Director dense manuscript, Theorem C). Put e=q^g and d=n/g. If d>=2 and

    d <= e^2-2e+2,

then simultaneous K-linear coordinates and a common complement make every nonlinear coefficient over F_e active. The dense structural theorem of the earlier manuscript therefore applies after field reduction. In particular for prime n, if n<=q^2-2q+2, there is either one global scalar equivalence, or a common intrinsic K-core of dimension k-1 in a common K-span of dimension k+1, with equal-support nonscalar rank-n quotient line graphs. The converse is unchanged. The prior projective-line theorem (Pepe 2025, Theorem 1) classifies those line quotients.

This extends q>=n to q on the order of sqrt(n); e.g. (q,n)=(4,7),(5,7),(5,11),(5,13),(5,17) are new complete prime-degree regimes. The unresolved small-base prime frontier is now n>=7 with n>q^2-2q+2, except the already settled dense and primitive-separation cases. General composite degree remains open; dense composite necessity is not sufficiency.

## Proof of the new degree bound

Use the graph and shear notation of [dense-triangle-director.md](dense-triangle-director.md), Sections 6–7, exact blob d75ed1b3b1d632ee1c20528f0d8e66d126df7dac. It suffices to work after field reduction, so assume g=1. Choose v,y with the scalar projection f(t)=yF(vt) retaining every active shift; the union bound uses n-1<Q. Subtract the common linear part. The Dickson matrix D of f has a strongly connected shift digraph. For c in K, simultaneous coordinate shear (x,z)->(x+c v y(z),z) gives the scalar restriction h_c^(-1) f, where h_c(t)=t+f(ct), whenever h_c is invertible. Equal support ensures the new complement works for both graphs.

Introduce independent variables C_i, i mod n, and H=I+D diag(C_i). Let Delta=det H, and P_j=Delta*(H^(-1)D)_(0,j) for 1<=j<n. The previous proof gives: Delta is multiaffine with constant term one, and P_j is a nonzero multiaffine polynomial independent of C_0 and C_j. For completeness, Cramer's rule replaces column 0 by column j of D, so the C_0 term is absent and selecting C_j duplicates that column. Expanding (I+D diag C)^(-1)D as a formal power series, the monomial of the internal vertices of a shortest 0->j path occurs uniquely at its length, because distance from 0 fixes the order of these vertices. Its coefficient is a nonzero edge product. Thus P_j is nonzero. Delta(c,c^q,...,c^(q^(n-1))) is the Dickson determinant of h_c; the specialized P_j is its j-th nonlinear numerator.

**Rotation lemma.** Let P(C_0,...,C_(n-1)) be nonzero and multiaffine over K, independent of the variables in a set I. For any t mod n, define R_t(P) by raising every coefficient to q^t and moving each index i to i+t mod n. It is still nonzero and multiaffine, independent of I+t. Substitution C_i=X^(q^i) gives a nonzero ordinary polynomial because distinct subsets have distinct base-q exponents. Its degree is at most M-sum_(i in I) q^((i+t) mod n). For every c in K its value equals P(c,c^q,...,c^(q^(n-1)))^(q^t), since c^(q^n)=c. Thus it has exactly the same zeros in K. The rotation t may be chosen separately for every numerator: one is comparing zero sets, not requiring a common polynomial identity over an algebraic closure.

Choose t=n-1 for P_j. Its omitted variables now have indices n-1 and j-1. Thus the rotated polynomial has degree <=M-q^(n-1)-q^(j-1). Alternatively t=n-1-j omits indices n-1 and n-1-j. Taking the better bound gives

    b_j=M-q^(n-1)-q^max(j-1,n-1-j).

Delta has degree <=M with no rotation. Consequently all these polynomials have a common nonzero-value parameter whenever

    B(q,n)=M+sum_(j=1)^(n-1) b_j < Q.

Indeed their product is a nonzero univariate polynomial of degree at most B; a field of Q elements cannot consist entirely of its roots. The coarser sufficient bound follows by using the first rotation for every j:

    B(q,n) <= M+(n-2)(M-q^(n-1))
           = ((q+n-2)q^(n-1)-(n-1))/(q-1).

If n<=q^2-2q+2 then q+n-2<=q(q-1), so the right side is strictly below Q. The chosen shear is valid and all nonlinear scalar coefficients, hence all nonlinear matrix coefficients, are nonzero. This proves densification. Applying the earlier dense triangle theorem gives the claimed classification and common-core conclusion for prime residual degree. All arguments are exact for arbitrary characteristic, including q=2 where the sufficient quadratic range is only n=2. No finite computation is a proof premise.

## Arbitrary-degree targeted and approximate densification

Without any restriction on n, any specified set J of nonlinear shifts can be made simultaneously active whenever M+sum_(j in J)b_j<Q, by the same product argument restricted to J. In particular any J with |J|<=q(q-2) can be made active for q>=3: b_j<=M-q^(n-1)-1, and

    M+q(q-2)(M-q^(n-1)) < Q.

This is quadratic rather than linear in q, and applies at arbitrary residual degree. It provides exact freedom to install prescribed inverse-pair and triangle arcs for sparse-cycle arguments, although separate choices of shear do not establish that all desired triangle relations hold in a single coordinate system.

Moreover at least Q-M parameters are valid (Delta has at most M zeros), and among those the number of zeros of each P_j is <=b_j. Double counting pairs (valid c, missing j) shows that there exists a valid parameter with at most floor(sum_j b_j/(Q-M)) missing shifts. This is a uniform near-dense graph reduction, not a completed classification for the remaining small bases.

## Priority, evidence and next step

The source problem is the higher-dimensional equal-support classification left open in V. Pepe, On subspaces defining linear sets of maximum rank, J. Algebra 676 (2025), 378–407, [arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2). Earlier line classification and pseudoregulus-slice theorems are prior. The exact predecessor proof and its checks are linked above; the new proof strengthens its explicit degree bound, and does not rely on new computational evidence. Exact integer evaluation in Code Mode verifies B(4,7)=10963<16384; the quadratic sufficient threshold and its next value were checked for q=2,3,4,5,7,8,9,11. This is illustrative arithmetic only. Publisher abstract/index accessible, full primary proof text and exhaustive literature priority not re-established. No independent persistent review or Lean certificate yet; unrestricted original open and zero new original count.

Next use the targeted support lemma to install enough inverse pairs and triangles for a sparse cyclic defect argument. Do not conflate distinct shears or assume one can densify every binary map (the earlier counterexample remains). Composite-degree classification still needs sufficiency or new construction.
