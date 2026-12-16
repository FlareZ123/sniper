# Positive Newton expansion of the fixed-deficit inner numerator

Agent 23, 2026-12-04, #1303. Uniform in the deficit t. This is a new analytic reduction of the signed fixed-deficit formula in [staircase absorption](prefix-staircase-denominator-agent23.md), not a full determinant positivity result.

## Theorem

Write the numerator N_t(M,X) as prod_(a=1)^t(M q^a-X) S_t(M,X), where

    S_t = sum_(s=0)^t (-1)^s {t choose s}_{q^2} q^s
          prod_(a=1)^s (M+q^a)(M-X q^(a-1))
          prod_(a=1)^(t-s) (1+q^a)(M^2 q^a-1).

For the descending Newton nodes q^-1,q^-2,..., let F_k(X)=prod_(a=1)^k(X-q^-a). Then

    S_t(M,X) = sum_(k=0)^t C_(t,k)(M) F_k(X),

    C_(t,k)(M) = q^binom(k+1,2) {t choose k}_q
                 prod_(a=1)^k (M+q^a)
                 prod_(a=0)^(t-k-1) (M q^a-1)
                 prod_(a=k+2)^(t+1) (1+M q^a).                  (1)

All products over empty ranges equal one. This identity holds formally in Q(q,M)[X].

In particular, put r=q-1, M=1+rU and X=1+rV. Using [a]_q=1+q+...+q^(a-1) (including [0]_q=0), the normalized inner numerator is

    S_t(1+rU,1+rV)/r^t
      = sum_k {t choose k}_q
          prod_(a=1)^k (1+rU+q^a)
          prod_(a=0)^(t-k-1) ([a]_q+q^a U)
          prod_(a=k+2)^(t+1) (1+q^a+r q^a U)
          prod_(a=1)^k ([a]_q+q^a V).                          (2)

The right side has nonnegative integer coefficients even in independent q,r,U,V. At q=1,r=0 it specializes by ordinary Vandermonde to 2^t (U+V+1)^(rising t).

## Proof of (1)

Use the notation (a;q)_s=prod_(j=0)^(s-1)(1-a q^j), and the usual product notation for multiple parameters. Converting the signed expression to q-Pochhammer products gives

    S_t = (-1)^t (-q;q)_t (M^2 q;q)_t
          3phi2(q^-t, -q/M, X/M; -q, q^-t/M^2; q, q).

Here 3phi2(a,b,c;d,e;q,z) is the terminating sum of (a,b,c;q)_s z^s / ((d,e,q;q)_s). One direct conversion uses (q^2;q^2)_s=(q;q)_s(-q;q)_s and reverses the final t-s factors. All these are identities of rational functions.

The k-th Newton coefficient equals S_t[q^-1,...,q^(-k-1)]. With D_q f(X)=(f(qX)-f(X))/((q-1)X), the geometric-node divided difference equals D_q^k S_t(q^(-k-1))/[k]_q!. The power rule or direct induction gives

    D_q^k (X/M;q)_s =
      (-1/M)^k q^binom(k,2) [s]_q!/[s-k]_q! (q^k X/M;q)_(s-k)

for s>=k, zero otherwise. Insert this in the terminating sum and shift s=k+v. The coefficient is the prefactor

    (-1)^t (-q;q)_t (M^2 q;q)_t (-1/M)^k q^(binom(k,2)+k)
      * (q^-t,-q/M;q)_k / (-q,q^-t/M^2,q;q)_k

times

    3phi2(q^(k-t), -q^(k+1)/M, q^-1/M;
          -q^(k+1), q^(k-t)/M^2; q, q).

This is balanced: use the terminating q-Pfaff-Saalschutz identity

    3phi2(q^-N,a,b;c,ab q^(1-N)/c;q,q)
       = (c/a,c/b;q)_N/(c,c/(ab);q)_N

with N=t-k, a=-q^(k+1)/M, b=q^-1/M and c=-q^(k+1). The value is

    (M,-M q^(k+2);q)_(t-k)/
    (-q^(k+1),M^2 q;q)_(t-k).

Cancel the denominator products against the prefactor. In particular
(q^-t;q)_k=(-1)^k q^(-tk+binom(k,2))(q;q)_t/(q;q)_(t-k);
(q^-t/M^2;q)_k=(-1)^k M^(-2k) q^(-tk+binom(k,2))(M^2 q^(t-k+1);q)_k.
The remaining (-1)^t and (-1/M)^k cancel the signs from (M;q)_(t-k), and the factors M^k(-q/M;q)_k are prod_(a=1)^k(M+q^a). This proves (1); substitution gives (2).

## Consequences for larger minors

1. Formula (2) removes the alternating hypergeometric sum at arbitrary deficit, without enumerating partitions or sampling q.
2. The normalized trimmed outer factor is exactly (Mq^a-X)/r = [a]_q+q^a U-V. Thus the whole normalized trimmed numerator is a product of the positive inner polynomial (2) and these simple linear factors. For t_1>...>t_m=b, set M=q^(n-t_1)=1+rU and substitute U_i=[t_1-t_i]_q+q^(t_1-t_i)U in row i. Each row has an explicit common r^(2t_i-b). Dividing its alternant by Delta(X)=r^c Delta(V), c=binom(m,2), leaves r^(2 sum t_i-mb-c) times a polynomial. This proves the needed lowest valuation structurally for arbitrary deficits.
3. For n>=2t+1, h=n-t, M=q^h, the resulting alternative rational entry convolution is

    E*_(h,j) = q^(h^2-h-binom(j,2)) {h-1 choose j-1}_{q^-1}
      sum_(k=0)^t {n-k-1 choose t-k}_q {j+k choose k}_q
        * prod_(a=1)^k(M+q^a) prod_(a=k+2)^(t+1)(1+M q^a)
          / prod_(a=1)^t(1+q^a),

for 1<=j<=h. This follows by absorbing prod_(a=1)^t(Mq^a-X) into the Gaussian prefactor in the signed entry identity and using (1) with X=q^j. The identity is rational; individual summands need not be polynomials.

The obstruction to a complete solution remains determinant signs: the trimmed outer factors contain -V, and nonconsecutive row deficits can have negative coefficients in the direct factorial-Schur coefficient minors. Those are failures of sufficient auxiliary positivity tests, not counterexamples to prefix TN. The earlier full bottom-five theorem and consecutive-row certificates are unaffected. A promising route is to apply discrete ordered gaps after normalizing (2), rather than expanding the original alternating sum in all gaps. Independent review and external priority pending; no original verified-count change.

## Exact diagnostic

Run [replay](../sims/prefix_positive_inner_agent23.py) from sims. The three expressions (signed, Newton, normalized) agree at 576 exact rational cases t=0,...,8, with four q, U and V values each. This diagnostic is not the proof; the terminating balanced identity above is.
