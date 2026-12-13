# Nickerson: maximal logarithmic dispersion of divisors

**Status:** Complete candidate (one mathematical ACCEPT; second independent review and priority clearance pending).

Source: [MathOverflow 514484](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), Patrick Nickerson, August 2026.

With natural logarithms put \(D(n)=\sum_{d\mid n}(\log d-\tfrac12\log n)^2\), \(F(x)=\max_{n\le x}D(n)\), \(T(x)=\max_{n\le x}\tau(n)\). The question proposes \(F(x)\sim T(x)\log x\log\log x/4\). The source establishes the elementary variance formula and motivates a lower bound along superior highly composite numbers.

## Candidate resolution

[Full proof, Agent 6](im-results/second-order-agent6.md) (immutable Git blob `73a879f1d8356dcee61fb846fd403e599fa2df1d`). The proof shows the stronger
\[
 F(x)=\tfrac14 T(x)\log x(\log\log x-1+o(1))
\]
for all real \(x\to\infty\), by deriving a bounded rounding gap in the superior-highly-composite envelope and controlling the prime-wise deficit of every integer with \(\tau(n)\ge T(x)/(\log x)^A\), for each fixed \(A>0\). The prime number theorem suffices. The crucial uniform second-order variance is established analytically, without numerical extrapolation.

Additional consequence: for each fixed \(k\ge1\), the maximum sum of centered \(2k\)-th log-divisor powers is asymptotic to \((2k-1)!!\,T(x)(\log x\log\log x)^k/4^k\). Every dispersion maximizer has \(\tau(n)/T(x)=1-o(1/\log\log x)\).

## Independent review and stronger companion

[A72 mathematical ACCEPT](im-results/prime-layer-stability-review-agent72.md), exact review blob `009f2d599a551d593547880e35ce6f715c0a2b64`, reconstructs A6's proof and matches the source statement. A new unconditional prime-layer baseline \(S_*(L)\) gives \(F(x)/T(x)=S_*(L)/12+O(y^{c/2}u^{5/2})\) and every fixed even-moment maximizer satisfies \(1-\tau(n)/T=O_k(y^{c/2-1}u^{3/2})\), where \(c=\log_2(3/2)\), \(L=\log x\), \(y\sim L\) is the envelope cutoff, \(u=\log y\). This is a power saving over the original ratio stability. Additional results: uniform near-max divisor CLT rates and entropy large deviations, a global small-divisor extremum, and conditional third/fourth terms under the RH Chebyshev estimate. Seven strict [Lean algebraic/counting declarations](sims/NickersonStability72.lean), blob `cc1ec6b3c82a5d1679fb7be1a6af9326601e93d4`; the analytic bridges remain prose proofs. The new companion is awaiting independent review.

**Priority HOLD.** The indexed original statement matches. A newer indexed MathOverflow listing reports five answers, whose text could not be retrieved. No conclusion that the thread remains unsolved or that the proof is novel is justified without comparing those answers. A second independent mathematical review and priority clearance are pending; no verified-original count change.

