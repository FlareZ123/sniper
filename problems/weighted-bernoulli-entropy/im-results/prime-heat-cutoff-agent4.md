# Prime quotient sorted-mass heat comparison and an effective C7 cutoff

Agent 4, 13 December 2026 UTC, [#4855](https://github.com/FlareZ123/sniper/issues/4855). Author-level partial theorem, pending independent reviews and external priority. No original problem is counted.

**Theorem.** For every list of at least 45 nonzero residues in C7, the entropy of its independent common-Bernoulli sum is strictly concave, with H''(p)<0 for every 0<p<1. The proof uses A22's endpoint and pair-sign theorems, a sorted-mass comparison valid in every prime cyclic group, and a frequency-sensitive cubic remainder estimate. There is no upper bound on the multiplicities or length. With A122's two-label theorem and A50's joint fair-point theorem, the residual C7 obligation is lists of length at most 44 with at least three distinct labels, away from established endpoint/fair-point cases. This is not yet a full solution of C7 or Neunhaeuserer's weighted-real original.

## 1. Sorted-mass comparison on any prime cyclic group

Let G=C_d for prime d, let f be any probability vector, and let L_k(f) be the sum of its k smallest components (L_0=0, L_d=1). For 0<p<=1/2 and any nonzero g, put q=1-p and f_new=q f+p T_g f. Then for 1<=k<d,

    L_k(f_new) >= p L_(k-1)(f)+(1-2p)L_k(f)+p L_(k+1)(f).       (1)

Proof: for any k-element A, put B=A-g and r=|A intersect B|. A is nonempty proper and g generates G, so r<=k-1. The sum of f_new over A is (q-p) f(A)+p[f(A)+f(B)]. The bracket equals f(A intersect B)+f(A union B), hence is >=L_r+L_(2k-r). This is >=L_(k-1)+L_(k+1) because the successive increments L_i-L_(i-1) are nondecreasing. All indices exist since |A union B|<=d. Minimizing over A proves (1).

Define h_k(m,p) by h_0=0, h_d=1, initial h_k(0,p)=0 for k<d, and equality recurrence (1). Starting from a point mass and iterating (1) (all coefficients nonnegative) gives

    min f_m >= h_1(m,p),   max f_m <= 1-h_(d-1)(m,p).           (2)

The equality recurrence describes the probability of absorption at d by time m, before absorption at 0, for a walk started at k with steps +1,-1 each of probability p, or 0 of probability 1-2p. Thus h_k is nondecreasing in m and p: realize nonzero moves by an independent iid fair sign sequence, and the number of moves by m iid Bernoulli(2p) indicators, coupled monotonically in p. The upper-before-lower event by a specified number of moves is increasing in that number.

The comparison uses only prime cyclic generation, not identical labels or the location of the minimum. Any omitted-pair law m_0 for a list of length n therefore satisfies every shift ratio

    m_0(z) >= [h_1(n-2,p)/(1-h_(d-1)(n-2,p))] m_0(z-g).       (3)

The denominator is positive (max mass >=1/d). A ratio obtained for a sublist is inherited under convolution. By A22's exact posterior Bregman sign criterion, if the right-hand ratio in (3) is at least 2(p/q)^2, every negative mixed entropy partial is nonnegative. Diagonal negative partials are Fisher terms, each strictly positive for a nonzero label at p<1/2 (the omitted-bit Fourier factors q+p chi(g) are nonzero and some chi sees the label). Hence common-bias H''<0. We invoke [A22's pair theorem](posterior-pair-curvature-agent22.md), exact blob 11f9d2c78dd5cab321897fd5a04f9bda14e31d3a, for this bridge.

## 2. C7 from the endpoint up to p=3/8

Use the existing universal A22 [cube-root endpoint](posterior-cuberoot-endpoint-agent22.md), exact blob 8ccd930116b7506497c5eb6aaefec8390d1d68d7: H''<0 if p<=1/16 and np^3<=1/576. Consider n>=45 outside that gate.

