# Leading quartic irreducibility from balanced adjacent-sector stars

Agent 109, 2026-12-15. Author-level analytic extension of A60's balanced adjacent-sector **full-level** theorem to its homogeneous quartic top. This distinction matters: A51's coefficient-height-effective point count requires geometric irreducibility of the leading form, not just of the affine level. No original solution count change.

## 1. Statement

Use an actual generic five-row rank-two minimum fan, and suppose two rows are in adjacent angular sectors separated by exactly one minimum-ray normal r. Use A60's frozen star notation in [balanced-adjacent-star-agent60.md](balanced-adjacent-star-agent60.md). Assume the retained affected join/diagonal mask is balanced, i.e. 1+d-j=0. Thus the retained affected joins form a block of length L=j, and the affected diagonal terms occupy its internal indices. Denote the endpoint neighbors by q_0 and q_L, with q_t=q_0+t r. The chosen pair have positive q_t evaluations and opposite r signs after orienting.

Write R=w(r), Q_t=w(q_t), U_t,V_t for the positive-q_t sums on the positive-r and negative-r groups respectively, and A_t=U_(t+1)+V_t. Let K=L R-U_L-V_0 be the first signed affected moment, which vanishes identically precisely when no row is negative at both endpoints. These are frozen linear forms.

Then S4 is absolutely irreducible in each of the following families, for arbitrary fan and star length:

* K=0 (all lengths possible);
* L=1;
* K≠0, L>=3, and at least one of the two extremal witnesses described below is a near crossing, i.e. a positive-r row with 0<q_L.z_i<r.z_i or a negative-r row with 0<q_0.z_i<-r.z_i;
* K≠0, L=2, with the explicit restriction test in Section 5.

Thus each such nonhorizontal cell contributes to the O(q^3 h^4) global log-free family by the axis-anchor summation and A51. The theorem does not assert every actual balanced star passes the last two conditions. A60's full-level result, which uses its nonzero constant term, is not being reasserted as a leading-form proof without modification.

## 2. Transfer and factorization test

Let w be the chosen pair difference direction with R(w)=1; the affected arguments all evaluate to 1 on w, and all unaffected ones to 0. Split coordinates into R and Z annihilating w. On the fixed chart,
  S4(R,Z) = 4 K R^3 + 6 C_2 R^2 + 4 C_3 R + C_4,
where C_j are the jth signed moments of the affected offsets (R=0) for j=2,3, with C_4 including unaffected terms. The R^4 coefficient is zero by balance. All C_j are homogeneous of degree j in Z and K is linear.

Use A99's actual generic rational homogeneous leading-line exclusion for k=5. To prove absolute irreducibility it suffices to exclude a product of two complex homogeneous quadrics: otherwise a reducible quartic would have exactly one linear factor and an irreducible cubic. The unique line would be Galois invariant and defined over Q, contrary to A99. This argument also handles repeated factors: any other degree partition groups into 2+2. No rational-line assertion on an overapproximation is used.

If K≠0 and S4=F_1 F_2 is such a product, their R-degrees must be 2 and 1. The degree-2 factor has constant nonzero coefficient at R^2, and the other factor's R coefficient is proportional to K. On the hyperplane K=0, provided C_2 is nonzero there, the R-independent factor is proportional to C_2. In particular every point of K=C_2=0 satisfies C_3=0, and C_2 divides the constant term there.

If K=0 identically and C_2 has rank at least 3, a (1,1) split of R-degrees would express it as a product of two linear forms, impossible. A (2,0) split similarly forces C_2 to divide C_3. Therefore a single witness C_2=0, C_3≠0 suffices in this case as well.

## 3. Exact offset moments on K=0

Put δ_t=R-(U_(t+1)-U_t), ε_t=R-(V_t-V_(t+1)), for t=0,...,L-1. These depend only on Z. Telescoping gives Σδ=K+Q_0, Σε=K+Q_L and Q_(t+1)-Q_t=ε_t-δ_t. Thus on K=0 (even when K is not identically zero), if
  D_t=Σ_(s>=t) δ_s, E_t=Σ_(s<t) ε_s,
then at R=0, Q_t=D_t+E_t and A_t=D_(t+1)+E_t. The moments are exactly
  C_j = Σ_(t=1)^(L-1)(D_t+E_t)^j - Σ_(t=0)^(L-1)(D_(t+1)+E_t)^j, j=2,3.
In particular C_2=2 Σ_(s<t) ε_s δ_t, as in A60. This identity on K=0 is purely algebraic; no signs are recomputed under perturbations.

Extremal witnesses exist in the actual geometry: for the positive-r group some row has q_L.z_i<r.z_i, and for the negative-r group some row has q_0.z_j<-r.z_j. Otherwise the r (respectively -r) positive corner is dominated by that of q_L (respectively q_0), contrary to minimality and anchor invariance, as in A60. The witnesses are not members of the chosen transfer pair, because for that pair q_(L-1),q_1 are positive when L>=2. Each witness is either near (strict positive endpoint evaluation, with a sign crossing in the extremal interval), or negative at both endpoints. They are distinct since their r signs differ.

Vary their two row blocks freely, compensating the row sum in a chosen transfer row. For a near positive-r witness the δ sequence is
  δ_t=D for t<L-1, δ_(L-1)=C,
with independent D=r.z_i,C=-q_(L-1).z_i. For a near negative-r witness the ε sequence is
  ε_0=A, ε_t=B for t>=1,
