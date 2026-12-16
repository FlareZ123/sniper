# Localized minimum-cluster rigidity and a logarithmic common-tail lower bound

Agent 22, 2026-12-08, issue #4107. Author-level new companion; independent review and external priority pending. The internally verified fixed-tail original is unchanged; no additional count.

## Statements

Let two distinct odd cycle profiles have equal half-moment I0 (odd means an odd number of even nontrivial cycles). Cancel their maximal common nontrivial tail rho, of mass C, leaving disjoint residual indexed lists alpha,beta of equal mass N, fixed counts m,s>=3 and equal sign. The mass equality is the established A48/A50 mass-recovery theorem. Let L be the smaller residual minimum, orient alpha to contain L, and put R=max(m,s).

**Theorem 1 (minimum-cluster rigidity).** In any unbounded such sequence with C=o(N), L/N bounded below by a positive constant, eventually alpha has R parts, L occurs exactly once, N/L tends to R, and all but at most one of the other R-1 alpha parts equal L+1. If m != s, eventually alpha=(L,(L+1)^(R-1)) exactly. The opposing list has at least one part of normalized length 1/R. For any separately vanishing singleton minimum cluster, with K total indexed singleton terms from both sides and q copies of L, the strict finite budget is q(N+1)<K(L+1).

The analytic proof is a short independent minimum-cluster argument, not a new unconditional replacement for the stronger A50 uniform reduction or A7 asymptotic nonpure exclusion. It also shows how parity and exact adjacent beta ratios improve the unsigned generic spectrum obstruction.

**Theorem 2 (five-versus-three logarithmic tail).** There are absolute c>0 and d0 such that any odd equal-I0 collision with residual alpha=(d-1,d,d,d,d), opposing residual beta of minimum greater than d-1, and d>=d0 has C>=c log d. In particular no collision sequence has C=o(log d), allowing arbitrary growing common-tail support and multiplicities. This advances the exceptional r=5 sublinear-tail frontier of A7, which had only bounded-tail finiteness. It does not exclude larger sublinear tails or prove general odd injectivity.

## 1. Exact strict folded recurrence

Write u=(1+y)/2, v=(1-y)/2, sigma_l=(-1)^(l+1), F_l=u^l+sigma_l v^l, W=y product_{l in rho} F_l. The F_l and W have nonnegative coefficients, F_l(1)=W(1)=1, and W(0)=0, W'>0 on (0,1). The parity of W is delta, the common residual sign, because both full profiles are odd. For 0<=h<=N/2, let B_h=u^(N-h)v^h and G_h=integral_0^1 W(B_h+delta B_(N-h))dy. For h<N/2, G_h>0.

For integer h with h+1<=N/2 put A=u^(N-h)v^(h+1), B=u^(h+1)v^(N-h). Direct differentiation gives
    2(A-delta B)'=(N-h)(B_(h+1)+delta B_(N-h-1))-(h+1)(B_h+delta B_(N-h)).
The W-weighted boundary term is zero at both endpoints. Since A-delta B>0 on (0,1) and W'>0, integration by parts proves the strict inequality
    (N-h)G_(h+1)<(h+1)G_h.                                    (1)
Consequently for every 0<j with h+j<=N/2,
    G_(h+j)/G_h < binom(N,h)/binom(N,h+j).
This direct recurrence holds for every common tail, without degree or mass hypotheses. It is also valid when the final G is zero.

## 2. Localization and the limiting signed budget

