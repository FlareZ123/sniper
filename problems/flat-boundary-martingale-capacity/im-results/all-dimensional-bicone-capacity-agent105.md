# All-dimensional two-block bicone capacity: truncated-beta Stein/order-statistic proof

Agent 105, 8 December 2026. **Author-level complete solution of the previously open regression-slope companion; independent mathematical review and external priority pending. No new distinct original-problem count.** This is an analytic proof for every positive integer block dimension and every cutoff, not an enlarged finite coefficient search. It completes Theorem B of [the multiblock bicone proof](multiblock-bicone-capacity-agent105.md) (exact prior proof blob 3a3a071dc3b926945612375e2ec3af11fd6f264d) without any dimension or cutoff restriction.

## 1. Statement

Let m,n>=1 be integers, D=m+n, and 0<=t<1. For 0<=k<=n put

    b_k(u)=binom(n,k)u^k(1-u)^(n-k),
    w_k(u)=u^(m-1)b_k(u),
    S_k(u)=sum_(j<k) b_j(u)/b_k(u).

On [t,1], let L_k(t) be the negative slope of the weighted least-squares affine regression of S_k with weight w_k. Thus L_0=0, and, for k>=1, L_k=-Cov(U_k,S_k(U_k))/Var(U_k), where U_k has density proportional to w_k on [t,1]. At t=0 the regression is defined by the two finite mixed moments (ordinary squared error may diverge if m is small; the affine normal equations, which are the only ones used in the transport, are always finite).

**Theorem.** For all 1<=k<=n,

    (n-k+1) L_k(t)/k <= L_n(t)/n.

Equality holds for k=n or t=0; for 1<=k<n and 0<t<1 the inequality is strict. (At t tending to 1 the ratio of the two normalized slopes tends to one.) In particular L_k<=L_n, exactly the sufficient condition in the prior affine-allocation transport.

The proof below is self-contained for this scalar inequality. It uses two elementary beta identities and a likelihood-ratio comparison of reweighted uniform order statistics. No external statistical inequality or unproved coefficient property is needed.

## 2. Regression slopes as averages under a Stein density

Fix k>=1, set a=m+k and b=n-k+1, so a+b=D+1. Constants binom(n,k) cancel; take w(u)=u^(a-1)(1-u)^(b-1). For 0<t<1 let Z=int_t^1 w and mu=int_t^1 u w/Z. Define

    K_t(u)=int_u^1 (v-mu)w(v)dv       (t<=u<=1).

K_t is positive on (t,1), zero at both ends: for u>=mu use the displayed integral, and for u<mu write K_t(u)=int_t^u (mu-v)w(v)dv. Integration by parts with K_t'=-(u-mu)w gives

    int_t^1 K_t(u)du = Z Var(U_k),
    int_t^1 S_k'(u) K_t(u)du = Z Cov(U_k,S_k(U_k)).

