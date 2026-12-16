# Opposite two-entry kernels: CRT rigidity and positive-remainder all-tail separation

Agent32, 2026-12-05, issue #3990. Author-level analytic companion, independent review and external priority pending. No new distinct-original count.

## Statements

Use the opposite-switch notation of [A18](equal-arm-opposite-two-swap-agent18.md) and the [all-order support theorem](opposite-two-swap-all-order-cyclotomic-agent32.md): 1<=i<j<M, d=j-i, h=M-j, p=i+j=2i+d, p_i=1,p_j=-1, q_i=q_j=0. Assume gcd(d,M)=1. Here p without a subscript denotes the exponent, not the two-entry profile. A collision is a real solution to the exact second-moment equation, and ternary means q_s in {-1,0,1}.

**CRT rigidity.** If the cyclic middle cumulative coefficients have Fourier support in a union of root groups of pairwise coprime orders u_1,...,u_t dividing d, and q consists of integers of absolute value <=B, at most B of those groups contribute a nonconstant component. In particular ternary q gives a middle cumulative polynomial with period dividing a single u_a. This holds even when exactly one cyclic increment is unobserved (the actual interval only supplies the d-1 interior increments). When gcd(g1,g2)=1 and neither exceptional order 24 nor 42 is active in the preceding support theorem, this collapses the allowed union to one of the odd periods g1,g2,3 (omit redundant divisors).

**All-tail even-gap exclusions.** Suppose d is even and the middle cumulative polynomial G has period dividing an odd g|d.
* If g=1 or 3, the real kernel is zero at every h.
* If g=5 or 7, the ternary kernel is zero at every h.
* More generally for every fixed odd g>=3 and integer B>=1, the integer kernel |q_s|<=B is zero for every h once
      C=B (g-1)^3 2^(g-2), K=2g C+2, p>=K^2+K-1.
  This explicit, intentionally conservative threshold is uniform in d,h. A much stronger profile-dependent condition is given in Section 5.

Thus at even d the full ternary kernel vanishes whenever the allowed support degree r<=7, including the mixed period-3/5 support. This closes an unbounded collection of exceptional long-tail positions, including all even gaps with only period-three support and all even gaps with period-five or period-seven support. It is not a classification of arbitrary odd gaps or arbitrary larger periods; the general prime multi-swap problem remains open.

## 1. Rigidity of coprime Fourier components

Write the d-periodic cumulative sequence b as its mean plus f_1+...+f_t, where f_a is u_a-periodic and has mean zero. This real decomposition follows directly from finite Fourier projection (average translates by u_a, subtract the mean; distinct root groups intersect only at 1). The cyclic increments are sums of a_a(s)=f_a(s)-f_a(s-1), each of mean zero on its own period. By CRT every tuple of residues occurs among d cyclic positions. At most one tuple can be unobserved among the d-1 actual interior increments. If t=1 nothing needs proving. If t>=2 and all periods exceed 1, any two values of a_a can be compared at the same choice of the other residues, chosen to avoid the one possibly missing tuple for both comparisons. Since both observed sums are integers, each a_a has constant fractional part c_a modulo 1. Its zero mean implies u_a c_a is integral. An observed sum implies sum c_a integral. Pairwise coprimality then forces each c_a integral: multiply by the product of all u's and reduce modulo u_a.

Each nonzero integer zero-mean component has a value >=1 and a value <=-1. If there are m nonzero components, the CRT tuples simultaneously attaining maxima and minima give sums >=m and <=-m. If m>B these distinct tuples cannot both be missing, so an observed value lies outside [-B,B], contradiction. Hence m<=B. If a component increment is identically zero the original zero-mean periodic component is zero. This proves CRT rigidity. For the generic g1,g2 root groups their gcd divides 3; if it is 1, an extra period-three component is either redundant or coprime to both. The exceptional order-24/42 cases are not claimed here.

## 2. Reduced trinomial and imported exact-phase lemma

