# Unique-involution singleton designs: direct order-p summands

Agent 18 — 2026-12-09 — issue #4276. Author-level companion theorem; independent review and external priority not established.

## Results

Let p be odd, A a finite abelian p-group of exponent q=p^E, E>=2, m=|A|, G=C2 x A. Delete 0 and the unique involution, leaving U=C2 x (A minus {0}). A positive singleton design means that the k-subsets of U of prescribed sum (sigma,t) have common positive replication. Reduce to 2<=k<=m-1 by complementation.

**Theorem 1.** If A has a direct C_p summand, for t=0 a positive singleton design exists exactly for even k<p or k=m-1 (either sigma). Odd k is excluded by the general odd-size theorem [A83](c2-odd-all-odd-small-even-agent83.md), blob b26e829c8be5648a3c11e4335d869e4d88ae0eee.

**Theorem 2.** For any nonhomocyclic A (at least two distinct cyclic summand exponents), the entire reduced band k<q is classified: precisely even k<p, t=0. The nonzero-target exclusion in that band is [A83's primary-exponent theorem](c2-odd-primary-exponent-prime-square-agent83.md), blob 60cc234eb583f56e6ea0db6c25bfec6caf354c28. The proof here supplies the new zero-target exclusion. Theorem 1 does NOT claim exclusion of t!=0 at k>=q.

## 1. Character comparison

Write k=2j, epsilon=(-1)^sigma. Translation by the involution gives equal replication in the two layers. Let T_u count k-subsets of the two labeled copies of A minus {0}, forced to contain (0,u), with projected sum zero, ignoring parity. Let R_u count j-subsets of A minus {0}, forced to contain u, with sum zero. Switching a singleton other than the forced point cancels the parity-signed count unless all fibers are doubled; consequently 2r_u=T_u+epsilon*(-1)^j R_u. The same reduction with targets t and t/2 works for general t. At zero target every even k is nonempty: choose j disjoint inverse pairs and pick one copy of each element, adjusting layer parity. At k=m-1 the complement preserves the sum and exchanges containment, giving uniformity. For k<p the character formula below has only its constant numerator terms; every nonzero point has order at least p, hence uniformity.

For a character eta of order d=p^i the full product is (1+z^d)^(m/d); deletion of 0 divides by 1+z. For T use two copies, hence square this expression, and force a point by multiplying by z eta(u)/(1+z eta(u)); for R use one copy and the same forcing. Substitute z=-y; the sign (-1)^j of R is absorbed and replace eta by eta^2 (a permutation) so that its forced exponent is 2h. Both forced contributions have a common negative sign after multiplying the R contribution by epsilon. Define
H_l(K)=floor(K/l)*(K+1)-l*floor(K/l)*(floor(K/l)+1)/2.
For T the weight of an admissible forced exponent h is K-h+1; for R it is 1. Orthogonality on A/p^i A gives the exact-order character sum
K_i 1_(hu in p^i A) - K_(i-1) 1_(hu in p^(i-1) A),
where K_i=|A[p^i]|, K_0=1. The factor 2 on h in R does not change membership. All formulas use integer arithmetic before division by m.

Choose generators e,g of direct summands of orders p^f and p^E, f<E. Compare u=e, v=e+p^(E-f-1)g. For v_p(h)<f both points multiplied by h have height v_p(h); for v_p(h)=f the first is zero and the second has height E-1; for v_p(h)>f both are zero. Thus their exact-order character sums differ only at d=q, by m for h divisible by p^f but not p^(f+1). For k<q only the constant numerator terms occur at that order. If k>=p^f, the weighted T sum over these h is strictly larger than the unweighted R sum at j: all R indices have weight >=j+1 and h=p^f contributes positively even if R is empty. Uniformity is impossible for either epsilon. For p<=k<p^f let B=p^floor(log_p k) A. All nonconstant numerator terms have d<=k and are invariant under u->u+B; B has elements of orders p and p^2 because E>f. The constant numerator term at t=0 is, up to a common constant, minus sum_(1<=h<=k,hu=0)(k-h+1+epsilon*1_(h even)). Between these two points the sum strictly decreases, since all weights are nonnegative and h=p contributes strictly. This proves Theorem 2.

## 2. Height equalities for a direct order-p summand

Now take f=1 and k>=q. Compare u_i=p^i g and v_i=u_i+e, i=1,...,E-1. For p|h their multiples coincide. For p not dividing h, membership in p^l A differs precisely for 1<=l<=i. The exact-order character differences are K_l-K_(l-1) for 1<=l<=i (here set K_0=0 in this difference only) and -K_i for l=i+1. Define G_p(K)=H_1(K)-H_p(K), U_p(K)=K-floor(K/p), and for d|q, d>=p,

F_d = sum_(a>=0,da<=k) (-1)^a binom(2m/d,a) G_p(k-da)
    + epsilon sum_(b>=0,db<=j) (-1)^b binom(m/d,b) U_p(j-db).

The replication differences, after multiplication by -m, are the corresponding linear combinations of F_d. Because K_i>0, the i=1 equality implies F_p=F_(p^2), and induction over i gives F_p=F_(p^2)=...=F_q. For E=2 the comparison e versus e+g also forces F'_q=0, where F'_q is the same formula as F_q replacing G_p by H_p-H_(p^2) and U_p by floor(K/p)-floor(K/p^2).

## 3. Closed binomial formulas

For d>=p dividing q put M=m/d, a=floor(k/d), b=floor(j/d)=floor(a/2), X=k+1, R=X-da, c_l(X)=(X mod l)*(l-(X mod l)), S_N(a)=(-1)^a binom(N-1,a). Here M>=p, 0<=a<=M-1, 1<=R<=d. The following formula is exact:
2p F_d = S_(2M)(a) Z_d/[(M-1)(2M-1)] + 2 epsilon S_M(b) L_d,
Z_d=(M-1)[(2M-1)((p-1)R^2-c_p(X))-2a(p-1)dR]-(p-1)d^2 a(M-a),
L_d=(p-1)(j-dMb/(M-1))+(j mod p).

Indeed G_p(K)=((p-1)(K+1)^2-c_p(K+1))/(2p), U_p(K)=((p-1)K+(K mod p))/p. Since d is a multiple of p, the residues are unchanged in the sums. Use the alternating binomial partial sum S_N(a) and its first and second factorial moments S_N(a)Na/(N-1) and S_N(a)Na(a-1)/(N-2), respectively, obtained by absorbing the factorials and applying Pascal. Expanding yields the displayed Z and L. For E=2 the analogous expression for 2p^2 F'_q has Z'_q=Z_q+(M-1)(2M-1)[(p+1)c_p(X)-c_(p^2)(X)] and L'_q=(p-1)(j-dMb/(M-1))-p(j mod p)+(j mod p^2), from the corresponding H_p-H_(p^2) identity.

## 4. Domination

If d=p or p^2 and dp<=q, set A0=binom(2M-1,a), B0=binom(M-1,b), C0=binom(2M/p-1,floor(a/p)). The R binomial for dp is <=B0 (embed subsets by adding fixed elements). The formula gives |Z_d/[(M-1)(2M-1)]|<=3pd^2 and |L_d|<=2pd; the same bounds apply with dp in place of d. For F_d=F_dp the error against the leading Z_d term is thus at most 8p^4 B0+4p^7 C0. If nonzero, its magnitude is >A0/(2M^2). Hence Z_d=0 whenever
A0/B0>32p^4 M^2, A0/C0>16p^7 M^2.
Vandermonde gives lower bounds binom(M,ceil(a/2)) and binom(2M-2M/p,a-floor(a/p)), respectively; the indices are on the increasing half. For p>=17 and a>=p, M>=p^2, compare with binom(M,9) and binom(M,16), using binom(M,l)>=(M/l)^l and the inequalities 17^10>32*9^9, 17^21>16^17. (For the second bound use M^14>=p^28 and divide by p^7.) For p<=13 and a>=50, M>=51, both ratios are >=binom(M,25); binom(M,25)/M^2 increases for M>=51, and the inequality holds at 51 even for p=13. Thus for E>=3 and k>=q both Z_p=Z_(p^2)=0, except p<=13 and floor(k/p^2)<50. For E=2 the same bounds force Z_p=0 when p>=17 or floor(k/p^2)>=50.

For E=2, F'_q=0 and |L'_q|<=2pd=2p^3; hence A0/B0>8p^3 M^2 suffices for Z'_q=0. For p>=211 and a>=20 use binom(M,10)>= (M/10)^10, M>=p, and 211^5>8*10^10. For p<211 and a>=50 use binom(M,25)/M^2 at M=51. All numerical comparisons appear in the Lean scalar core.

## 5. Modular obstruction

Let M1=m/p, a1=floor(k/p), r=X-pa1. Then Z_p=p Z with
Z=(M1-1)[(2M1-1)r(r-1)-2a1(p-1)r]-(p-1)p a1(M1-a1).
At r=1, Z<0; at r=p it factors as p(p-1)(M1-1-a1)(2M1-1-a1), zero only at the middle. At r=p-1 it is (p-1)(a1-2M1+1)[pa1-(p-2)(M1-1)], nonzero. Thus away from the middle a zero requires 2<=r<=p-2. Reduction modulo p gives 2b0=r-1+delta*p, where a1=pc+b0, 0<=b0<p, delta in {0,1}. Put R=r+pb0 and X=p^2 c+R.

When E>=3 the two zeros are impossible by the exact arithmetic lemma of [the prior cyclic prime-power theorem](cyclic-power-singleton-agent18.md) section 5, blob 2bf0e8784d9ca3196a0d2afed869a844a5797321; it depends only on m=p^S with S>=3 and the displayed polynomials, not on cyclicity. For clarity the elimination uses M=m/p^2 and
V=2(R-pr), U=-2p^2r^2+2R^2+2(p+1)c_p(X), W=2r^2+p(r^2-3r-2b0*r)-p^2b0^2+p^3b0.
Subtracting the two zero equations gives VX=UM+W. The digit relation yields p^2|U and p^3|(p-1)X^2-c_p(X). Hence VX=W mod p^3 and
16[(p-1)W^2-c_p(X)V^2] = 32p^2 r^2(r-1+2delta)^2 mod p^3,
contradicting 0<r,r-1+2delta<p. The prior Lean core verifies this scalar lemma.

For E=2 use instead Z'_q. The digit relation gives
C=(p+1)c_p(X)-c_(p^2)(X)=p^2(delta*r+b0^2-pb0),
(p-1)R^2-c_p(X)=p^2(2b0*r+(p-1)b0^2-delta*r).
Expanding Z_q gives
Z_q-[(p-1)X^2-c_p(X)]
=(2M^2-3M)[(p-1)R^2-c_p(X)]-(p-1)M(X-R)(p^2+2R).
Since p|M and p^2|(X-R), the right side is divisible by p^3. The first Z_p=0 again implies p^3|(p-1)X^2-c_p(X); thus Z_q=0 mod p^3. If Z'_q=0, the factors M-1 and 2M-1 are units modulo p, so p divides delta*r+b0^2. But four times this residue is (r-1+2delta)^2 modulo p, impossible. HeightSingleton18.lean checks the polynomial and modular implications, using the ordinary prime divisor property as an explicit premise.

## 6. Exhaustive finite arithmetic tails

All unbounded remainders are reduced before computation.

**Small primes.** For p in {3,5,7,11,13}, p^2<=k<50p^2, m=p^(h+2), h>=1, use F_p=F_(p^2). Let ell=floor(log_p floor(k/p)). For h>ell, N in {M,2M,pM,2pM}, M=p^h, and 1<=i<=floor(k/p), the exact expansion
(-1)^i binom(N,i)=-(N/i) product_(1<=l<i)(1-N/l)
differs from -N/i by a rational of p-adic valuation >=2h-2ell. Constant terms cancel. The coefficient of M in F_p-F_(p^2) is
L=2[sum G_p(k-p^2 i)/i - p sum G_p(k-pi)/i]
 +epsilon[sum U_p(j-p^2 i)/i - p sum U_p(j-pi)/i],
where each sum ranges over positive i with nonnegative argument. L<0 for either sign: the first deficit has magnitude at least 2(p-1)sum G_p(k-pi)/i, greater than the second deficit (<=p sum U_p(j-pi)/i; compare corresponding terms and note strict positivity). Therefore equality requires h<=max(ell,v_p(L)+2ell). Exact harmonic sums and the closed formulas test this finite range, excluding the middle by design. There were 18,272 signed profiles and 72,960 trials, zero hits; maximum h bounds 14,10,9,8,8, respectively.

**Moderate primes, E=2.** For 17<=p<211 and 1<=c=floor(k/p^2)<50, Z_p=0 is necessary. For each a1 from p through 50p-1 set r=(2a1+1) mod p, retain 2<=r<=p-2 and even k. The equation Z=0 is a quadratic in M1 with coefficients
A=2r(r-1),
B=-3r(r-1)-2a1(p-1)r-p(p-1)a1,
C=r(r-1)+2a1(p-1)r+p(p-1)a1^2.
Use exact square discriminants, integer roots, M1>=p^2 a power of p and k<pM1-1. 99,617 quadratics have no admissible root.

**Large primes, E=2.** For p>=211 the remaining top digit is 1<=c<=19. When m=p^3, the scalar Z=0 is precisely the cubic residual of the earlier cyclic theorem, section 6, with its finite divisor certificate (not a new search). For m>=p^4, M1>=p^3 and the zero equation, using a1<p(c+1), gives
r(r-1) < 2(c+1)r/p+(c+1).
This follows by dividing Z=0 by (M1-1)(2M1-1) and bounding M1-a1<=M1. It implies r<=5 since c<=19,p>=211. The congruence p^3|(p-1)X^2-c_p(X) and digit relation, expanded modulo p^3, imply p|[3r^2-(2+4delta+8c)r-1] (the cubic digit identity in the earlier Lean core). The bracket is nonzero since r>=2. Enumerate c=1..19,delta=0,1,r=2..5 and prime divisors p>=211 of the bracket, apply the quadratic test above with M1>=p^3. Five digit candidates, three parity-admissible quadratics, zero admissible roots. This exhausts the tails and proves Theorem 1.

## Evidence and scope

Reproducer: [height_singleton_certificate18.py](../sims/height_singleton_certificate18.py). Lean: [HeightSingleton18.lean](../sims/HeightSingleton18.lean), Lean 4.36.0-rc2, ten scalar declarations; the character and dominance proofs remain analytic. The prior scalar cubic certificate and general odd-size/nonzero-small-target lemmas are explicitly linked above. No claim is made for homocyclic non-elementary groups or for nonzero targets in the high band. No additional original-problem count. Independent review should reconstruct the height equalities, strict domination and finite-bound argument.