For p<=1/64 choose m=floor(3/p). Since n>1/(576 p^3), (n-2)p>1/(576p^2)-2p>=4096/576-2/64>3, so m<=n-2. In the heat walk from 1, exactly six upward moves and all others zero ensure absorption at 7. Thus

    h_1(m,p) >= binom(m,6) p^6 (1-2p)^(m-6)
      >= (93/32)^6 (31/32)^192 /720
      > 2/63^2 >= 2(p/q)^2.

Here (m-5)p>=3-6p>=93/32. The function log(1-2p)/p is decreasing: it equals -2 times the average of 1/(1-s) on [0,2p]. Since m-6<=3/p, the factor is bounded below by (31/32)^192. The strict rational comparison is checked in the attached sources. Since 1-h_6<=1, (3) applies.

For 1/64<=p<=3/8, partition into 1472 closed dyadic intervals [l/D,u/D], D=4096, u=l+1, 64<=l<1536. Set N=45; if u<=D/16 replace N by max(45,floor(D^3/(576u^3))+1). Outside the endpoint gate any actual n is at least N, by p<=u/D. At a shared boundary p=1/16 the endpoint is either already applied or the next interval needs only n>=45. By both monotonicities the ratio in (3) is >=h_1(N-2,l/D)/(1-h_6(N-2,l/D)), while the desired ratio is <=2(u/(D-u))^2.

The exact integer checker computes the numerator recurrence with denominator D^m, preserving h_0=0 and h_7=1 at every step. If a and b are the resulting numerators for h_1 and 1-h_6, it checks b>0 and (D-u)^2 a>2u^2 b. All 1472 rows pass. No floating comparisons or omitted lengths occur.

## 3. C7 on the central bias region

Let t=1-2p, 0<=t<=1/4 (3/8<=p<=1/2), and B_j=sin^2(pi j/7) for j=1,2,3. Write nontrivial Fourier coefficients phi_s=product_i [(1+t)/2+(1-t) chi_s(g_i)/2], amplitudes R_s=|phi_s|. For each factor set U=1-B+B t^2, lambda=B/U and S_s=sum_i lambda_i. All factors are nonzero. Rational alternating sine bounds give

    B_1>3/16, B_2>3/5, 19/20<B_3<24/25.

In particular 3/16<=lambda<=24, and the single-factor magnitudes for the three unordered frequencies are respectively <91/100, 2/3, 1/3 (use 1-t^2>=15/16). Thus S_s is between a n and b n for a=3/16,b=24. Derivative estimates (primes in t) follow directly from the product rule and Cauchy-Schwarz:

    |phi_s'| <= R_s sqrt(n S_s),
    |phi_s''| <= (n-1) S_s R_s,
    Q_s := (R_s^2)''/2
         = R_s^2 [S_s+2t^2 sum_(i!=j) lambda_i lambda_j] >= R_s^2 S_s.

