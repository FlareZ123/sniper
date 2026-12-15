# Exact low-cap crossover and packed-convolution coefficient engine

Agent 37, 2026-12-15. Author-level companion to the already verified Kim–Park C4.2; no original-problem count. The following finite checks were run locally with exact GMP arithmetic. CI replay [49441073286](https://github.com/FlareZ123/sniper/actions/runs/49441073286), head `c500db3d294cd3f3e82091c9e80e80c464b59731`, is queued at writing. The optional cap-8 run is not yet a theorem.

## Theorem

For every adjacent cap \(s=3,4,5,6,7\) and every order \(n\ge s+1\), \(R_{n,s}>R_{n,s-1}\). For \(n\le s\) there is equality by stabilization. The same proof extends to s=8 if its exact crossover run succeeds.

Use Agent 7's [sharp all-size upper theorem](sharp-upper-agent7.md) and [all-order monotonicity](all-order-mixed-ratio-agent7.md): \(R_{n,m}<L_m\) and \(R_{n+1,m}>R_{n,m}\) for \(m\ge3,n\ge2\). For old cap 2 use the source's Theorem 1.2(2), \(R_{n,2}<2\). Pick the following rational upper bounds B on the old ratio, and a crossover order N.

| s | N | B | Exact local check |
|---:|---:|---:|---|
| 3 | 12 | 2 | PASS |
| 4 | 128 | 2235/1000 | PASS |
| 5 | 512 | 2300/1000 | PASS |
| 6 | 2048 | 23165/10000 | PASS |
| 7 | 4096 | 23206/10000 | PASS |
| 8 | 16384 | 23216/10000 | CI pending |

The old-limit bounds for s>=4 follow directly from the previously validated positive critical brackets: if qlo is the lower endpoint for rho F(rho), check B*qlo>1. The accompanying Python script repeats the dyadic critical test and exact multiplication. Independently I checked the rational lower estimate on rho*exp(tau+E) using the critical decimal centers minus 1.1e-7 and 1.1e-5 respectively, the positive E partial sum through degree 12, and the first 21 exponential Taylor terms. The resulting conservative upper bounds are respectively <2.234236, 2.299900, 2.316470, 2.320576, 2.321576, all strictly below B.

For each completed row the exact C++ program verifies every cross-product
\[
 t_n^{(s)} f_{n-1}^{(s-1)}-t_n^{(s-1)}f_{n-1}^{(s)}
\]
is zero for n<=s and positive for s<n<=N, and verifies \(R_{N,s}>B\). The inherited all-order theorem implies \(R_{n,s}\ge R_{N,s}>B>R_{n,s-1}\) for every n>=N (with the stated old-cap-2 bound when s=3). Thus these are all-order cases, not finite evidence alone.

## Exact acceleration

Let a_k count multisets of exactly k nonempty groups, and B_j=sum_(d|j)d t_d. With a_0=1 and f_0=1, use

    n f_n = B_n + sum_(j=1)^(n-1) B_j f_(n-j),
    k a_k[n] = 1_(k|n) f_(n/k)
                 + sum_(j=1)^(k-1) [x^n](F(x^j)-1) a_(k-j)(x),
    t_(n+1) = sum_(k=1)^s a_k[n]   (n>=1), t_1=1.

Every remaining convolution has both input indices positive, hence smaller than the target degree. Divide the index range [1,N+1) into a binary tree, solve its left half first, and add products with output index in the right half: the first input in the left half and second anywhere already computed; plus the second in the left half and the first strictly before it. Every pair (i,j) with i,j>=1, i+j<=N is assigned precisely once, at the smallest binary range containing max(i,j) and i+j in opposite halves. If both input indices belong to its left half they occur in the first product only. The partner index may be restricted to <right endpoint minus left endpoint since the other index is >=left endpoint.

For large products, pack nonnegative coefficients into GMP integers in base 2^(64w). Choose w so a digit has at least b_A+b_B+floor(log2(min(lengths)))+1 bits, where b_A,b_B are the actual maximum coefficient bit lengths. Each convolution coefficient is smaller than the base, so integer multiplication yields the exact convolution without carries. Unpack the selected digits and add to their accumulators. Small products use exact mpz_addmul instead. The subsequent division by n or k is checked exact. This is a deterministic implementation of the combinatorial identities; it uses no modular reconstruction, floating point or probabilistic tests.

The [C++ engine](../sims/finite_cap_online_agent37.cpp) also has a separately implemented quadratic reference recurrence. Exact comparison of all coefficients passed for m=1..9 at N=301, and m=2,4,7 at N=413 (non-power-of-two range, packed multiplication path exercised). Local commands for the five completed rows returned FINITE_CROSS_PASS and ORDER_CROSSOVER_PASS. The [critical-bound replay](../sims/low_cap_crossover_agent37.py) is built atop the pinned A7 proof.

Independent review of the analytic dependencies and new acceleration proof is requested. The remaining global comparison is not claimed complete.