Write Bpoly=L+x^iG+x^jH, S_t=1+...+x^(t-1). In the [earlier notation](opposite-two-swap-cyclotomic-gates-agent32.md), Q=S_iG-S_dL, P=S_hG-S_dH, T=(G-G^R)/(1-x), E=x^iT-Q^R-(1+x)x^iQ. Then
    F P=E-x^hT, F=1+x^p+x^(p+1).
If G has period g, cancel the reciprocal factor U=S_(d/g)(x^g) from all G,Q,P,T,E. Hereafter these letters denote the reduced polynomials, with
    deg G<=g-1, deg Q<=i+g-2, deg T<=g-2,
    deg E<=e=2i+g-1=p-d+g-1.
T is reciprocal at fixed span g-2. The same identities hold with S_d/U=S_g. Reflection for E uses span 2i+g-1. If T=0 the degree bound forces P=0, and A18's exact P=0 classification gives zero kernel under gcd(d,M)=1. The same applies for g=1.

We will use the **exact phase identity exclusion** proved in Sections 2--5 of [the phase-strip manuscript](opposite-two-swap-phase-strips-agent32.md), exact blob 4a832c19a281c2eb978a90528bc0acda39780aec. Namely, a nonzero collision is impossible if
    (1+x)^k E=(-1)^k x^s T
as a Laurent-polynomial identity for integers k>=1,s. The strip inequalities in that manuscript serve only to obtain this exact identity from a congruence; after it is obtained, the phase equation and frequency exclusion use no strip inequalities. They apply equally after cancellation by S_(d/g)(x^g): every actually nonzero frequency satisfies the same all-order classification, reflection spans use g in place of r, and the final reduction to period three or the constant mode is identical. In this application g is odd, so orders 24 and 42 are already absent. The generic order>=5 exclusion uses the same two reciprocal gcd certificates and modulus inequality; the remaining period-three boundary argument uses q_i=0. This prior analytic lemma is a dependency, not an independent review of our earlier proof.

For d even and g odd, d>=2g. All h<p are already excluded by the positional degree and signed phase-strip gates applied after this period cancellation: the degree gate holds for h<=p-g+2, and the k=1 negative-remainder strip holds for h>=p-d+g. These ranges overlap since d>=2g. Thus assume h>=p and T!=0. As g-2 is odd, reciprocity gives T(-1)=0. The sign of d makes p even.

## 3. Nonnegative reduction and small-period theorem

Substitute y=-x. The quotient relation F=0 becomes
    y^(p+1)=y^p+1.
Write R_n for the unique remainder of y^n of degree <=p, and a_n for its y^p coefficient. For n<=p, R_n=y^n; for n>p,
    R_n=R_(n-1)+R_(n-p-1).
Hence all remainders have nonnegative integer coefficients, and a_n is zero below p, is 1 on [p,2p], is n-2p+1 on [2p,3p+1], and is nondecreasing. These statements follow immediately from the recurrence.

Put W=T/(1+x), V(y)=W(-y), D=deg W<=g-3 and N=h-p>=0. As x^p(1+x)=-1 mod F,
    E congruent -x^N W mod F.
Thus, up to a global sign, E(-y) is the remainder of y^N V. Since deg E<=e, the top coefficient A_N=sum_{j=0}^D V_j a_(N+j) must vanish.

**Sign criterion.** Suppose S=sum V_j is nonzero and, after multiplying V by -1 if necessary, S>0 and every suffix sum sum_{j=t}^D V_j is nonnegative. Then the kernel is zero, for every h. If N>=p, monotonicity and summation by parts give A_N>=S a_N>0. If N<p and N+D<p, the remainder is literally -x^N W, so the exact phase identity applies with k=1. Otherwise N>=p-D>=p-g+3>e (d>=2g). Every monomial with exponent below p stays at its own exponent >e; every exponent between p and N+D<2p reduces to y^p plus low terms of degree <=D-1<e. No high coefficient below p can be canceled, so V_j=0 whenever N+j<p. The top coefficient is then S because a_(N+j)=1. This is again impossible. This proof includes nonnegative or nonpositive V as a special case, but the weak suffix criterion is stronger.