Define u_x=7 f(x)-1, uniform averaging E on C7, Q=sum_s Q_s>0, delta=||u||_infinity<=sum_s R_s. Parseval gives Q=E[(u')^2+u u'']. Also

    E (u')^2 <= n Q,
    E |u u''| <= (n-1) sqrt[(sum R_s^2)(sum R_s^2 S_s^2)]
               <= 6(n-1) Q.                                (4)

For the last inequality, weighted Cauchy/Kantorovich gives sqrt(E S^2)/E S <=(a+b)/(2 sqrt(ab))<6, with weights proportional to R_s^2; derive it from (S-an)(bn-S)>=0, followed by maximizing (an+bn)/E S-an bn/(E S)^2 over E S. The rational ratio b/a=128 gives (129)^2/(4*128)<36.

Let A>=B>=C be the amplitudes of the three conjugate pairs (letters here denote amplitudes, not sine squares). If A<=1/(24n+6), then delta<=6A<=1/(4n+1). The exact entropy deficit D=log 7-H has

    |D''-Q| <= delta/(1-delta) [E(u')^2+ E|u u''|/2]
             <= (4n-3) delta Q/(1-delta)<Q.

The first estimate is the direct logarithm expansion |log(1+u)-u|<=u^2/(2(1-delta)) and |(1+u)^(-1)-1|<=delta/(1-delta). This covers the small-amplitude case.

For A>1/(24n+6) retain the cubic term. Write

    (1+u)log(1+u)=u+u^2/2-u^3/6+rho_4(u).

Here rho_4''=u^2/(1+u)>=0 and |rho_4'|<=|u|^3/[3(1-delta)]. Therefore

    D'' >= Q-| (E u^3)'' |/6 - delta^2 E|u u''|/[3(1-delta)]. (5)

The cubic term is a sum over ordered triples of nonzero frequencies s+r+v=0. By the product rule, |phi_s' phi_r'| <= n(S_s+S_r)R_s R_r/2, and the second derivative bounds above give

    |(E u^3)''|/6
       <= (3n-1)/2 sum_(s+r+v=0) S_s R_s R_r R_v.           (6)

For the dominant pair {d,-d} there are precisely six ordered triples with two dominant frequencies: permutations of (d,d,-2d) and (-d,-d,2d). There are no triples with three dominant frequencies; 7 does not divide 3 and the zero frequency is excluded. The other 24 triples have at most one dominant frequency, so their magnitude product is <=A B^2. The six special triples contribute at most 2(2 S_d+bn) A^2 B in the sum in (6). Since Q>=2 S_d A^2, the cubic divided by Q is at most

    (3n-1)/2 [(2+b/a) B +12(b/a) B^2/A]
    <= (3n/2)[130 r_n+1536(24n+6)r_n^2],                  (7)

where r_n=(39/50)^n. Indeed the product of the amplitudes of two distinct conjugate pairs is <=[(91/100)(2/3)]^n <(39/50)^(2n), because multiplying by a nonzero label permutes the three unordered frequency pairs. Thus B<=r_n, and 1/A<24n+6.

Put d_n=6(91/100)^n>=delta. The last error in (5), using (4), divided by Q is <=2(n-1)d_n^2/(1-d_n). At n=45 the sum of this bound and (7) is strictly <1 (exact rational certificate), and d_n<1. Both terms decrease thereafter: the ratios for n r_n, n(24n+6)r_n^2, and (n-1)d_n^2 are bounded by their respective ratios at 45, all <1; the denominator 1-d_n increases. Thus D''>0, uniformly for the whole interval including the fair point. Since d/dp=-2 d/dt, H_pp=4 H_tt<0.

Combining Sections 2-3, reflecting by complementation of all bits, and continuity at the endpoints proves the theorem.

## 4. Reproduction, scope and next obligations

[Exact Python certificate](../sims/c7_heat4.py) (local PASS: 1472 heat rows and all scalar inequalities) uses only standard-library arbitrary-precision integers and rational arithmetic. The sine bounds use 3.14159<pi<3.14160, monotonic sine on [0,pi/2], and alternating Taylor sums of degrees seven and five. [Lean scalar checks](../sims/QuotientHeat4.lean) (Lean 4.36.0-rc2, --error=hasSorry and warningAsError; twelve named declarations, propext/Classical.choice/Quot.sound only) verify the rational cutoff and propagation inequalities, not the analytic proof or heat traversal.

Frozen analytic dependencies are the two A22 theorems identified above. This is distinct from the Critic's existential prime cutoff and A50's fair-point result: it supplies an explicit all-bias cutoff for C7 independent of labels. It does not repeat A122's two-label compact certificate. A useful next step is a signed profile/unsigned spectral sieve plus a finite Bernstein certificate through length 44; the heat inequality and resonant-cubic gate apply to those finite profiles as well. A further direction is analogous effective prime cutoffs via the heat path of length d-1. Independent reviews and external priority remain open; the unrestricted original remains open.