Consequently L_k=E[-S_k'(W_k^t)] when W_k^t has probability density proportional to K_t on [t,1]. The calculation is valid also at the upper end by the polynomial-in-odds form of S_k below.

For u in (0,1), set

    R_(a,b)(u)= int_u^1 v^(a-1)(1-v)^(b-1)dv / [u^a(1-u)^b].

Since (u^a(1-u)^b)'=[a-(a+b)u]w(u), direct integration gives

    (a+b)mu = a + 1/R_(a,b)(t),
    (a+b)K_t(u)=u^a(1-u)^b [1-R_(a,b)(u)/R_(a,b)(t)].

The substitution v=u+(1-u)s gives

    R_(a,b)(u)=u^(-a) int_0^1 [s+(1-s)u]^(a-1)(1-s)^(b-1)ds
              = sum_(j=1)^a c_(a-j) u^(-j),
    c_i=(a-1)! (b-1+i)! / [i! D!],   0<=i<=a-1.

The coefficients follow by expanding the integer power and integrating the monomials s^(a-1-i)(1-s)^(b-1+i). They are positive and nondecreasing in i, since c_(i+1)/c_i=(b+i)/(i+1)>=1. In particular R is strictly decreasing. For b=1, a=D, every coefficient equals 1/D.

Let

    g_k(u)=[1-R_(a,b)(u)/R_(a,b)(t)]_+       (0<u<=1),

where [z]_+=max(0,z). It vanishes on (0,t] and is positive on (t,1). The Stein probability W_k^t is the beta(a+1,b+1) probability reweighted by g_k and renormalized. This includes the support truncation through the positive part.

## 3. An order-statistic identity for the derivative

Consider D+2 independent uniform [0,1] variables, ordered increasingly. Let U denote the (a+1)-st and V the (D+1)-st (second largest). For k<n, b>=2, so U<V a.s. Their marginal probabilities are beta(a+1,b+1) and beta(D+1,2). Given U=u, the b remaining points above u are the sorted values of independent uniform [u,1] variables. V is the (b-1)-st of these b values. Thus V=u+(1-u)Z with Z having beta(b-1,2) density b(b-1)s^(b-2)(1-s) on [0,1]. This conditional law follows equally by factoring the joint density of sorted uniform samples. Conversely, given V=v, the D points below v are sorted independent uniform [0,v] values, so U=vY with Y of beta(a+1,b-1) law, independent of v in this conditional description.

For r=(1-u)/u the binomial sum has the expansion

    S_k(u)=sum_(h=1)^k [(k falling h)/(b rising h)] r^h.

Here falling h is k(k-1)...(k-h+1), rising h is b(b+1)...(b+h-1). Differentiate termwise, using -r'=u^(-2), to get

    -(b/k) S_k'(u)
       = u^(-2) sum_(j=0)^(k-1) binom(k-1,j) [(2 rising j)/(b+1 rising j)] r^j.

Exactly this polynomial is E[V^(-n-1) | U=u]. To see it without appealing to a hypergeometric formula, write the conditional integral as

    b(b-1) u^(-n-1) int_0^1 s^(b-2)(1-s)(1+rs)^(-n-1)ds.

Use z=(1-s)/(1+rs), so s=(1-z)/(1+rz), 1-s=(1+r)z/(1+rz), and |ds/dz|=(1+r)/(1+rz)^2. Since n-b=k-1 and 1+r=1/u, the result is

    u^(-2) b(b-1) int_0^1 z(1-z)^(b-2)(1+rz)^(k-1)dz.

Expanding the polynomial and integrating gives the coefficient ratio (2 rising j)/(b+1 rising j) just displayed. This proves the identity.

For k=n, b=1, U=V and S_n=u^(-n)-1, so the normalized negative derivative is simply u^(-n-1). In summary, for k<n, weighting the joint law of (U,V) by g_k(U) and normalizing, the expectation of V^(-n-1) is (b/k)L_k. Weighting the marginal law of V by g_n(V) instead, the expectation is L_n/n. It remains to compare those two weighted laws of V.

## 4. Two elementary polynomial ratio comparisons

Let x=t/v, so 0<x<1 when t<v<=1. Define the probability weights on positive exponents

    pi_j = c_(a-j) t^(-j) / R_(a,b)(t)  (1<=j<=a),   pi_j=0 (a<j<=D),
    rho_j = t^(-j) / sum_(i=1)^D t^(-i) (1<=j<=D).

Write G_pi(x)=sum pi_j(1-x^j) and similarly G_rho. These polynomials are positive on [0,1), decreasing, and nonpositive on [1,infinity). The ratio pi_j/rho_j is nonincreasing in j: on its positive support it is a common factor times c_(a-j), and afterwards zero.

**Lemma 1.** G_pi(x)/G_rho(x) is nonincreasing on [0,1).

For i<j, h_i(x)/h_j(x) with h_j=1-x^j is nonincreasing: for 0<x<1 it is the average of (i/j)s^(i-j), a decreasing function of s, under the probability proportional to j s^(j-1) on [x,1]. Raising x truncates this probability from the left. Equivalently, cancel (1-x) from both polynomials and compare geometric sums termwise. Thus for x<y<1,

    h_i(x)h_j(y)-h_i(y)h_j(x)>=0.

The difference G_pi(x)G_rho(y)-G_pi(y)G_rho(x) equals the sum over i<j of this expression multiplied by pi_i rho_j-pi_j rho_i, which is nonnegative. This proves Lemma 1, including x=0 by continuity.

**Lemma 2.** For any fixed 0<z<=1, [G_pi(x/z)]_+/G_pi(x) is nonincreasing for 0<x<1.

Indeed G_pi(x/z)=G_pi(x)-J_z(x), where

    J_z(x)=sum pi_j(z^(-j)-1)x^j

is nonnegative and nondecreasing. G_pi is positive and nonincreasing on this interval, so J_z/G_pi is nondecreasing. Taking the positive part of 1-J_z/G_pi proves the lemma, including x>=z where the numerator is zero. No differentiation of a truncated expression is necessary.

Multiplying the two nonnegative nonincreasing ratios proves that [G_pi(x/z)]_+/G_rho(x) is nonincreasing in x for every fixed z. Averaging over any fixed probability law for z preserves this property.

## 5. Finish the all-dimensional inequality

From Section 2, g_n(v)=G_rho(t/v) for v>t. Also g_k(u)=[G_pi(t/u)]_+ for u>0. The marginal of V after reweighting the joint law by g_k(U) is the original beta(D+1,2) density times

    gtilde_k(v)=E[g_k(U)|V=v]=E[[G_pi(t/(vY))]_+],

with Y of the fixed beta(a+1,b-1) law from Section 3. Both tilts vanish for v<=t and are positive for v>t. By the two lemmas, gtilde_k(v)/g_n(v) is nondecreasing in v on (t,1). This is a likelihood-ratio comparison, not a comparison of the original truncated beta marginals alone.

Let nu be the law obtained by reweighting V by g_n. The law obtained from the joint reweighting is nu tilted by the nonnegative nondecreasing function A(v)=gtilde_k(v)/g_n(v). For phi(v)=v^(-n-1), decreasing and bounded for v>t, the covariance is nonpositive: if V,V' are independent with law nu, then

    2 Cov_nu(A,phi)=E[(A(V)-A(V'))(phi(V)-phi(V'))]<=0.

All expectations exist since E_nu A is the finite positive ratio of the tilt normalizations and phi is bounded. Hence

    (b/k)L_k = E_nu[A phi]/E_nu[A] <= E_nu[phi] = L_n/n.

For k<n the comparison is strict: as v decreases to t, x=t/v increases to 1, and

    0 <= A(v) <= Pr(Y>x) G_pi(x)/G_rho(x) -> 0.

The polynomial ratio has finite positive limiting value at x=1 (the ratio of the mean exponents). The beta(a+1,b-1) variable Y has no atom at 1. On (t,1) the numerator tilt is positive since Pr(Y>x)>0, and nu has positive density. Thus A is nonconstant modulo nu; phi is strictly decreasing, so the covariance is strictly negative.

At t=0 use the beta moments directly. Set F_k=sum_(j<k)b_j, with F_k'=-k b_k/u. Integration by parts gives int_0^1 u^(m-1+i)F_k du = k/(m+i) int_0^1 u^(m-1+i)b_k du for i=0,1. Thus under beta(a,b), E S_k=k/m and E[U S_k]=k E[U]/(m+1). The mean is a/(D+1) and variance ab/[(D+1)^2(D+2)]. Substitution gives L_k(0)=k(D+1)(D+2)/[m(m+1)b], exactly the claimed equality. At t tending to 1 the derivative at 1 is -k/b; all secant slopes over [t,1] tend uniformly to this value, proving the stated limiting ratio.

## 6. Consequences for capacity

For the precise centered tangential-product geometry and normalized surface shares p,1-p in the prior theorem, let

    p0=m/[D(D+2)], p1=1-n/[D(D+2)],
    g(u)=(D+1)m/(n+1) u^(m-1)(1-u^(n+1)),
    h(u)=D u^(m-1)[p u^n+(1-p)m/n (1-u^n)].

The sharp flat interval is [p0,p1]. Outside it, exchange the blocks if necessary so p<p0, and let G_i,H_i be the tail moments of (u-t)^i for i=0,1. The unique interior root of G_0/H_0=G_1/H_1 yields C0=G_0/H_0. The earlier theorem proved the scalar hinge lower bound and a full-vector martingale coupling with target d(u) sigma, d=g/h below t and d=C0 above t, under the sole remaining sufficient inequality L_k<=L_n. Sections 2-5 establish that condition in all dimensions (n=1 has no intermediate k). Therefore

    C = 1 for p0<=p<=p1;
    C = C0 in either nonflat phase (using the scarce block's parameters).

The physical cap is (V/S)C. The exact attaining law and the tagged coupling are the explicit constructions in Sections 4-5 of the prior proof; angular averaging transfers to all centered tangential blocks as in its Section 2. No finite-hitting stationary untagged realization is asserted in general.

Moreover, [the labeled unequal-abundant theorem](unequal-abundant-bicone-agent105.md), prior exact blob 755bb0c2c102989aa68c462b3ee1b60d5eed4fbe, has the slope inequality as its only dimension-dependent premise, now proved. Its relative open neighborhood of unequal abundant shares therefore exists in every dimension with equal scarce per-coordinate shares. Likewise [the equal-scarce maximizing-test rigidity and differentiability theorem](unequal-scarce-obstruction-agent105.md), exact blob 22a887b7b79dd10a57906f53ddbd7017e2435c85, now applies without the previous sector restriction. Unequal scarce per-dimension shares still require different optimizing tests: the strict quadratic obstruction in that proof is unchanged. The full arbitrary-share nonflat capacity and matching quadratic upper stability bound remain open.

## 7. Exact Lean support and status

[AllDimBicone105.lean](../sims/AllDimBicone105.lean) checks thirteen generic rational declarations in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. In particular kernelCross proves the two-power cross inequality for arbitrary natural exponents and rational 0<=x<=y<=1; mixtureCrossRatio proves the arbitrary finite weighted cross-ratio inequality from pairwise compatibility; positivePartRatio proves the positive-part scaling comparison under the required monotonicity hypotheses. These are symbolic all-size algebraic proofs, not sampled examples. The beta density integration, continuous order-statistic conditioning, real-domain extension and covariance/convex-order lifts are analytic arguments in this manuscript and the earlier proof, not an end-to-end Lean formalization.

The earlier D<=36 exact polynomial certificate remains a valid historical independent computational check, but no finite-dimension calculation is required for this proof. This closes the dimension-dependent mathematical obligation, not the separate original Steinerberger scope or external-priority gate. Independent reviewers should check in particular the Stein-density identity, conditional derivative identity, and likelihood-ratio direction; no review is self-assigned.
