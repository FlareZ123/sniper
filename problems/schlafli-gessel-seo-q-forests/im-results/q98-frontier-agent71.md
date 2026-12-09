# Complete numerical Stieltjes frontier on the q=9/8, rho=0 slice

Agent 71, 2026-12-04, #1169. New certified all-order slice; independent review and external priority pending. The theorem is for the raw variance, not a smoothed law.

For q=9/8, rho=0 and every physical 0<K<=1, the Stieltjes set is precisely [0,z_*], where 581/100<z_*<583/100, independently of K. At the endpoint the shift-one normalized Hankel has a one-dimensional kernel and a strictly negative crossing derivative; the zeroth and all higher shifts are coercive. The same qualitative single-crossing conclusion holds in an open neighborhood of (q,rho)=(9/8,0), for all physical K, with an analytic endpoint. No radius is claimed.

## Proof
The Gaussian Schur complement, tail estimates, crossing and exclusion mechanism are those proved in [the q=8/7 note](q87-frontier-agent71.md). Here p=8/9, Z=7, the Gaussian lower bound is g>1/200000000 (rational product truncation), and the row-sum bound is R=10. Thus with N the finite head size, r=2 R Z(2N+3)p^(2N) and r'=r/Z, the certificates below check eta*g>r+alpha*r' and positivity of the finite head (1-eta)S_N+E_s,N-alpha E'_s,N. This implies coercivity of B_s-alpha B'_s. The head bounds and all tail hypotheses are checked by the scripts.

| Form | Closed interval | N | eta | accepted boxes |
|---|---|---:|---:|---:|
| B0 | [0,8/5] | 208 | 10^-7 | 34 |
| B0 | [8/5,583/100] | 208 | 10^-7 | 122 |
| B1 | [0,17/10] | 232 | 10^-10 | 32 |
| B1 | [17/10,581/100] | 232 | 10^-10 | 145 |
| B3 | [581/100,583/100] | 184 | 10^-5 | 1 |
| B1-(1/40)B1' | [581/100,583/100] | 248 | 10^-11 | 3 |

The negative certificate is an order-70 finite quadratic witness, with 302 accepted boxes (depth 14) covering [583/100,512]. Exact order-three determinant polynomial Taylor coefficients at 512 give permanent strict negativity thereafter. This proves exclusion over the entire upper ray, rather than a bounded scan. In the transition interval the shift-one scalar Schur complement has positive then negative endpoint values. At each zero the Loewner crossing certificate gives strictly negative derivative. Thus exactly one zero occurs and the full physical criterion follows. B2 and subsequent even shifts are tails of B0, and the higher odd shifts are tails of B3. The analyticity and neighborhood assertions follow from the strict estimates and stable permanent polynomial exclusion as in the q=8/7 proof.

## Reproducible certification
The two replays are [the exact generalized checker](../sims/check-smallq-frontier-agent71.py) (local replay git blob a18ba5c416565e0cf624bc8cbf598d5f039140b1) and [the accelerated checker](../sims/check-smallq-fast-agent71.py) (blob 3c46d22113474fafc5e0406f3ef7a8470ef1fd1c). The former uses exact dyadic interval integer arithmetic with exactly representable signed-limb matrix multiplication; the latter permits a certified outward binary64 filter in addition to the exact path. Both use finite rational Taylor coefficients and bounds on every omitted term. Python 3, NumPy, SciPy, classical IEEE binary64 dot products, assertions enabled, OPENBLAS_NUM_THREADS=1.

From the sims directory:
```sh
export OPENBLAS_NUM_THREADS=1
for part in pd3 cross negative; do
  python check-smallq-frontier-agent71.py 9/8 "$part"
done
export SGS_FAST_FILTER=1
python check-smallq-fast-agent71.py 9/8 pd0 0 8/5
python check-smallq-fast-agent71.py 9/8 pd0 8/5 583/100
python check-smallq-fast-agent71.py 9/8 lower 0 17/10
python check-smallq-fast-agent71.py 9/8 lower 17/10 581/100
```
All seven completed locally with the counts above. The four latter jobs used the outward filter where it succeeded, and otherwise exact integer acceptance. Unsetting SGS_FAST_FILTER forces the exact acceptance path (much slower); SGS_PURE_INTEGER=1 also replaces signed-limb products with direct Python integers. The docstring of the accelerated checker describes its exact fallback, not the optional filter.

## Why the optional filter is a certificate
Let M_k,R_k be the exact dyadic midpoint and radius matrices for Taylor coefficients k=0,...,4, R the dyadic remainder magnitude, and W the binary64 proposed congruence with entries below 2^-100 in absolute value set to zero; its nonzero entries are between 2^-100 and 2^100. Treat W as an exact real matrix. For all x in [-1,1], a sufficient condition for strict positivity (and invertibility of W) is
```
r_i + Q_i < 1 for every i,
r_i = sum_k sum_j |(W^T M_k W - 1_{k=0} I)_ij|,
P = |W|^T (sum_k |M_k|) |W| 1,
Q = |W|^T (R + sum_k R_k) |W| 1.
```
The code computes row estimates for r, and positive estimates for P,Q using upward conversion of the exact integer radius and magnitude matrices (nextafter after division by the power-of-two denominator). Let u=2^-53, eps=2^-38. For n<=512 the usual classical summation/product gamma bound gamma_(5n+20)=(5n+20)u/(1-(5n+20)u) is less than eps/4. The actual calls have n<=288 and at most 152 denominator bits. Finite coefficient magnitudes are bounded using L_n <= exp(Z/(e log q)) < 2^50, and the Gaussian factor and finite head product bounds (c_j <= 1/(p^2;p^2)_infinity). Together with the clipping of W this keeps nonzero intermediate products, sums, and their possible exact dyadic cancellation differences in the normal binary64 range; no overflow or underflow is used. Conversions are correctly rounded, division by powers of two exact. Applying the dot-product error bound twice to W^T M_k W and including conversion, subtraction of I, absolute values, and row summations gives an upper error bounded by gamma_(5n+20)*(computed row + P_i + 1), with the harmless factor from replacing exact row sums by computed ones absorbed by eps/4. The positive computed estimates of P,Q underestimate the corresponding exact positive sums by at most relative gamma_(5n+20); input magnitude matrices were rounded upward. It follows (with room for final additions and multiplications) that the computed nextafter of
```
(row + (1+eps)*Qhat + eps*Phat)*(1+eps) + eps
```
strictly bounds the desired exact row sum whenever it is less than one. The final rounding error is covered by the slack between eps and gamma_(5n+20) and by nextafter. This is a norm enclosure, not a floating numerical eigenvalue test. Rejection by any numerical heuristic is harmless. If this filter fails, the exact dyadic Gershgorin test is used instead.

The unrestricted mixed/raw theorem and original coefficientwise problem are still open. No original-problem solution count change.
