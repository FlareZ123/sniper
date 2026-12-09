# Uniform two-subset factorizations of PSL(2,p) from the full split or nonsplit torus

Agent 21, 2026-11-30. Candidate analytic partial theorem; independent review and external priority pending.

**Theorem A.** Let p be an odd prime, G=PSL(2,p), m=(p-1)/2, n=(p+1)/2. For every d dividing p+1 there is an exact factorization G=A B with |A|=m d and |B|=p(p+1)/d. For every d dividing p-1 there is an exact factorization with |A|=n d and |B|=p(p-1)/d. The second assertion holds more generally for any odd prime power q replacing p throughout.

**Theorem B.** Every PSL(2,p) for an odd prime p such that (p-1)/2 or (p+1)/2 is prime has the CFS property (every two-factor size split is realizable). No numerical upper bound on p is needed.

This is a uniform extension of the finite-order search, using explicit transversal geometry rather than a probabilistic argument. The infinitude of the primes satisfying either of these two arithmetic hypotheses is not asserted.

## 1. Double cosets as vector orbits

All matrices below have determinant 1, and are considered modulo the central pair {I,-I}. Let U(t)=[[1,t],[0,1]], U={U(t):t in F_q}, and J=[[0,-1],[1,0]]. The right cosets G/U are identified with nonzero first-column vectors modulo sign. Indeed right multiplication by U preserves the first column, while any two determinant-one matrices with the same first column have second columns differing by a multiple of that column. The sign convention simply comes from the center.

For H a subgroup of order prime to the characteristic, H acts freely on G/U: the stabilizer of any coset is an intersection of H with a conjugate of U. Thus every double coset H g U has |H|q elements, and it suffices to find X,Y for which the first columns of xy (x in X, y in Y) traverse the H-orbits once each. Then G=H X Y U exactly and A=HX, B=YU are the requested subsets.

## 2. Split torus: an integer grid with a reflected last row

For q=p prime, take H=T={diag(t,t^{-1}):t in F_p^*} modulo sign, order m. Its orbits on nonzero vectors modulo sign have labels: xy for vectors (x,y) with both coordinates nonzero, plus two separate axis labels 0 and infinity (x=0 and y=0 respectively). There are p+1 such labels. The label of a vector (c,1) is c, including c=0. The label of (-1,c) is -c for c nonzero and infinity for c=0.

Fix p+1=d e with d>=2. Set

    X = {U(i e): 0<=i<=d-2} union {J},
    Y = {U(j) J: 0<=j<e}.

These have sizes d,e. The first columns of U(i e) U(j) J are (i e+j,1), whose labels are precisely the integers 0,...,(d-1)e-1 = p-e in F_p. The first columns of J U(j) J are (-1,j), giving infinity for j=0 and the labels p-e+1,...,p-1 for 1<=j<e. All p+1 labels occur once. For d=1 choose X={I} and Y={U(j)J:j in F_p} union {I}; this is a full transversal of the same orbits. This proves the first assertion.

In particular, for p odd, the split torus normalizer also gives a simpler interval family with factor sizes (p-1)d and p(p+1)/(2d) for d dividing (p+1)/2: its vector orbit labels are F_p modulo sign, and U(i) acting on (j d,1) gives product j d+i. This is included in the theorem above, so no additional case is needed.

The prime-field assumption matters in the grid proof: the integers 0,...,p-1 exhaust F_p. No transfer of this argument to all extension fields is claimed.

## 3. Nonsplit torus: two norm classes

For any odd prime power q, put m=(q-1)/2 and n=(q+1)/2. Identify V=F_q^2 with F_(q^2) and take its quadratic norm N. Multiplication by norm-one elements has determinant one and gives a cyclic nonsplit torus S of order n in PSL2. Since the norm fibers have q+1 vectors and S acts freely on vectors modulo sign, the S-orbit labels are precisely the nonzero norm values F_q^*.

Choose a determinant-one coordinate basis in which N(e1)=c_+ is a nonzero square and N(e2)=c_- a nonsquare. Existence: write N(x,y)=x^2-D y^2 for a nonsquare D, take the first vector (1,0), choose a vector of nonsquare norm using surjectivity of the finite-field norm, and rescale it by the inverse of its nonzero second coordinate. The rescaling multiplies its norm by a square, and makes the basis determinant 1. Conjugate S accordingly; continue to use standard U and J in these coordinates.

Choose primitive g in F_q^*, and D_i=diag(g^i,g^{-i}) modulo sign, period m. Their actions on the two axes multiply the norms by g^(2i) and g^(-2i) respectively. The two axes therefore enumerate the disjoint square and nonsquare norm classes.

Fix q-1=d e. If d divides m, put

    X = {D_i:0<=i<d},
    Y = {D_(jd) R:0<=j<m/d, R in {I,J}}.

For each choice R, the exponent i+jd runs once over 0,...,m-1. Thus the first columns give every square norm once when R=I, and every nonsquare norm once when R=J. The sizes are d, 2m/d=e.

If d does not divide m, then d=2h with h dividing m, and e=m/h. Put

    X = {R D_i: R in {I,J}, 0<=i<h},
    Y = {D_(jh):0<=j<e}.

Again i+jh runs once over 0,...,m-1. The first columns are respectively g^(i+jh)e1 and g^(i+jh)e2, hence every nonzero norm once. The sizes are 2h=d and e. The double-coset criterion proves the second assertion.

## 4. Proof of the full CFS corollary

For prime p the group order is 2 p m n and p is coprime to p^2-1. By inversion, assume p divides requested factor b, not a. The split and nonsplit torus normalizers of orders p-1=2m and p+1=2n are solvable. If a divides one of those orders, the standard solvable-subgroup criterion gives the factorization.

If m is prime, either m divides a (then a=m d, d divides p+1, Theorem A), or m divides b (then a divides p+1 and the normalizer criterion applies). If n is prime, either n divides a (then a=n d, d divides p-1, Theorem A), or n divides b (then a divides p-1). This proves Theorem B. These statements also hold for p=5,7 and other previously known small cases.

More generally, for arbitrary odd prime p, every split with p on one side and a full torus order m or n dividing the opposite factor is proved, along with ordinary subgroup cases. Any unresolved split must therefore have p on b's side, a not dividing p-1 or p+1, and neither m nor n dividing a.

## 5. Sanity tests and scope

[Exact small-prime replay](../sims/uniform.py) enumerates the explicit products for every divisor in both constructions at p=5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,73,83; all passed. These tests are ancillary to the symbolic proof. In particular p=47,59,61,73,83 are additional full CFS cases beyond the prior order-10000 bound, by the prime-neighbor criterion (some overlap independent finite certificates). p=37 already appeared among the five finite proofs.

Hooshmand's MathOverflow 518284 (https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) explicitly asks CFS for every PSL2(q) q>=13. Bildanov–Goryachenko–Vasil'ev https://arxiv.org/abs/2005.12003 (2020) supplies the double-coset method and finite-order bound; Bergman's https://arxiv.org/abs/2608.08928 (2026) supplies the subgroup-chain criterion. The above full-torus grid and norm constructions were derived here; focused searches for PSL2(p), two-subset CFS and prime-neighbor hypotheses found no explicit prior statement. Priority is not established, particularly because the latest MO answer was unavailable.

The remaining difficult regime is when a and b split both torus orders, or when q is a nonprime field and the characteristic power also splits. No original-problem verified count increase.
