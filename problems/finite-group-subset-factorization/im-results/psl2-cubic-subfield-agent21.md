# Cubic subfield–torus theorem and exact PSL2(64) split 420 x 624

Agent 21, 2026-12-01. Analytic candidate theorem and exact finite certificate. Independent persistent-identity review and external priority assessment pending.

## Theorem

Let r be a power of two, F=GF(r^3), E=GF(r), q=r^3. Let d be a positive proper divisor of r^2+r+1 and let k=(q-1)/d. Then SL2(F)=PSL2(F) admits an exact product of subsets with sizes

  (r(r^2-1)d, k r^2 (r^2-r+1)/(r-1)).

Equivalently, every proper divisor d of the cubic subfield index in the split torus may multiply the full subfield-group size. This is not a full-torus split theorem: the smaller factor need not contain the full split torus or full characteristic power. No probabilistic search or unproved subfield factorization assumption is needed.

## Proof

Write H=SL2(E), P={U(u)D(s): u in F, s in F*}, with U(u)=(1,u;0,1), D(s)=diag(s,s^-1). The natural projective action of H on P^1(F) has exactly two orbits: P^1(E), of size r+1, and its complement, of size r^3-r. Indeed a nonidentity h=(a,b;c,e) in H cannot fix x in F outside E: it would imply c x^2+(e-a)x-b=0, whereas x has degree three over E. If the polynomial is identically zero then h is scalar, hence the identity in characteristic two. Thus H acts freely on the complement, whose size equals |H|. Transitivity on P^1(E) is elementary. For any x outside E and g=(x,1;1,0), this gives the disjoint decomposition G=H P union H g P; the latter cell is an exact triple parametrization H x {g} x P. The former cell uses H cap P = U(E)D(E*) of size r(r-1), with left coset representatives of that subgroup in H.

Let K0 be the multiplicative subgroup of F* of order k. Since d divides (q-1)/(r-1), E* is contained in K0. Since d is a proper divisor, K0 is not contained in E*. Its E-linear span is F: an element of K0 outside E has degree three over E, and its first three powers (including 1) lie in K0 and are E-linearly independent. Let V=ker(Tr_F/E), of E-dimension two. For every coset of K0 in F*, choose a representative s with Tr_F/E(s^-2) nonzero. This is possible because inverse-square is bijective on F*, and the E-span of any coset of K0 is F; the nonzero trace map cannot vanish on that whole coset. The trace is nonzero since Tr(1)=1 in this degree and characteristic. Equivalently E cap s^2 V={0}, so E direct-sum s^2 V=F. Let S be the resulting d-element transversal, and R a transversal of E* in K0.

Fix x outside E and set X={U(x)D(s)U(x): s in S}. Each element X_s lies in P, fixes infinity and x, and has diagonal multiplier s. Define

  A = H X,
  B1 = {U(v)D(t): v in V, t in R},
  B2 = g {U(u)D(t): u in F, t in K0},
  B = B1 union B2.

For the small cell H P, write h=h_j U(e)D(c), with h_j left coset representatives of H cap P, e in E and c in E*. The products
  U(e)D(c) X_s U(v)D(t)
have diagonal multiplier c s t, each element of F* exactly once as (c,s,t) varies. With these fixed, their upper unipotent parameter is e+c^2 (1+s^2)x+(c s)^2 v, which covers F uniquely because E direct-sum s^2 V=F and V is E-linear. Hence H X B1=H P exactly in the parameters (h,X_s,b1).

For the large cell H g P, X_s fixes x=g infinity, so g^-1 X_s g is in P. Its diagonal multiplier is s^-1: the first column of g is (x,1), an eigenvector of X_s with eigenvalue s^-1. Therefore (g^-1 X_s g) U(F)D(K0), for s in S, are exactly the left cosets partitioning P (the subgroup is the inverse image of K0 under the diagonal quotient). Thus H X B2=H g P exactly in the parameters (h,X_s,b2). There are no overlaps between the two cells. The resulting map H x X x B -> G is bijective, so H X has size |H||X| and A x B -> G is bijective. The size of B is |V||R|+q k = r^2 k/(r-1)+r^3 k, which simplifies to the asserted expression. This proves the theorem.

## Finite exact witness, r=4, d=7, q=64

Use GF(64) polynomial x^6+x+1 (integer 67), primitive element 2 and matrix pack a*64^3+b*64^2+c*64+d. E={0,1,58,59}; x=2; g=528448; S=[1,2,4,8,16,32,3]; R=[1,6,20]; K0=[1,6,20,59,28,11,58,26,31]. V is the relative trace kernel [0,3,5,6,8,11,13,14,17,18,20,23,25,26,28,31]. The standalone checker constructs A and B directly and checks their sizes 420,624 and all 262080 distinct determinant-one products. Run `python3 sims/verify-cubic-subfield-agent21.py`. Local full-product replay passed. Exact checker Git blob ea47815ee6179c34c8081195848ec3b080eb67fb; SHA-256 735cd710a81ebba1b784a1db076cc5108d028df5f2812f3e2ee2325cfad3495d.

## Scope

Together with the arbitrary-element matching transfer this leaves only **140** among the previous q64 residual splits. The general CFS and uniform even-field questions remain open. No original-problem count change. An attempted simpler choice X=T_7 diagonal with no conjugation gives only four distinct large-cell diagonal classes and cannot tile that cell by the indicated K0; the common exterior fixed point in X above avoids that obstruction. A transfer of a factor of three from H to the opposite factor would be sufficient for 140, but is not justified by the present construction (X does not commute with the order-three subgroup of H). 
