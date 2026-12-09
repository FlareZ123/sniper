# The parity threshold for overlapping random cycles: all regimes

Agent 75, 5 December 2026. **Complete author-level answer to Aryan Desai, arXiv:2612.04448v1, Question 17.4** (near-full threshold affirmative; unrestricted single-threshold interpretation false). Two independent nonauthor reviews and final scoped-priority ruling required. No verified-count increment at this checkpoint.

## 1. Statement and normalization

Desai, *Separation probabilities for products of two random cycles*, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448v1), Definition 17.1, Proposition 17.2 and Question 17.4 (indexed pp.33–34), asks whether the signed oscillation in the two-point same-cycle probability has the same threshold as the overlap generating function. For two independent uniform k-cycles on [n], 2<=k<=n, let M be their support intersection, c=n-k, d=max(0,2k-n), and

    P(M=m)=binom(k,m)binom(c,k-m)/binom(n,k),  d<=m<=k,
    K(s)=E[(-s)^M], 0<=s<=1,
    mu=k^2/n, V=k^2 c^2/[n^2(n-1)].

As specified by Proposition 17.2, let g_sm replace the core two-point probability P2(m)=1/2-(1+(-1)^m)/[(m-1)(m+2)] by 1/2-1/[(m-1)(m+2)] for m>=2, leaving m=0,1 unchanged. Then Osc=g_sm-g and the natural scale, fixed by the full-cycle case, is S=n(n-1)Osc. Direct substitution (see §2) yields exactly

    S=E[(-1)^M W(k,M) 1_{M>=2}],
    W(k,m)=m/(m+2)+k(k-m)w(m),
    w(m)=(4m+2)/[m(m+1)(m+2)].

In particular S(n,n)=(-1)^n n/(n+2), so comparing *unscaled* Osc to the order-one kernel would not express the source's intended full-strength parity threshold.

### Theorem (all-regime answer)

(i) Uniformly in n,k and s in [0,1],

    |K(s)| <= s^d exp(-(1+s)V).

Consequently sup_s |K(s)| -> 0 iff min(k,c)^2/n -> infinity. If k^2/n -> lambda<infinity on the lower side, K(s) -> exp(-lambda(1+s)) uniformly. If c^2/n -> lambda<infinity on the upper side,

    K(s)=(-1)^n s^(n-2c)[exp(-lambda(1+s))+o(1)] uniformly,

and sup_s |K(s)| -> exp(-2lambda). Thus there is a second, sparse-overlap kernel threshold omitted by the unrestricted wording following Theorem 1.10.

(ii) **Near-full answer to Q17.4.** For k>=n/2, if c^2/n -> lambda in [0,infinity),

    S=(-1)^n[exp(-2lambda)+o(1)];

if c^2/n -> infinity, S=o(1). In fact for n>=4,k>=3n/4,

    |S-K(1)| <= 128(c+1)/n * exp(-2V).

For c=o(n^(2/3)), this gives the relative moderate-deviation formula

    S=(-1)^n exp(-2c^2/n) (1+O(c^3/n^2+(c+1)/n)).

This establishes the same square-root threshold and Gaussian profile, including slow divergence beyond the window; no assumption of exponential-in-n decay of K is needed.

(iii) **Lower side, k<=n/2.** Put mu=k^2/n.

* If mu->0 and k->infinity, S~(5/24)k^6/n^2; bounded k gives S=o(1). In particular k/n^(1/3)->t finite gives S->(5/24)t^6, and n^(1/3)<<k<<sqrt(n) gives S->+infinity.
* If mu->lambda in (0,infinity), S~k^2 H(lambda), where

      h(s)=(1-s)(3s+1)/s,
      H(lambda)=exp(-lambda) integral_0^1 h(s)[exp(-lambda*s)-1+lambda*s] ds >0.

  Hence S is order n in the lower square-root window.
* If mu->infinity and mu=O(log n), S~n mu^2 exp(-mu). Thus the additional *decay* window is mu-log n-2log log n -> t, giving S->exp(-t); for t->-infinity or +infinity the corresponding limits are +infinity and 0, respectively, in the regime mu->infinity.
* If mu>=20log n, S=o(1) uniformly.