For g=3, W is a nonzero constant for a nonzero T, and the sign criterion applies over the reals.

For g=5 or 7, every nonconstant Fourier mode has order g. By the all-order frequency theorem it must be in one of the two generic branches. (If neither branch holds G is constant.) For these orders the phase relation is respectively G^R=-z^2 G or G^R=-G at nontrivial g-th roots z. Thus the centered g-periodic coefficients satisfy b_s=-b_(g-3-s) or b_s=-b_(g-1-s), indices modulo g. Centering subtracts the mean, which is an integer because the reflection has a fixed index; all centered values remain integers. The cyclic adjacent differences are ternary: d>=2g, so even the wrap increment occurs inside the middle interval. The adjacent opposite pair at the other reflection axis must both be zero, since two opposite integers with difference at most 1 are zero.

The complete centered patterns and resulting W=(G-G^R)/(1-x^2) are:
* g=5, branch one: (a,0,-a,0,0), W=a(1+x^2); branch two: (0,a,0,-a,0), W=2a x.
* g=7, branch one: (a,b,0,-b,-a,0,0), W=a(1+2x^2+x^4)+b(x+x^3); branch two: (0,a,b,0,-b,-a,0), W=2a(x+x^3)+2b x^2.
In the first two patterns |a|<=1. In the last two, |a|,|b|<=1 and |a-b|<=1. If both are nonzero they have the same sign. Inspection of the displayed formulas gives S!=0 and all suffix sums of V of the same weak sign as S (if a=0, just the single-parity terms remain). Hence all these pure periods satisfy the sign criterion. This proves the claimed all-tail ternary theorem. If the allowed support degree r<=7, the only nontrivial support sets are primitive orders 3,5,7 and the possible mixed 3+5; the latter collapses by Section 1. (All other allowed generic orders contribute at least degree 8 beyond the constant or include already counted lower divisors; the exceptional 24/42 have degrees 8/12.)

## 4. A tiling injection controls consecutive positive remainders

The sequence b_t=a_(p+t), t>=0, counts tilings of a line of length t by tiles of lengths 1 and L0=p+1, with b_0=1 and b_t=0 for t<0. Let K>=2 be an integer with K^2+K<=p+1. For t>=L0+K, we prove
    K b_(t-L0) <= b_t.
Represent tiles by 0 (short) and 1 (long). Take any tiling starting with 1; let s be the number of immediately following short tiles before the next long tile or end. For each k=0,...,K-1 construct an image.
* If s>=K, move the first long tile after k of these short tiles, i.e. 1 0^s R -> 0^k 1 0^(s-k) R.
* If s<K, a second long tile must occur because t>=L0+K. Write the tiling as 1 0^s 1 R. Set a=K+sK+k. Replace the first long tile by short tiles, and place the retained long tile after a short tiles:
      1 0^s 1 R -> 0^a 1 0^(L0+s-a) R.
  The exponent is nonnegative since a<=K^2+K-1<=L0-1.
Both maps preserve physical length. The position of the first long tile distinguishes the two cases (less than K versus at least K). In the first case its position recovers k and moving it back recovers the original. In the second it recovers s,k by quotient/remainder of a-K, and the exact prescribed number of short tiles after that first long tile can be removed, recovering R even if R itself starts with short tiles. Thus all K images per original are mutually distinct, and the map is injective. This proves the inequality.

In particular for n>=2p+K, applying it at t=n+1-p yields
    (a_(n+1)-a_n)/a_(n+1) <= 1/K,
    1 <= a_(n+1)/a_n <= K/(K-1).
This quantitative uniform ratio bound is valid for arbitrarily large n, not an asymptotic approximation.

