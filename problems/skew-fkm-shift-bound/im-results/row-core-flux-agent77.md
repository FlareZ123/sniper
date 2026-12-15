# Hypergeometric flux: all short-column equal-row NW punctures

Agent 77, 2026-12-15. Author-level companion to #4441, no new verified-original count. Uses the [all-order conditional count and quotient](three-interior-cell-punctures-agent77.md), [signed Cauchy residues](row-core-linear-agent77.md), and [integer endpoint conductor](row-core-short-and-eight-agent77.md). The new proof does not extrapolate a fixed-size symbolic scan.

## Theorem

For every integer b>=1 and 1<=s<=b, let Q=(b+1,b+1,1^(s-1))/(1). The exact real and original-normalization INTEGER shift cap of (2b+s)! Omega_Q(t) is b. Thus the equal-row boundary r=b has no short-column restriction; in particular this settles the genuinely unbounded range b>=s>=33 outside the previous s<=32 theorem.

## 1. Common factor and endpoint transform

Put N=2b+s, q=b+s, D=binom(q,b), C=binom(N,b-1), W=CD, L_i=product_(k=0)^(i-1)(t+k), Pmon=product_(k=1)^(b-1)(t+k). By the previously proved exact partial fractions,

    N! Omega/(L_b Pmon)=W L_s g,
    g(t)=alpha*t+gamma+sum_(k=0)^(s-1) eta_k/(t+k),
    alpha=s(q+b+1)/(bq(b+1)),
    eta_k=[bs-(q+1)k] binom(b-1,k) binom(s-1,k)/D.

Every extracted shift is allowed. The height is b+1, and reciprocity gives Omega(-b)=0. Since neither L_b nor Pmon vanishes at -b, g(-b)=0. Hence F=N!Omega/[L_b Pmon(t+b)] is an integer polynomial of degree s: the dividend is integral and every removed factor is monic integral. In fact

    F/W = L_s [alpha+sum_(k=0)^(s-1) eta_k/((b-k)(t+k))].

Set p_k=binom(b,k) binom(s-1,k), A_k=(b-k)(s-1-k), e_k=k+(b-k)z, P=product_(k=0)^(s-1)e_k. Write U_k=P/e_k, U_(k,k+1)=P/(e_k e_(k+1)), which are nonnegative polynomials. Since binom(b-1,k)/(b-k)=binom(b,k)/b, the transformed numerator M=(1-z)^s F(bz/(1-z))/W is exactly

    M = alpha P + (1/(bD)) sum_k p_k [bs-(q+1)k] (1-z) U_k.  (1)

Thus the endpoint coefficients of F are W times the coefficients of M divided by b^s. We prove positivity and uniform mass simultaneously.

## 2. Hypergeometric flux and exact allocation

The finite binomial identities are

    p_k A_k = p_(k+1)(k+1)^2     (0<=k<s-1),
    A_(s-1)=0,
    bs-(q+1)k = A_k-k^2+b-2k,
    sum p_k=binom(q-1,s-1)=sD/q.

For the drift A_k-k^2, pair the outgoing and incoming masses in (1). Because e_(k+1)-e_k=1-z, the paired expression is p_k A_k (1-z)^2 U_(k,k+1). The remaining term obeys (b-2k)(1-z)=b(1+z)-2e_k. Consequently

    M = c0 P
       +(1/(bD)) sum_k p_k b(1+z) U_k
       +(1/(bD)) sum_(k=0)^(s-2) p_k A_k (1-z)^2 U_(k,k+1),  (2)
    c0=alpha-2s/(bq)=s(s-1)/(bq(b+1))>=0.

Only the middle coefficient of (1-z)^2 is negative. At vertex k allocate fraction A_k/b^2 of its positive term p_k b(1+z)U_k to edge (k,k+1) and fraction k^2/b^2 to edge (k-1,k); absent edges cost zero. This uses at most the available term, since s<=b gives

    A_k+k^2 <= (b-k)^2+k^2 <= b^2.

On edge (k,k+1), both allocated masses are p_k A_k/b^2 by the flux identity. Group them with the signed term. The resulting numerator over U_(k,k+1), after removing the common p_k A_k/(bD), is

    (1-z)^2 + (1+z)(e_k+e_(k+1))/b
      = [1+(2k+1)/b] + [3-(2k+1)/b] z^2.

Its middle coefficient is exactly zero and both other coefficients are nonnegative, since k<=s-2<b. All vertex remainders are nonnegative. This proves M>=_c c0 P; no approximate root location, sign-pattern-only argument, or asymptotic assumption occurs.

## 3. Integer reserve

Let lambda_j be the real endpoint coefficients of the integer degree-s polynomial F, using E_j=t^j(t+b)^(s-j). The constant is lambda_0=C s!/b^s, from the k=0 residue. For j>=1 each coefficient [z^j]P is at least b(s-1)!: choose the slope terms of precisely e_1,...,e_(j-1), whose product relative to their intercept terms is binom(b-1,j-1)>=1. Equation (2) and the nonnegative allocation therefore give

    lambda_j >= (C s!/b^s) * D(s-1)/(q(b+1)),  j>=1.

For s>=3, D>=binom(b+3,3), s-1>=2 and q<=2b, so the ratio is at least (b+2)(b+3)/(6b)>=1. Hence all coefficients are at least lambda_0. The previously established b<=32 and s<=min(b,32) theorems already handle s<=32. For the new range b>=s>=33,

    lambda_0=C s!/b^s
      = product_(j=2)^b (1+(s+j)/b) * product_(j=s+1)^b (b/j)
      >= (3/2)^floor(b/2).

When b>=40, this is at least b^2: both b=40 and 41 satisfy it, and b->b+2 increases the left side by 3/2 while increasing b^2 by at most (42/40)^2. When 33<=b<=39, each factor in the first product is >=3/2 (s>=33), giving (3/2)^(b-1)>b^2. Therefore lambda_j>=b^2>=s(b-1).

The [degree-preserving integer endpoint conductor](row-core-short-and-eight-agent77.md#2-a-degree-preserving-integer-endpoint-conductor) applies with K=b,d=s: expand in the integral triangular basis t^j(t+1)^(d-j), perform Euclidean radix carries K(t+1)=(t+K)+(K-1)t, and keep nonnegative digits. The per-coordinate charge of all d levels is at most d(K-1), so all remaining endpoint multiplicities are nonnegative integers. No dilation of N! occurs. Restoring the common monic shift factors proves the theorem. The previously established smaller cases are inherited at author level.

For any K'<b, reciprocity gives Omega(-K'-1)=0; all nonzero degree-N words with shifts in [0,K'] have the same strict sign there. Thus the smaller real cone cannot contain Omega, proving sharpness.

## 4. Exact diagnostic

Run [rowflux77.py](../sims/rowflux77.py). Forty new parameter pairs b>=s>=33 up to b=300: 2,969 exact endpoint coefficients, independent reconstruction of the flux grouping, exact integer reserve and 160 conditional-count evaluations at t=1,2,3,5. The theorem is the all-parameter algebra above, not the finite test. The complete general r>b and long-column r=b,s>b regimes remain open outside the earlier established ranges. Independent proof review and scoped novelty remain pending.