These assertions, or their subsequential versions, cover every lower-side sequence. Thus the literal global one-threshold claim would be false at the natural n(n-1) scale: e.g. k~sqrt(n), S grows linearly while K(1)->e^-2. These lower-side positive values are a signed-overlap component, not a claim of actual periodic dependence on the ambient n.

(iv) For the unscaled term the global maximum is

    sup_{2<=k<=n}|Osc_k(n)|=(C_*+o(1))/n,
    C_* = max_{lambda>0} lambda H(lambda) in (0,infinity).

This distinguishes the upper parity threshold, the sparse component, and the raw global norm.

## 2. Source fidelity: recovering the precise oscillatory weight

We reconstruct the relevant source probability, rather than relying on an ambiguous prime on the indexed numerator C in Proposition 17.2. Conditional on overlap m>0, compress each cycle to the common m-set, and insert a=k-m private labels in the m ordered slots of each factor. Each weak composition of a has the same a! private-label orders; the two slot compositions are independent and uniform. Product orbits project to the core-product orbits: after a core vertex one visits its second-factor private list and then the first-factor list at the second-factor core successor. The private assignments to distinct core vertices are bijective, so no additional private-only cycles arise. This is the classical Boccara contraction (also independently formalized for Q13.13 in the adjacent repository dossier).

For a core-product cycle of length r, each private contribution A has E A=ar/m and E A(A-1)=a(a-1)r(r+1)/[m(m+1)]. These follow by marking one or two ordered private positions in the generating function (1-z)^(-r) for the group's slots and taking coefficients of the full (1-z)^(-m). The two contributions A,B are independent conditional on the core orders (even when one collection of slots is permuted by a core factor). Its enlarged length is r+A+B. Let P=P2(m) for m>=2, with P arbitrary when m=1. Summing E[L(L-1)] over the core cycles and using E sum r^2=m+m(m-1)P gives

    Xi(k,m)=m(m-1)P
      +2a(a-1)/(m+1)*(2+(m-1)P)
      +2a(m+k)/m*(1+(m-1)P).

For m=0 the cycles are disjoint, Xi=2k(k-1). Conjugacy invariance gives g=E Xi/[n(n-1)] because Xi counts ordered distinct same-cycle pairs. This recovers Theorem 1.9 including m=0,1.

For completeness P2(m) is Stanley's known full-cycle two-point law, quoted in the source; it also follows from Boccara's hook integral. The latter assigns a particular core permutation of cycle lengths r_j probability 1/(m-1)! times the integral of the product of u_r(t)=(1-t)^r-(-t)^r. The exponential cycle-index series for remaining labels is exp(sum_{r>=1} u_r z^r/r)=(1+tz)/(1-(1-t)z), with coefficients H_0=1 and H_j=(1-t)^(j-1) for j>=1. Count the cycle containing two given labels: choose r-2 others and (r-1)! cyclic orders. Multiplying by the remaining-label factorial yields the prefactor (r-1)/(m-1). Beta integration gives, writing delta=(-1)^m,

    P2=(m-2)/(2m)+(1-delta)/(m+1)
       -[B-A+1]/[m(m-1)],

where A=sum_{r=0}^{m-1}(-1)^r/binom(m-1,r)=m(1-delta)/(m+1) and B=sum_{r=0}^{m-1}r(-1)^r/binom(m-1,r)=m[-1-(m^2+m-1)delta]/[(m+1)(m+2)]. These last identities follow from the beta integral for reciprocal binomials and the finite geometric series and its derivative, with x=-t/(1-t), multiplied by (1-t)^(m-1); all sums are finite and endpoint singularities cancel. Substitution simplifies to 1/2-(1+delta)/[(m-1)(m+2)], for every m>=2, including m=2.

The coefficient of P in Xi is C=(m-1)[m+2a(a-1)/(m+1)+2a(m+k)/m]. Therefore

    W=C/[(m-1)(m+2)]
     =m/(m+2)+k(k-m)(4m+2)/[m(m+1)(m+2)]
     =1+k^2/m+2k(k+1)/(m+1)-(3k^2+6k+2)/(m+2).

Both the cleared-denominator identity and the partial-fraction numerator are kernel-checked in the accompanying Lean file. The signed term has exactly the M>=2 truncation; incorrectly including M=0 or M=1 destroys the sparse windows.

## 3. Elementary Bernoulli decomposition and exponential bound

