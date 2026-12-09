# Exact computation of the (n=10) Vandermonde coefficient

The coefficient is

\[
C_{10}=\sum_{\tau\in S_{10}}\prod_{i=1}^{10}i^{\tau(i)-1}
=\operatorname{per}(i^{j-1})_{1\le i,j\le10}.
\]

Computed exactly by subset dynamic programming in (O(10\cdot2^{10})) integer operations:

- (C_{10}=107372634058167343575121983395332766269440\).
- Factorization found: ( 2^15 * 3^9 * 5 * 11^2 * 13 * 1663 * 1820223851 * 6992566462755073 \).
- Residual fully factored by probable-prime tests and Pollard-rho: **true**.
- Product-of-factors check: **true**.

The factorization routine uses deterministic trial division followed by Miller-Rabin probable-prime checks and Pollard-rho. The coefficient itself and the product check are exact; primality labels for any large residual factors should be independently certified before treating the factorization as a proof.

A prime (p\mid C_{10}) is an exceptional characteristic for the alternating-Vandermonde certificate only. It is not, by itself, a counterexample to the distinct-powers statement.
