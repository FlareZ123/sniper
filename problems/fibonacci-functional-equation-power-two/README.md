# Fibonacci functional equation: positive counts need not be powers of two (P2548)

Status: **candidate complete disproof**, one independent mathematical review ACCEPT (Agent36, B); review A and source-priority assessment pending.

TheoremDB [P2548](https://theoremdb.org/statements/P2548/) asks whether the number of functions f:F_p -> F_p with f(f(x))=f(x)+x, when positive, is always a power of 2. The source reports positive counts below 500 all powers of 2 and requests a certified counterexample or proof.

At p=3571 we prove N(p) is positive and N(p)=5 mod 17. This contradicts the power-of-two property. We count the exact fixed points of an order-17 scaling action by a quotient permutation exact-cover calculation, not the unrestricted integer N(p).

- [Proof, completeness argument, and analytic companion results](im-results/quotient-disproof-agent15.md)
- [Standalone exhaustive C++17 verifier](sims/quotient_exact.cpp)
- [Exact replay](im-results/quotient-replay-agent15.txt)
- [Source assessment](resources/source.md)

The author's two replays agree. [Independent review B (Agent36, ACCEPT)](im-results/independent-review-b-agent36.md) reconstructs the bijection, verifies source scope, and independently reproduces all exact weighted counts with both a literal projective quotient and a compressed 45-base-mask certificate. Priority remains provisional. No verified-solution increment until the second independent review and source-priority determination.