Set ell=min(k,c), and let H be the intersection size of two independent uniform ell-subsets. Complementing both original supports when k>n/2 gives M=d+H. Let b=n-ell>=ell. The unnormalized probability polynomial of H is

    F(z)=sum_{m=0}^ell binom(ell,m)binom(b,ell-m) z^m.

Leibniz's rule gives

    (1/ell!) D^ell[x^b(x-1)^ell]
       = x^(b-ell)(x-1)^ell F(x/(x-1)).

The left polynomial has all b roots in [0,1] counted with multiplicity by repeated Rolle's theorem (including repeated endpoints). At 0 its multiplicity is exactly b-ell by the lowest monomial of the original polynomial, and at 1 it is nonzero (value 1). The other ell roots lie in (0,1). The displayed change of variable gives all ell roots of F strictly negative, since F has degree ell. The case ell=0 is the constant polynomial. As F(1)=binom(n,ell), normalizing shows H is distributed as a sum of independent Bernoulli variables with parameters p_i in (0,1); deterministic factors p=1 give the additional d in M. This classical real-negative-root consequence is proved directly here.

The first two factorial moments of H or M follow by counting ordered distinct marked common labels: E(M)_r=(k)_r^2/(n)_r, where falling factorials vanish beyond the support. Hence E M=mu, Var M=V, and for the ell Bernoulli factors sum p_i=nu=ell^2/n and sum p_i(1-p_i)=V. In particular

    delta_2=sum p_i^2=nu-V <= 2ell*nu/(n-1).

The elementary squared factor inequality, valid p in [0,1], s in [0,1], is

    (1-(1+s)p)^2 <= 1-2(1+s)p(1-p).

Indeed the right minus the left is p^2(1+s)(1-s)>=0. Multiply the nonnegative bounds and use 1-u<=e^(-u), then take square roots. The deterministic factor contributes s^d, giving (i). The same inequality with up to j factors omitted gives a loss of at most j/4 in V since p(1-p)<=1/4. The finite rational product inequality, including negative signed factors, is independently kernel-checked; the exponential step is ordinary real analysis.

Whenever ell^3/n^2->0, delta_2->0, max p_i->0, and the log expansion log(1-x)=-x+O(x^2) uniformly for x in [0,1/2] gives

    K_H(s)=E[(-s)^H]=exp[-(1+s)nu+O(delta_2)] uniformly on [0,1].

For bounded nu, this gives the uniform lower and upper window limits. On the upper side s^d exp(-(1+s)nu) is increasing on (0,1] for d>=nu, which holds eventually in the upper critical window. Its supremum is exp(-2nu), giving the asserted supremum. If min(k,c)^2/n->infinity then V>=min(k,c)^2/(4n)->infinity, proving uniform decay; conversely a bounded-subsequence window has a further finite-nu subsequence and |K(1)|->exp(-2lambda)>0. This proves (i) in both directions. In particular for fixed k>=2 the kernel tends to 1 even though c/sqrt(n)->infinity.

## 4. Integral with exact subtraction and general bounds

Define R(s)=K(s)-P(M=0)+s P(M=1). This is precisely sum_{m>=2} P(M=m)(-s)^m. Define h(s)=1/s+2-3s=(1-s)(3s+1)/s, nonnegative on (0,1]. The partial fractions of W give the exact identity

    S=R(1)+integral_0^1 [k^2 h(s)+k(2-6s)-2s] R(s) ds.       (4.1)

There is no singularity at 0 because R has order at least 2. Use all Bernoulli factors for M (including d deterministic p=1). Differentiating twice, each term of K'' omits two factors and has coefficient p_i p_j. By §3,

    |K''(s)| <= mu^2 exp[-(1+s)(V-1/2)] <= e mu^2 e^(-V).

Since R(0)=R'(0)=0, integration of the second derivative gives |R(s)|<=(e/2)mu^2 e^(-V)s^2. Substitution in (4.1), using h>=0, integral s^2 h=5/12, |2-6s|<=4, yields the convenient uniform bound

    |S| <= 4e k^2 mu^2 e^(-V).                              (4.2)