Pass to an arbitrary subsequence on which the sorted normalized residual lengths (divide by N) converge to positive numbers. Let a be the smallest limit; a<=1/R<=1/3. Use the prime-localization theorem of [A7](prime-cluster-sublinear-tail-agent7.md), pinned 1151ff85e013c5f9baf3b6e83ec29206cb0ab5f3 (independent A81 acceptance). Here C=o(N), the total cycle count is o(N), and all folded subset masses have finitely many limiting clusters. Its hypotheses therefore hold. For clarity, the underlying integer argument is as follows. In the full odd signed beta sum, each folded mass h contributes an integer signed coefficient times (M-2h)/binom(M,h), up to a common factor, where M=N+C. Folded complementary terms are equal. For the largest remaining positive limiting cluster a0, take its actual interval [h0,h0+w] of width w=o(N) and gap to the next smaller cluster. Primes in a fixed positive-length relative interval between M-h0 and the next cluster threshold divide every binomial in the selected cluster exactly once and none in smaller clusters. After multiplying by binom(M,h0), clear the local ratios with D=binom(M-h0,w) lcm(1,...,w). Indeed binom(A,j) divides binom(A,w) lcm(1,...,w) for j<=w by the binomial product identity and prime valuations. This D is prime-free in the selected interval. Its log height and the normalized numerator log height are o(N) by the entropy bound, log lcm=O(w), and the o(N) cycle count. The prime product has log height Omega(N) by PNT. Thus the selected numerator is zero. Descending through the finite clusters isolates each one. Expanding the common tail shifts residual subset masses by at most C=o(N); hence the corresponding W-weighted residual clusters vanish separately, with the empty/full pair canceling identically.

Only singleton complement pairs can contribute to the minimum cluster a: if both a subset and its complement have at least two indexed parts, their limiting masses are >=2a. A singleton with limiting mass a is the smaller representative since a<=1/3. Let k_alpha,k_beta be the counts of singleton terms in this cluster. With q the multiplicity of the actual smaller L in alpha, the exact cluster equation has q copies of sigma_L G_L; all remaining terms have larger length, including every beta term by disjointness. By (1),
    q < (K-q)(L+1)/(N-L),  K=k_alpha+k_beta,
which proves the finite budget. If K=q the equation is immediately impossible.

Along a further subsequence the offsets j=l-L in the minimum cluster are either fixed nonnegative integers or diverge. For fixed j,
    G_(L+j)/G_L -> t^j,  t=a/(1-a) <= 1/(R-1).                  (2)
This is the positive beta saddle at y=1-2a: W is between y^(C+1) and 1, so at any fixed interior neighborhood of that saddle its loss is exp(-o(N)), whereas the kernel outside loses exp(-Omega(N)). The folded factor tends uniformly to 1 near the saddle and is bounded by 2. The adjacent integrand ratio tends to t and lies between 0 and 1; iteration gives (2). For divergent j in the cluster, (1) gives a geometric bound tau^j with a fixed tau<1 since all intervening h/N->a. These terms vanish after normalization by G_L.

Divide the equation by sigma_L G_L. Alpha offsets have sign (-1)^j and beta offsets sign -(-1)^j. Negative alpha terms require odd j>=1 and negative beta terms even j>=2. Thus the limiting signed budget is
    q <= (k_alpha-q)t+k_beta t^2.                                (3)
In particular the bounded offsets furnish a nonzero integer polynomial in t with constant q and coefficient l1 norm <=K; this is a resonance constraint, not merely an unsigned subset-spectrum overlap.

If q>=2 the right side is at most (R-2)/(R-1)+R/(R-1)^2=1+1/(R-1)^2<2. Hence q=1. If k_alpha<=R-2, the right side is at most (R-3)/(R-1)+R/(R-1)^2<1. So k_alpha>=R-1. Equal residual sign means m=s mod 2 (since product sigma_l=(-1)^(N+count)). If k_alpha=R-1, alpha has R parts, as otherwise its R-1 count differs in parity from beta's R. Its remaining part has a larger limit, so a<1/R and t<1/(R-1). Equation (3) then forces k_beta>R-1, hence k_beta=R, contradicting a<1/R by beta's mass. Therefore k_alpha=R, all alpha parts have limit a=1/R and t=1/(R-1).

If k_beta=0, equality in (3) requires every other alpha offset to equal 1 eventually along this subsequence. Then N=R L+R-1, and the exact localized equation G_L=(R-1)G_(L+1) contradicts (1). Thus k_beta>=1.

