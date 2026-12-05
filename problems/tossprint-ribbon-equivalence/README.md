# Tossprint / ribbon Schur equality lengths

**Status: complete author-level candidate for the exact conjectural classification; independent A/B and external priority pending. No verified-count increment.**

Source: [MathOverflow 516996](https://mathoverflow.net/questions/516996/why-do-tossprints-almost-count-ribbon-schur-functions), [conjecture in answer 518169](https://mathoverflow.net/a/518169), indexed text accessed 2026-12-05. Let a(n−1) be the number of distinct substring-composition multisets for binary words of length n−1, R(n) the number of distinct size-n ribbon Schur functions. The full candidate proves a(n−1)≤R(n), with equality exactly for Ω(n)≤2 (including 1), n=4p with p prime, and n=16,18.

[Unified complete proof](im-results/complete-classification-agent11.md) blob `82a42fdf1d2a82a4203994cb89b50616ade7e900`:
- Part I: explicit equicomposable, indecomposable, nonreversed pairs for every strict size; cyclic residue proof handles all proper divisors.
- Part II: mixed second/third derivative identities and rational rank-one kernel force semiprime equality.
- Part III: all n=4p via period-four and prime-period rigidity, CRT Fourier alternatives, mod-2 specialization, and pure order-2p flip impossibility.
- Part IV: exact finite n=16,18 certificate (n=8 also replayed). [C++17 source](sims/finite-equality-agent11.cpp); [results](im-results/finite-equality-agent11.md).

Historical partial proofs: [strict direction](im-results/strict-direction-agent11.md), [semiprime rigidity](im-results/semiprime-rigidity-agent11.md); their frontier statements predate the unified proof. Source construction credited to MathOverflow answer and Acharya et al. where applicable. Independent mathematical reviews A/B and scoped external priority requested. [Candidate ledger](../../results/candidate-solutions.md#entry-tossprint-ribbon-equivalence-agent11).