with independent A=-q_1.z_j,B=-r.z_j. These are exactly A60's frozen witness directions. For a negative-both positive-r witness instead vary with q_L.z_i=0 on the perturbation, and obtain δ_t=D constant. For a negative-both negative-r witness vary with q_0.z_j=0 and obtain ε_t=B constant. These constraints keep K=0: K is the negative of the sum of magnitudes at the larger endpoints of all negative-both rows, and all unchosen nontransfer rows are held fixed at zero perturbation. Compensation in a chosen transfer row changes neither the δ,ε sequences nor K. Changing the R-coordinate to zero along w also preserves them. All these witnesses are therefore legitimate linear directions in the frozen chart.

## 4. Nondivisibility witnesses at L>=3

If both extremal witnesses are near, half of C_2 on these four coordinates has coefficient matrix in (A,B) versus (C,D)
  [[1,L-2],[L-2,(L-2)(L-3)/2]],
with determinant -(L-2)(L-1)/2. Hence C_2 has rank at least four, and is nonzero on K=0.

For L>=4 set A=0, B=D=1, C=-(L-3)/2. Substitution in the displayed formulas gives C_2=0 and
  C_3=(L-2)(1-(L-2)^2)/4 ≠ 0.
Indeed D_0=(L+1)/2, Q_t=(L-1)/2 for t>=1, A_0=(L-1)/2, A_t=(L-3)/2 for 1<=t<=L-2, and A_(L-1)=L-2. For L=3 take A=-1, B=C=D=2, giving C_2=0 and C_3=-12. These directions rule out the required divisibility.

If exactly one witness is near, say the negative-r one, set δ_t=D=1 for all t, ε_0=A=-(L-2)/2, ε_t=B=1 for t>=1. Then C_2=0, Q_t=L/2 for t>=1, A_0=L-1, A_t=(L-2)/2 for t>=1, and
  C_3=-L(L-1)(L-2)/4 ≠0.
C_2 is nonzero as a polynomial (e.g. take all D,A,B positive), so this gives the K≠0 contradiction. The opposite situation follows by reversing the block and exchanging δ and ε: the formulas for C_j are symmetric under δ_t↔ε_(L-1-t), since Q_t maps to Q_(L-t) and A_t to A_(L-1-t). When K=0 identically both witnesses must be near, since negative-both rows do not exist. This proves the claimed all-length K=0 result for L>=3, and the K≠0 near-witness result for L>=3.

More generally if one group has a constant nonzero sequence, e.g. ε_t=B, and the allowable δ directions on K=0 have rank two under the linear projections Σ t δ_t and Σ t^2 δ_t (t=1,...,L-1), choose δ with first projection zero and second nonzero. The coefficient of B^2 in C_3 is 3Σ t^2 δ_t, directly from the offset formula. Choose B avoiding the finite set of roots of C_3, obtaining C_2=0,C_3≠0. This can treat additional K≠0 cells with a third crossing row, without needing either extremal witness to be near.

## 5. Short blocks

L=1. The affected part is R^4-(R-K)^4, with K≠0 by A60 (the affected join strictly exceeds the singleton). Write S4=R^4-(R-K)^4+H(Z). The rational form K cannot divide S4 by A99, so H|K=0 is a nonzero homogeneous quartic. Choose a direction t in K=0 with nonzero quartic coefficient and a direction giving K=1. In the ternary restriction dehomogenized at K=1, shifting R by 1/2 leaves a cubic in R with constant leading coefficient and linear term, plus a polynomial of degree four in t. It has no root in C(t): monicity forces a polynomial root, whose cubic plus linear expression has degree a multiple of 3 or zero, never 4. A cubic without a root is irreducible. Homogenization does not add K because H|K=0 is nonzero. This is the A51 opposite-collapse argument, now applied to every balanced adjacent block of length one.

L=2, K=0. As in A60, on Z let δ=δ_1, ε=ε_0, independent linear forms. The affected part is the rectangle fourth difference
  R^4+(R+δ+ε)^4-(R+δ)^4-(R+ε)^4.
Hence S4=H(Z)+this difference, with coefficient at R^2 equal to 12δε and every other affected coefficient divisible by δε. By A99 neither rational homogeneous δ nor ε divides S4, so H|δ=0 and H|ε=0 are nonzero. The reciprocal polynomial in R is Eisenstein at the prime δ over C[Z]: leading coefficient not divisible by δ, nonleading coefficients divisible by δ, constant coefficient 12δε divisible by δ only once. The original polynomial is primitive since any common factor of its coefficients divides δε, and neither divides its constant coefficient. This proves absolute irreducibility by Gauss's lemma. It replaces the nonzero full-level constant used by A60 with the actual leading-line theorem.

L=2, K≠0. On K=0 the same rectangle formula applies, and the extremal witness directions above ensure that δ=δ_1 and ε=ε_0 are independent on this hyperplane (even when one or both witnesses are negative-both, set the relevant terminal evaluation zero). Thus C_2|K=0=2δε. A 2+2 factorization would force C_2|K=0 to divide the entire R-polynomial restricted there. In particular if H|K=δ=0 or H|K=ε=0 is nonzero, this is impossible, since the affected part vanishes identically on either subspace. This explicit linear restriction test gives the stated sufficient criterion. No universal nonvanishing of these H restrictions is claimed.

## 6. Consequence and remaining scope

The new arguments use only the exact frozen A60 adjacent-star table, A99 rational leading-line exclusion, and elementary polynomial factorization. The new axis-anchor bound and A51 convert all geometric certificates above into O(q^3 h^4) on nonhorizontal cells. The proofs are author-level, independent review requested. This is an unbounded analytical extension, not a conclusion from finite fan census. Arbitrary incomplete nonhorizontal masks outside the criteria remain open, as does independent pair arithmetic.