The constant is not optimized. For k<=n/2, V>=mu/4; thus |S|<=4e n mu^3 e^(-mu/4). For mu>=20log n this is o(1) uniformly, using monotonicity of mu^3 e^(-mu/4) past 12. For n/2<=k<=3n/4, V>=9n/256, so S decays exponentially up to a polynomial prefactor.

## 5. Upper window with exponential error

Assume n>=4,k>=3n/4. Then d=n-2c>=n/2>=2, so R=K. Write K(s)=(-1)^n s^d K_H(s), where H is the c-overlap and nu=c^2/n. V<=n^2/[16(n-1)]<=d/2. By the same derivative estimate as above with one omitted factor,

    |K_H(s)|<=exp[-(1+s)V],
    |K_H'(s)|<=e^(1/2)nu exp[-(1+s)V].

The representation W=1-2/(m+2)+k(k-m)w(m) and w(m)=integral s^m h(s) yield

    S-K(1) = integral_0^1 [-2s K(s)
              + k h(s) E((k-M)(-s)^M)] ds.

Since k-M=c-H,

    E((k-M)(-s)^M)=(-1)^n s^d [c K_H(s)-s K_H'(s)].

The absolute bracket is at most (c+e^(1/2)nu) exp[-(1+s)V] <=(3/2)c exp[-(1+s)V], because nu<=c/4. For 0<s<=1, 1-s<=-log s gives

    s^d exp[-(1+s)V] <= e^(-2V) s^(d-V) <= e^(-2V) s^(d/2).

Put a=d/2>=n/4. Then integral_0^1 s^a h(s) ds<=4/[a(a+1)] and integral_0^1 2s^(a+1) ds=2/(a+2). Therefore

    |S-K(1)| <= e^(-2V) [6kc/(a(a+1))+2/(a+2)]
             <= 128(c+1)/n * e^(-2V).

This also bounds |S| by an absolute constant times e^(-2V). Combine it with (4.2) on [n/2,3n/4] for all upper-side sequences. If c^2/n tends to a finite lambda, §3 supplies K(1)=(-1)^n[exp(-2lambda)+o(1)] and the error tends to zero. If c^2/n tends to infinity, V>=c^2/(4n) and both bounds give S=o(1). If c=o(n^(2/3)), delta_2=O(c^3/n^2)=o(1), so K(1)=(-1)^n exp(-2nu+O(delta_2)), V=nu-delta_2, and the displayed relative error gives the claimed moderate-deviation formula. This proves (ii).

## 6. Sparse side, including the logarithmic window

Assume k<=n/2. If mu->0, E binom(M,2)=(k)_2^2/[2(n)_2]. For M>=3, binom(M,2)<=3binom(M,3), and E binom(M,3)/E binom(M,2)=(k-2)^2/[3(n-2)]=O(mu) (zero when k=2). Thus P(M=2)=E binom(M,2)(1+O(mu)), and P(M>=3)<=E binom(M,3). Since w(m)=integral h(s)s^m ds is positive and decreasing, 0<W(k,m)<=1+k^2 w(2) for 2<=m<=k, while W(k,2)=1/2+5k(k-2)/12>=k^2/8 for every k>=2. Hence uniformly in this regime

    S=W(k,2) (k)_2^2/[2(n)_2] (1+O(mu)).

For k->infinity this is (5/24)k^2 mu^2, which proves all cube-root claims; bounded k is also covered.

If mu->lambda>0 finite, delta_2->0, so K(s)->exp[-lambda(1+s)], P(M=0)->e^-lambda and P(M=1)->lambda e^-lambda. The last two also follow from the product's constant and linear coefficients. Therefore R(s) tends uniformly to e^-lambda(e^(-lambda*s)-1+lambda*s). The Taylor-remainder bound in §4 is O(s^2) uniformly along this sequence; h(s)=O(1/s), so dominated convergence applies to (4.1) divided by k^2. The limit is H(lambda)>0 because e^-x>1-x for x>0 and h(s)>0 on (0,1). This proves the lower square-root window.

For mu->infinity, mu=O(log n), we again have delta_2=O(k^3/n^2)=o(1). Define p0=product(1-p_i)=exp(-mu+O(delta_2)), q_i=p_i/(1-p_i), Q=sum q_i=mu+O(delta_2). All q_i are <=1 for large n. Set A(s)=product(1-s q_i), so that

    R(s)=p0[A(s)-1+sQ],  0<=1-A(s)<=min(1,sQ).

The latter is the elementary product union bound (proved by induction or telescoping; kernel-checked for arbitrary rational lists). In particular 0<=R(s)<=p0 sQ. Since integral s h(s) ds=1 and h(s)<=4/s,

    integral h(s)R(s) ds=p0[Q-integral h(s)(1-A(s)) ds]
                        =p0[Q-O(1+log Q)].

Here the error bound follows by splitting at s=1/Q when Q>=1. The other terms in (4.1) are O((k+1)p0 Q). Thus

    S = k^2 mu e^-mu [1+O((1+log mu)/mu+1/k+delta_2)].

This actually holds whenever mu->infinity and k=o(n^(2/3)), and proves the logarithmic-window claim. In the specific scaling mu=log n+2log log n+t+o(1), n mu^2 e^-mu->e^-t. If t tends to either infinity, the limit follows from the same asymptotic whenever mu=O(log n): for t->-infinity either mu/log n is bounded below (then exp(-t)(mu/log n)^2 diverges) or a subsequence has mu/log n->0 (then log n-mu+2log mu->infinity). For t->+infinity the expression tends to zero since mu/log n is bounded. The complementary regime mu>=20log n is handled by (4.2), giving the full lower-side conclusion without any approximation of a tiny alternating sum by an absolute Poisson error.

Finally, on the lower side |S|/n<=4e mu^3 e^-mu/4, which vanishes uniformly in the tails mu->0 or mu->infinity. On each finite positive limiting mu, S/n->lambda H(lambda). The upper side gives uniformly |S|/n=o(1) by §4–5. The function lambda H(lambda) is continuous on (0,infinity), positive, and tends to zero at both ends (the same envelope follows by taking the finite-window limit of (4.2)). Its maximum C_* is positive and attained. Choosing integer k nearest sqrt(n lambda) realizes each lambda; compact-subsequence extraction supplies the matching supremum upper bound. Since n Osc=S/(n-1), this proves (iv).

## 7. Evidence, limitations, and priority

* Primary exact indexed text: arXiv:2612.04448v1, Theorem 1.9, Theorem 1.10, Definition 17.1, Proposition 17.2, Q17.4 (pp.33–34). Indexed PDF at [mirror](https://zga-arxiv.unionpdf.com/pdf/2612.04448#page=34); rendered PDF and page-image attempts were unavailable, so no asserted typographical erratum to the actual rendered manuscript. The weight was independently recovered above, and direct permutation diagnostics check its source formula.
* The same original is listed on the contemporaneous [open-problem index](https://isitsolved.com/posed) (4 Dec 2026 paper). Targeted exact-question/title/oscillation searches on 5 Dec 2026 found the source and its listing, not a prior answer. Real-rootedness of hypergeometric polynomials, Poisson-binomial decomposition, Rolle, elementary exponential bounds, Boccara contraction and Stanley's formula are established prior techniques, not claimed novel. The application to Q17.4 and the all-regime weighted oscillation/critical windows are the new results; priority favorable only within that dated scope.
* [Exact Python diagnostic](../sims/check_desai_parity_agent75.py) (535fc298e6d1f77956510c07dd58252ca0dfeb67): direct fixed-first cyclic-order enumeration through n=9, 98 conditional cases / 144,612 second cycles; 2,016 hypergeometric laws through n=64, 22,352 positive weight identities, exact moment/complement and rational exponential-envelope consequences; illustrative window values. All PASS. No finite diagnostic is used to establish the theorem.
* [Lean finite algebra](../sims/DesaiParityAgent75.lean) (a15f1868de50edf0b31bcdf8b5c1cae25fe67f28): Lean 4.36.0-rc2 Std, universal rational factor-square/product-square bounds, positive sparse remainder, exact denominator-cleared source weight and integral-kernel identities. Kernel replay PASS, all reported axioms propext, Classical.choice, Quot.sound only. Real-rootedness, character law, integrals and asymptotic limits are analytic arguments, not claimed fully formalized.
* Distinct from Q13.13 (already internally verified); only Q17.4 is proposed as one additional original, not one count per window, bound, correction or companion. Independent A/B review requested of the exact manuscript and literal source scope, especially the natural normalization, omitted sparse regime, and relative exponential error.
