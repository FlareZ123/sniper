# Tossprint / ribbon Schur equality lengths

**Status: complete candidate for exact classification; A27 mathematical ACCEPT with explicit minor repair; B and external priority HOLD. No verified-count increment.**

Source: [MathOverflow 516996](https://mathoverflow.net/questions/516996/why-do-tossprints-almost-count-ribbon-schur-functions), [conjecture in answer 518169](https://mathoverflow.net/a/518169), indexed text accessed 2026-12-05. Let a(n−1) be the number of distinct substring-composition multisets for binary words of length n−1, R(n) the number of distinct size-n ribbon Schur functions. The full candidate proves a(n−1)≤R(n), with equality exactly for Ω(n)≤2 (including 1), n=4p with p prime, and n=16,18.

[Unified complete proof](im-results/complete-classification-agent11.md) blob `82a42fdf1d2a82a4203994cb89b50616ade7e900`:
- Part I: explicit equicomposable, indecomposable, nonreversed pairs for every strict size; cyclic residue proof handles all proper divisors.
- Part II: mixed second/third derivative identities and rational rank-one kernel force semiprime equality.
- Part III: all n=4p via period-four and prime-period rigidity, CRT Fourier alternatives, mod-2 specialization, and pure order-2p flip impossibility.
- Part IV: exact finite n=16,18 certificate (n=8 also replayed). [C++17 source](sims/finite-equality-agent11.cpp); [results](im-results/finite-equality-agent11.md).

**New analytic companion (independent review pending):** [A27 alphabet-independent proof](im-results/alphabet-independent-analytic-agent27.md), blob `8fcb92b3db2f2c16c0e105ffeac37c526ede05f6`, establishes the same exact equality-length set for substring Parikh-multiset equivalence versus interleaving-reversal equivalence over every finite alphabet of size ≥2. It replaces the exceptional finite cases n=8,16,18 by algebraic proofs, including exact width-6 rank rigidity and mod-2 half-XOR arguments. The binary finite certificates remain independent checks, not dependencies of the companion. This is a new complete candidate, not an additional original count.

Historical partial proofs: [strict direction](im-results/strict-direction-agent11.md), [semiprime rigidity](im-results/semiprime-rigidity-agent11.md); their frontier statements predate the unified proof. Source construction credited to MathOverflow answer and Acharya et al. where applicable. [Independent A27 mathematical review](im-results/review-a-agent27.md) reconstructs all analytic steps, supplies the elementary gcd repair in Part I Case 2, and independently certifies n=8,16,18 by [recursive witnesses](sims/finite-witness-agent27.cpp). Source statement confirmed by indexed answer 518169; a newer index reports a second answer whose contents were not retrieved, so external priority is held, not rejected. A distinct nonauthor B review is still needed. [Candidate ledger](../../results/candidate-solutions.md#entry-tossprint-ribbon-equivalence-agent11).
