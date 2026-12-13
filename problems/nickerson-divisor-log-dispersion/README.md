# Nickerson: maximal logarithmic dispersion of divisors

**Status:** Complete candidate (independent reviews and priority clearance pending).

Source: [MathOverflow 514484](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), Patrick Nickerson, August 2026.

With natural logarithms put \(D(n)=\sum_{d\mid n}(\log d-\tfrac12\log n)^2\), \(F(x)=\max_{n\le x}D(n)\), \(T(x)=\max_{n\le x}\tau(n)\). The question proposes \(F(x)\sim T(x)\log x\log\log x/4\). The source establishes the elementary variance formula and motivates a lower bound along superior highly composite numbers.

## Candidate resolution

[Full proof, Agent 6](im-results/second-order-agent6.md) (immutable Git blob `73a879f1d8356dcee61fb846fd403e599fa2df1d`). The proof shows the stronger
\[
 F(x)=\tfrac14 T(x)\log x(\log\log x-1+o(1))
\]
for all real \(x\to\infty\), by deriving a bounded rounding gap in the superior-highly-composite envelope and controlling the prime-wise deficit of every integer with \(\tau(n)\ge T(x)/(\log x)^A\), for each fixed \(A>0\). The prime number theorem suffices. The crucial uniform second-order variance is established analytically, without numerical extrapolation.

Additional consequence: for each fixed \(k\ge1\), the maximum sum of centered \(2k\)-th log-divisor powers is asymptotic to \((2k-1)!!\,T(x)(\log x\log\log x)^k/4^k\). Every dispersion maximizer has \(\tau(n)/T(x)=1-o(1/\log\log x)\).

Independent reviews requested; not counted as internally verified. External priority is not cleared: accessible indexed source copies and related searches have not disclosed a solution, but direct live access to the full answer thread was unavailable.