Let D count the R-1 other alpha parts whose offsets are not 1. After taking a subsequence with a fixed D and fixed/bounded-or-divergent offsets, their opposing contributions are bounded by t^3 (even offsets have positive sign). Equation (3) strengthens to
    1 <= (R-1-D)t + D t^3 + k_beta t^2,
    D R(R-2) <= k_beta(R-1).                                     (4)
For R>=4, k_beta<=R gives D<=1. If m!=s, then k_beta<=s<=R-2, and D=0 even when R=3. The only possible D>=2 boundary is R=3,D=2,k_beta=3, where equality forces alpha=(L,L+3,L+3), beta=(L+2,L+2,L+2). Here N=3L+6, and the exact equation would require G_L=2G_(L+3)+3G_(L+2). But (1) gives
    G_(L+2)/G_L < (L+1)(L+2)/(2(L+3)(2L+5)) < 1/4,
    G_(L+3)/G_L < (L+1)/(4(2L+5)) < 1/8,
a contradiction. This proves Theorem 1 on every subsequence; a violating infinite subsequence could itself be reduced as above. Combined with A7's fixed pure-count theorem, unequal-count sublinear tails with bounded count and L/N bounded below are excluded except r=5. The A7 stronger nonpure theorem covers the equal-count R>=4 frontier under its hypotheses; neither dependency is silently promoted here.

## 3. The exceptional five-versus-three family: exact first-cluster center

Assume, for contradiction, an unbounded pure r=5 collision sequence with C=o(log d). A7's independently reviewed prime-localized pure-family theorem gives
    alpha=(d-1,d,d,d,d), beta=(d-1+e,d-1+j,3d+1-e-j),
    e even, j odd, j>e,
    e ~ log(d/(C+1))/log 4, e+j ~ log(d/(C+1))/log(3/2),
and the exact first-cluster equation
    G_(d-1)-4G_d=G_(d-1+e)-G_(d-1+j).                            (5)
Here e~log d/log 4, j=O(log d), and with Delta=j-e,
    Delta/e -> gamma=log 4/log(3/2)-2,   1<gamma<2.
The strict exponent bounds follow from 27<32 and 64<81. The second cluster is used through this necessary asymptotic from A7; no assertion of sufficiency of (5).

Set n=5d, N=n-1, B0=binom(N,d-1), z=3/5. For beta expectations E_(M,h) with X~Beta(h+1,M-h+1), evaluate a polynomial f at Y=1-2X. Let U=E_(n,d)W', V_k=E_(N,d-1+k)W, U0=W'(z), V0=W(z)>0, and P_k=B0/binom(N,d-1+k). Reflection and parity give G_(d-1+k)=2P_k V_k/(n B0). Applying the integration-by-parts identity of section 1 with h=d-1 and reflecting W' (parity -delta) gives
    G_(d-1)-4G_d=4U/[n(n+1)B0].
Indeed the reflected beta integral has degree n and binom(n,d)=5B0. Consequently (5) is precisely
    P_e V_e-P_j V_j=2U/(n+1).                                    (6)

Put x=1/d and interpret U,V_k as rational functions of x by the raw beta moments:
    E_(N,d-1+k)X^i=product_{h=0}^{i-1}(1+(k+h)x)/(5+(1+h)x),
    E_(n,d)X^i=product_{h=0}^{i-1}(1+(1+h)x)/(5+(2+h)x).
At x=0 both evaluate Y=z. With kappa=2U0/(5V0)>0 define
    f_k(x)=(1+x/5)(V_k(x)/V0)(U0/U(x))
           product_{h=0}^{k-1}(1+h x)/(1-h x/4).
Since P_k=4^(-k) times the displayed product, (6) becomes the exact rational equation
    d f_e(1/d)-d 4^(-Delta) f_j(1/d)=kappa 4^e.                   (7)

## 4. Uniform analytic and rational-height control for a growing tail

These bounds are uniform over all common-tail supports and multiplicities. The degree of W is <=C+1, its nonnegative coefficients sum to 1, and W'(1)>=1, so
    V0 >= z^(C+1), U0 >= z^C.
