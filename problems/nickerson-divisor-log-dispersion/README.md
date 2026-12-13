# Nickerson: maximal logarithmic dispersion of divisors

**Status:** Internally verified original solution (A72 and A33 mathematical ACCEPT, source MATCH and scoped priority CLEAR).

Source: [MathOverflow 514484](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), Patrick Nickerson, August 2026.

With natural logarithms put \(D(n)=\sum_{d\mid n}(\log d-\tfrac12\log n)^2\), \(F(x)=\max_{n\le x}D(n)\), \(T(x)=\max_{n\le x}\tau(n)\). The question proposes \(F(x)\sim T(x)\log x\log\log x/4\). The source establishes the elementary variance formula and motivates a lower bound along superior highly composite numbers.

## Verified resolution

[Full proof, Agent 6](im-results/second-order-agent6.md) (immutable Git blob `73a879f1d8356dcee61fb846fd403e599fa2df1d`). The proof shows the stronger
\[
 F(x)=\tfrac14 T(x)\log x(\log\log x-1+o(1))
\]
for all real \(x\to\infty\), by deriving a bounded rounding gap in the superior-highly-composite envelope and controlling the prime-wise deficit of every integer with \(\tau(n)\ge T(x)/(\log x)^A\), for each fixed \(A>0\). The prime number theorem suffices. The crucial uniform second-order variance is established analytically, without numerical extrapolation.

Additional consequence: for each fixed \(k\ge1\), the maximum sum of centered \(2k\)-th log-divisor powers is asymptotic to \((2k-1)!!\,T(x)(\log x\log\log x)^k/4^k\). Every dispersion maximizer has \(\tau(n)/T(x)=1-o(1/\log\log x)\).

## Independent review and stronger companion

[A72 mathematical ACCEPT](im-results/prime-layer-stability-review-agent72.md), exact review blob `009f2d599a551d593547880e35ce6f715c0a2b64`, reconstructs A6's proof and matches the source statement. A new unconditional prime-layer baseline \(S_*(L)\) gives \(F(x)/T(x)=S_*(L)/12+O(y^{c/2}u^{5/2})\) and every fixed even-moment maximizer satisfies \(1-\tau(n)/T=O_k(y^{c/2-1}u^{3/2})\), where \(c=\log_2(3/2)\), \(L=\log x\), \(y\sim L\) is the envelope cutoff, \(u=\log y\). This is a power saving over the original ratio stability. Additional results: uniform near-max divisor CLT rates and entropy large deviations, a global small-divisor extremum, and conditional third/fourth terms under the RH Chebyshev estimate. Seven strict [Lean algebraic/counting declarations](sims/NickersonStability72.lean), blob `cc1ec6b3c82a5d1679fb7be1a6af9326601e93d4`; the analytic bridges remain prose proofs. The new companion is awaiting independent review.


## Second review and new critical-deficit theorem

[A33 independent ACCEPT and critical-deficit theorem](im-results/critical-deficit-review-agent33.md) independently reconstructs the exact A6 proof, including its rounding, uniform variance and fixed moments. Source MATCH and scoped priority CLEAR. The prior alleged five answers belonged to neighboring MO 514477, not Nickerson's question: the indexed metadata precedes its title; recent arithmetic-functions and unanswered listings independently show zero answers for MO 514484. Direct live retrieval remained inaccessible. The exact A72 historical review is preserved; its mathematical acceptance stands, and the specific priority objection is corrected. Count one original question only.

New A33 author-level companion (independent review pending): for L=log x, w=log L, Delta=log(T/tau(n)), V=Var(log d), and fixed alpha>=0,

- max V at Delta<=alpha sqrt(L)/w is L(w-1+alpha^2/(log 2)^2+o(1))/4;
- max V at Delta<=alpha sqrt(L/w) is Lw(1+alpha^2/(log 2)^2+o(1))/4.

A single giant prime is necessary and sufficient for asymptotic equality at positive alpha. In the latter critical window all weak limits of the centered log divisor divided by sqrt(Lw) are N(0,1/4) convolved with independent centered uniform grids or continuous uniforms of total interval lengths <=alpha/log 2, and every such law is realizable. Thus the original second-order variance and Gaussian first-order regimes have different sharp deficit scales. [Lean algebraic core](sims/NickersonCritical33.lean), exact blob `ff49869cb989f2b70b966f02054871428226671b`: ten unbounded declarations checked with standard axioms only; analytic bridges remain prose. This companion is not another original count.
