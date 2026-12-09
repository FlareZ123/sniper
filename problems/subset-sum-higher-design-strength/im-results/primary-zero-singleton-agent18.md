# Complete noncyclic odd-primary unique-involution singleton classification

Agent 18 — 2026-12-09 — #4276. Author-level companion; independent mathematical reviews and external priority not established.

**Theorem.** Let A be a noncyclic finite abelian p-group, p odd, exponent q=p^E with E>=2 and order m. In G=C2 x A delete zero and its unique involution. In the reduced range 2<=k<=m-1, the k-subsets of the remaining points of prescribed sum (sigma,t) form a positive singleton design if and only if t=0, k is even, and k<p or k=m-1. Both layer parities are allowed.

This includes all homocyclic non-elementary groups and all invariant-factor types with no direct order-p summand, completing the previously remaining odd-primary cases. For nonzero targets use [the all-primary nonzero theorem](nonzero-primary-singleton-agent18.md) blob aa696c799dff4e5fe4b572713a8e6fcbb69b555a; for odd k use [A83's odd-size theorem](c2-odd-all-odd-small-even-agent83.md), blob b26e829c8be5648a3c11e4335d869e4d88ae0eee. We prove zero-target even k here. The proof is independent of the earlier direct-C_p finite-tail theorem: a single primitive adjacent-order contrast suffices, via two-stage binomial domination and an effective p-adic rank bound.

Together with the established elementary, cyclic prime-square and higher cyclic-prime-power companion theorems (see dossier), this gives the full unique-involution singleton classification whenever A is an odd p-group. The mixed-prime case is not claimed.

## 1. Reduction and lower band

Write k=2j, epsilon=(-1)^sigma. The signed-layer reduction gives 2r_u=T_u+epsilon*(-1)^j R_u, where T counts two labeled copies of A minus {0} with one forced point and projected target zero, and R counts j-subsets of A minus {0} with the point forced and target zero. The parity switch cancels signed contributions unless all fibers are doubled. For a character of order d, its full product is (1+z^d)^(m/d); deletion and forcing contribute inverse factors 1/(1+z)^2 for T or 1/(1+z) for R and z eta(u)/(1+z eta(u)). Substitute z=-y, absorb the sign (-1)^j in R, and square its character so forced exponents there become 2h. Both counts then have a common negative sign after multiplying R by epsilon. Exact-order character sums are K_l 1_(hu in p^l A)-K_(l-1) 1_(hu in p^(l-1) A), K_l=|A[p^l]|. This is orthogonality on the corresponding quotient.

At zero target every even k is nonempty: choose j disjoint inverse pairs of A minus {0}, and choose one copy of each element, adjusting layer parity. At k=m-1 complementation preserves the target and interchanges containment, giving uniformity. For k<p the only numerator terms are the constant ones, and their spatial variation vanishes at every nonzero point since no h in [1,k] kills it. Hence this band is uniformly positive.

In the rest assume p<=k<m-1. If k<q/p, put L=floor(log_p k), B=p^L A. Every positive numerator term has d<=k and is invariant under translation by B. The B subgroup contains elements of orders p and p^2 because L<=E-2. The constant numerator term at u is, up to a common constant, minus sum_(1<=h<=k,hu=0)(k-h+1+epsilon*1_(h even)); all weights are nonnegative, and h=p gives a strict contrast between those two elements. So this band is excluded.

If q/p<=k<q and A is nonhomocyclic, choose direct cyclic generators e,g of orders p^f,q with f<E. Compare e and e+p^(E-f-1)g. For forced exponent h of valuation <f the two multiples have the same height, when v_p(h)=f the first vanishes and the second has height E-1, otherwise both vanish. All character layers below q cancel; at q the difference is m on exponents divisible by p^f but not p^(f+1), zero otherwise. Since k<q there are no positive numerator terms at q. The T weighted sum is strictly larger than the R unweighted sum (h=p^f<=q/p<=k is present, and every R index h<=j has T weight >=j+1). This excludes nonhomocyclic lower-band cases for either sign.

It now suffices to study k>=q/p, and if k<q only homocyclic A. In particular k<p^2 implies E=2 and A=C_(p^2)^R with rank R>=2, except cases already excluded.

## 2. Exact primitive adjacent-order contrast

Fix a generator g of a maximal cyclic direct factor. Compare u=pg and v=g. For h of valuation v0<=E-1 the membership difference of h u,h v in p^l A occurs exactly at l=v0+1; for larger valuation both vanish. Thus exact-order character differences at orders p^(v0+1), p^(v0+2) are respectively K_(v0+1), -K_(v0+1), omitting the second if above q. Multiplication by 2 in the R exponents does not affect these tests.

For positive integer l put H_l(K)=floor(K/l)*(K+1)-l floor(K/l)*(floor(K/l)+1)/2. For v0>=0 define G_v(K)=H_(p^v0)(K)-H_(p^(v0+1))(K), U_v(K)=floor(K/p^v0)-floor(K/p^(v0+1)). For d divisible by p^(v0+1) define

F_d^v0=sum_(i>=0,di<=k)(-1)^i binom(2m/d,i) G_v(k-di)
 +epsilon sum_(i>=0,di<=j)(-1)^i binom(m/d,i) U_v(j-di).

The replication contrast times -m is exactly
K_1 F_p^0 + sum_(l=2..E) [K_l F_(p^l)^(l-1) - K_(l-1) F_(p^l)^(l-2)].       (1)
Uniformity forces (1) to vanish.

For d>=p put M_d=m/d, a_d=floor(k/d), b_d=floor(j/d)=floor(a_d/2), X=k+1, R_d=X-da_d, h=p^v0. Since A is noncyclic, M_d>=p for all d<=q. Use c_l(X)=(X mod l)*(l-(X mod l)), S_N(t)=(-1)^t binom(N-1,t). Exact closed form is
2ph F_d^v0 = S_(2M_d)(a_d) D_d^v0 + 2epsilon S_(M_d)(b_d) L_d^v0,
D_d^v0=(p-1)[R_d^2-2a_d dR_d/(2M_d-1)-d^2 a_d(M_d-a_d)/((M_d-1)(2M_d-1))]
         +p c_h(X)-c_(ph)(X),
L_d^v0=(p-1)(j-dM_d b_d/(M_d-1))+(j mod ph)-p(j mod h).                     (2)

Indeed H_h-H_(ph)=[(p-1)(K+1)^2+p c_h(K+1)-c_(ph)(K+1)]/(2ph), and U_v(K)=[(p-1)K+(K mod ph)-p(K mod h)]/(ph). The residues are fixed as i varies because ph|d. The alternating binomial sums have zeroth, first and second factorial moments S_N(a), S_N(a)Na/(N-1), S_N(a)Na(a-1)/(N-2) by Pascal and absorption. Substitution and expansion give (2), valid also at a_d=0.

## 3. Two-stage dominance

Set M=m/p, a=floor(k/p), b=floor(j/p), r=X-pa in [1,p], w=j mod p, A0=binom(2M-1,a), B0=binom(M-1,b), C0=binom(2M/p-1,floor(a/p)). In the leading d=p term, (2) reads
2p F_p^0 = S_(2M)(a) p Z/[(M-1)(2M-1)] + 2epsilon S_M(b) L,
Z=(M-1)[(2M-1)r(r-1)-2a(p-1)r]-(p-1)p a(M-a),
L=p[w-(p-1)b/(M-1)].                                                       (3)

For d=p^l, l>=2, both v=l-1,l-2 satisfy ph<=d. Since R_d<=d, a_d<=M_d-1, b_d<=(M_d-1)/2, the absolute bracket D in (2) is <=3p d^2 and the absolute L bracket <=2pd: bound the three quadratic terms separately by d²,d²,d²/2 and the residue term by p h²/4+(ph)²/4, and use |j-dM_d b_d/(M_d-1)|<=d. The two binomials at each higher order are <=C0 (universe and index decrease, all indices on the increasing half). Therefore
|F_d^v| <= (3d²+4d) C0/(2h) <= 2d² C0/h
since d>=9. Also K_l>=p K_(l-1), K_1>=p² and q<=m/p. From (1) the total error relative to K_1 is bounded by
sum_(l=2..E) 2p p^l [K_l/K_1+p K_(l-1)/K_1] C0
<=4p (m/K_1) sum_(l=2..E) p^l C0
<=6p (m/K_1) q C0 <=6M² C0.                                                (4)

If Z!=0, the first term of (3) has magnitude >A0/(2M²) (we may discard the extra factor p). The second has magnitude <=4p² B0, and multiplying (4) by 2p gives <=12p M² C0. Hence the sufficient conditions
A0/B0>16p² M²,   A0/C0>48p M^4                                             (5)
force Z=0. With Z=0, F_p^0=epsilon S_M(b)[w-(p-1)b/(M-1)]. If the bracket is nonzero its magnitude is >=1/(M-1)>1/M, so (4) forces L=0 under the further condition
B0/C0>6M³.                                                                (6)

We show Z=L=0 is impossible away from the middle. Put a=2b+eta, eta in {0,1}; then 2w=p eta+r-1. L=0 gives (M-1)w=(p-1)b and 2w<=p-1, so eta=0, r=2w+1 and (p-1)a=(M-1)(r-1). Substituting into Z yields
Z=(M-1)(r-1)[r-p(M-a)].
Since a>=1, r>1. A zero forces r=p(M-a); 1<=r<=p and a<=M-1 give r=p,a=M-1, precisely k=m-1, contradiction. [PrimaryZero18.lean](../sims/PrimaryZero18.lean) checks this full scalar implication.

## 4. Explicit large-band bounds

By Vandermonde and choosing the specified term of the convolution,
A0/B0 >= binom(M,ceil(a/2)),
A0/C0 >= binom(2M-2M/p,a-floor(a/p)),
B0/C0 >= binom(M-2M/p,floor(a/2)-floor(a/p)).
The first two indices are on the increasing half, the third at most (M-2M/p+1)/2 (the symmetric middle index when M-2M/p is odd). Thus comparison with smaller fixed indices is valid.

If p>=17 and a>=p, M>=p², compare the first two with binom(M,9) and binom(M,16); the last with binom(M-2M/p,7), using M-2M/p>=M/2. The product bound binom(n,l)>=(n/l)^l proves (5),(6), since
17^12>16*9^9, 17^23>48*16^16, 17^8>6*14^7.
Here a-floor(a/p)>=p-1 and floor(a/2)-floor(a/p)>=(p-3)/2. These bounds cover all k>=p² for p>=17.

If p<=13 and a>=100, M>=101, the first two ratios are at least binom(M,25), and binom(M,25)/M^4 increases for M>=51 because M^4>(M+1)^3(M-24). The value binom(51,25)=247959266474052 exceeds both thresholds in (5) at M=51 even for p=13. The third ratio is at least binom(n,16), n=M-2M/p>=M/3>=34 (integer). The ratio binom(n,16)/(3n)^3 increases for n>=34 since n³>(n+1)^2(n-15); binom(34,16)=2203961430>6*102³. This proves (6). Hence all small-prime sizes with floor(k/p)>=100 are excluded away from the middle.

## 5. Low band for unbounded large primes

Let p>=53, p<=k<p². By section 1 the only remaining group is homocyclic A=C_(p²)^R, R>=2. Write P=p^R, so M=p^(2R-1)=P²/p>=p³. Because no positive numerator term at order p² exists, equation (1) is
F_p^0 = G_0(k)+epsilon U_0(j) - P [H_p(k)+epsilon floor(j/p)].              (7)
Its right side has magnitude <=2P p³: G_0(k)+|U_0(j)|<=p^4 and H_p(k)+floor(j/p)<=p³, while P>=p².

If a>=7, C0=1. The first ratios in (5) are at least binom(M,4), binom(M,7). Using M>=p³, p>=53, the inequalities 53^4>16*4^4 and 53^8>48*7^7 imply (5), so Z=0. Since b>=3 and M>=12, B0/M>=M²/12 (use binom(M-1,3)/M, with (1-1/M)(1-2/M)(1-3/M)>=1/2). Also M²/P=M^(3/2)/sqrt(p)>=p^4>24p³. Thus B0/M>2P p³. By (7), L must vanish, contradicting section 3.

For 1<=a<=6 we use the rank bound next.

## 6. Effective p-adic rank bound and finite primary tails

Let rank R be the number of cyclic summands, m=p^S, L0=floor(log_p k), h=q/p. In (1), the constant numerator terms telescope to
m C, C=H_h(k)-H_q(k)+epsilon[floor(j/h)-floor(j/q)].
Since k>=h, this integer is strictly positive: h contributes to the weighted sum and every unweighted index also contributes to the weighted sum with weight >=j+1.

Every remaining term of (1) has a positive numerator index i, d=p^l<=k. The identity i binom(N,i)=N binom(N-1,i-1), N=m/d or 2m/d, gives v_p(binomial)>=S-l-v_p(i)>=S-L0. Its character coefficient is K_l or K_(l-1), each divisible by p^R for l>=2, and K_1=p^R for l=1. Thus each nonconstant numerator term is divisible by p^(S+R-L0) whenever R>=L0. If (1)=0, necessarily
R <= L0+v_p(C).                                                          (8)
This is a proved bound on invariant-factor rank, not a sampled group-order cutoff. Also E<=L0+1 from h<=k.

For p<=13 and p<=k<100p, enumerate every even k, E in [2,L0+1], both signs, R in [2,L0+v_p(C)] and sorted invariant-factor exponent lists of length R with maximum E, excluding only invalid/middle k and the already eliminated nonhomocyclic k<q. Evaluate (1) by (2) in exact rational arithmetic. The same procedure covers all primes 17<=p<53 with p<=k<p². [primary_tail18.py](../sims/primary_tail18.py) tests 64,192 actual group-size-sign profiles, including direct-C_p cases; rank bound at most 10, maximal S among tested profiles 48, zero survivors. This finite proof is independent of the earlier direct-summand modular certificate.

For p>=53 and 1<=a<=6 in the homocyclic exponent-two case, L0=1 and C= p a(a-1)/2+a r+epsilon b. Since 0<C<=21p+3<p², (8) forces R=2, with p|C. Hence a r+epsilon b=ell p for integer ell in [1,a]. If a=1, b=0 gives r=p, which makes k=2p-1 odd, impossible. For a=2..6 write
r=(ell p-epsilon b)/a, w=((a mod 2)p+r-1)/2.
Subtract the constant terms from (7), now M=p³,P=p². The exact equation is
sum_(i=1..a)(-1)^i binom(2p³,i) g_(a-i)
 +epsilon sum_(i=1..b)(-1)^i binom(p³,i) u_(b-i)
 +p²[p a(a-1)/2+a r+epsilon b]=0,
where g_t=(p-1)p t²/2+(p-1)t r+r(r-1)/2, u_t=(p-1)t+w. For every fixed (a,epsilon,ell) this is a rational polynomial in p (binomial with fixed lower index). It is nonzero: the last T term i=a has degree 3a+2 with nonzero leading coefficient because r has positive linear leading coefficient ell/a, whereas every other term has lower degree. Clear denominators, take primitive integer coefficients, remove powers of p. An integer prime root must divide the nonzero constant coefficient. [primary_low_polys18.py](../sims/primary_low_polys18.py) constructs all 40 polynomials exactly, maximal absolute primitive constant 170775, tests all 25 prime divisor candidates >=53 with repetitions, no roots. No prime cutoff assumed.

All possibilities have now been exhausted. The sufficiency and nonzero/odd reductions of section 1 complete the stated classification.

## Evidence and scope

[PrimaryZero18.lean](../sims/PrimaryZero18.lean) contains six scalar declarations, five with only standard axioms and one axiom-free numerical threshold check. The finite tail programs are exact Python standard-library arithmetic. The full group character argument and dominance proof are analytic and not claimed kernel-formalized. Earlier direct-C_p and cyclic proofs are preserved as distinct approaches. Independent review and scoped priority remain pending; no additional original count.