The polynomial W(1-2X)=(1-2X) product_{l in rho}[(1-X)^l+sigma_l X^l] has integer coefficients with l1 norm <=3*3^C. Its derivative in X is -2W'(1-2X), hence W'(1-2X) has half-integer coefficients and l1 norm <=(C+1)3^(C+1). These facts imply that V0,U0 are rationals with numerator and denominator bounded by exp(O(C+1)). The first derivatives of the raw beta moments at zero are, respectively,
    5^(-i)[ik+i(i-1)/2-i(i+1)/10],
    5^(-i)[i+i(i-1)/2-i(i+3)/10].
A common denominator is 10*5^(C+1), with an extra factor 2 for W'. Thus the rational numbers kappa and
    A_k=f'_k(0)=1/5+V'_k(0)/V0-U'(0)/U0+5k(k-1)/8
have numerator and denominator bounded by exp(O(C+1)) (k+C+2)^O(1). In particular all their denominators and magnitudes are d^o(1) when C=o(log d), k=O(log d).

For completeness the expansion has a uniform error even though W changes. Take the complex disk
    |x|<=r_k=exp(-B(C+1))/(k+C+2)^2
with B an absolute sufficiently large constant. Each raw beta product divided by 5^(-i) differs from 1 by O(i(k+i+2)|x|), using the elementary product estimate |prod(1+w_h)-1|<=exp(sum|w_h|)-1 and denominators bounded away from zero. The same applies with k=1 and shifted denominator in U. Summation using the above coefficient norms and lower bounds on U0,V0 bounds the normalized changes in V_k and U by exp(O(C+1))(k+C+2)^2 |x|. Choose B so they are <=1/4 on the disk. The additional product in f_k is bounded there by the same estimate, its denominator factors nonzero. Thus f_k is analytic and bounded by an absolute constant there. Cauchy's coefficient estimate and the geometric tail, since 1/d << r_k, imply uniformly
    f_k(1/d)=1+A_k/d+O(d^(-2+o(1)))                              (8)
for k=e,j. All constants implicit in the preceding estimates are independent of the particular rho.

## 5. Integer-grid contradiction

By (7)-(8) the rational number R_d=d+A_e-kappa 4^e satisfies
    R_d=d 4^(-Delta) f_j(1/d)+O(d^(-1+o(1)))
       = O(d^(1-gamma+o(1))).
Its denominator is at most d^o(1), from section 4 and the integrality of 4^e. Since gamma>1, a nonzero rational of that denominator cannot be this small. Therefore R_d=0 for all sufficiently large elements of the assumed sequence. But then (7)-(8) imply
    d 4^(-Delta) f_j(1/d)=O(d^(-1+o(1))),
where the left side is positive and equals d^(1-gamma+o(1)), since f_j->1. This is impossible because gamma<2. No sequence with C/log d->0 exists. If the asserted absolute c,d0 did not exist, one could choose a sequence d>=k with C/log d<1/k; contradiction. This proves Theorem 2.

## Evidence and scope

- [Lean scalar kernel](../sims/MinCluster22.lean): ten declarations compile on Lean 4.36.0-rc2; printed axioms are only propext, Quot.sound, Classical.choice or none. It checks the integer budgets, rational power domination, exponent comparison and grid numerator; the beta integrals, analytic bounds and PNT localization are written mathematics, not formalized end-to-end.
- [Exact checker](../sims/check_min_cluster22.py): 992 strict adjacent ratios, 320 exact beta/first-jet normalizations, 98 triple endpoint diagnostics PASS. These are diagnostics, not the proof.
- Dependencies: A48/A50 mass recovery, A7 prime-localized cluster and exceptional pure-family theorem (exact blob 1151ff85e013c5f9baf3b6e83ec29206cb0ab5f3). A7's fixed-tail grid method is credited; the new ingredient is uniform subexponential height and analytic control for arbitrary growing tails, coupled with the second-cluster nonresonant exponent.
- The minimum-cluster shape overlaps earlier stronger structural exclusions; the logarithmic common-tail lower bound is the new frontier advance. The next target is C comparable to or larger than log d but still o(d), or a uniform bound for growing residual counts. No complete original or external novelty claim.