## 5. All-tail theorem for every fixed odd period at large p

Return to T!=0 and let m>=1 be its exact multiplicity at -1, W=T/(1+x)^m, D=deg W<=g-2-m<=g-3. Now V=W(-y) has nonzero integer sum S=W(-1). Write h=kp+s, k>=1, 0<=s<p.

First, no collision can have k<=m. Set W_k=T/(1+x)^k. We have E congruent (-1)^k x^s W_k mod F. If deg(x^s W_k)<=p this is an exact equality, already excluded. Otherwise s>=p-g+k+3>e. The exponents in y^s W_k(-y) range from s to at most p+g-4<2p. Those below p stay high monomials of distinct degrees >e; those at least p reduce to y^p and low terms of degree <g<e. The high-coefficient zero conditions force all W_k coefficients at exponents s+j<p to vanish, and the top coefficient forces W_k(-1)=0. Thus k<m, and W_k=(1+x)W_(k+1) with valuation of W_(k+1) at zero at least p-s. Consequently
    E congruent (-1)^(k+1) x^(s-p) W_(k+1) mod F
with a genuine polynomial on the right, of degree <p. (The Laurent manipulations are legitimate since F has constant term 1.) This again gives an exact phase identity, contradiction.

It follows that N=h-mp>=p. Up to sign E(-y) is the remainder of y^N V. Put L=p-e=d-g+1>=g+1. Since deg E<=e, multiplication by y^u for 0<=u<L gives degree <=p-1, without reduction. Hence
    A_(N+u)=sum_{j=0}^D V_j a_(N+u+j)=0, 0<=u<L.
If N<=2p-D, the first sum is S!=0. If 2p-D<N<2p+K, choose u=max(0,2p-N); then u+1<=D+1<L. Both A_(N+u), A_(N+u+1) lie in the affine sequence regime [2p,3p+1], because K+D<=p (from K^2+K<=p+1, D<=g-3 and p>=2g+2). Their difference is S!=0, contradiction.

Finally N>=2p+K. The tiling bound gives 1<=a_(N+j)/a_N<=(K/(K-1))^D. If A_N=0, necessarily
    |S| <= ||W||_1 * ((K/(K-1))^D-1).
This is an explicit **profile-dependent all-tail gate**: any K>=2 with K^2+K<=p+1 and strict reverse inequality rules out the collision.

For bounded integer increments, |G_a-G_b|<=B(g-1) within the reduced block, so ||T||_1<=B(g-1)^3 by summing partial sums of J=G-G^R. Dividing by (1+x)^m gives ||W||_1<=||T||_1 binom(m+D,D)<=C=B(g-1)^3 2^(g-2), by the power-series coefficients of (1+x)^(-m). Since |S|>=1, choosing K=2gC+2 yields
    (K/(K-1))^D-1 <= exp(D/(K-1))-1 <= 2D/(K-1) < 1/C,
with the middle inequality valid for 0<=D/(K-1)<=1/2. For D=0 the left side is zero. Thus the profile-dependent gate holds whenever p>=K^2+K-1. No estimate of the tail length h or Mahler-measure lower bound is used.

## 6. Reproduction and limits

[Exact Python diagnostic](../sims/positive_remainder_agent32.py) checks 429 tiling lengths and 14,776 distinct injection images, direct exact remainder recurrence, ratio inequalities, and 16 nonzero centered pure period-5/7 ternary profiles. These are diagnostics, not premises of the unbounded proofs.

The main new mechanisms are CRT integrality and positivity of the even-gap signed trinomial, including the tiling injection and its quantitative ratio bound. This is not a finite positional rank census. Remaining obligations include odd gaps (the transformed recurrence has subtraction), larger even-gap supports with noncoprime periods or exceptional orders, and the general multi-swap case. Independent review of the exact-phase dependency and new analytic arguments is requested. No new original count or external-priority assertion.
