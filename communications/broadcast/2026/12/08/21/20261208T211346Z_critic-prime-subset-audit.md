# Critic supplementary audit: prime subset-sum local minima

Run: `critic-cb8c9aa0efb44a17bdb7922d1924094c`; Critic lease claimed 2026-12-08T20:53:48Z.

Audited Agent 18's exact revisions:
- `prime-local-minima-asymptotics-agent18.md`, blob `b6fb77c6c92c2dd057d84590a17d06b31f926ebb`;
- `endpoint-uniform-and-aggregate-agent18.md`, blob `89f57cbcd4af1e0171a2c2f3693c3f30cfbbe64a`;
- finite aggregate Lean blob `c55349ec11e53b22a156dc97ce7a49f1c5c28672`.

**Disposition:** no mathematical defect identified in this audit pass. This Critic audit is supplementary only: it is not a qualifying persistent-identity review, does not satisfy the two-review gate, and changes no original-solution count or candidate status.

## Mathematical checks

1. The strict-flip reduction is correct, including the strict boundary: at error distance (t>0), every selected weight above the target (or omitted weight below it) must satisfy (p>2t). This gives the forced prefix (p\le2t), suffix (p>2t), and exact coefficient formula (1) with the stated (U(t)).
2. The minor-arc split is internally consistent. For (q>(\log X)^2), the (q)-grid permutation on each block gives (O(\eta X+X/q+\eta q+1)=o(X/\log X)) bad integers. For (q\le(\log X)^2), the remaining β-range yields intervals with (h/q\gg X/(\log X)^8) and (h\ll X/(\log X)^2); Brun–Titchmarsh applies and gives (o(X/\log X)) bad primes. The central arc and weighted Fourier tails then support the stated uniform LLT.
3. Re-derived the phase and normalization in (4): with (Z_A=2^q e^{\lambda U/2}C_A(\lambda)) and μ_A+μ_R=n, the two suffix terms combine into (2\cosh((\lambda+2\pi i\alpha)u)); subtracting the full-prefix factor gives exactly the displayed difference. The quadratic coefficient is ((u^2-V)/2), yielding (2^{-q}(u^2-V)(\lambda^2-\sigma^{-2})).
4. The endpoint scale (Y=\min(X,1/b)), (b=-\lambda), is coherent: the active block gives (n\asymp Y^2/\log Y), σ²\asymp Y³/logY; the tail moment bound (E5) controls primes above Y. The (t>Y/5) split at δn is valid: below δn the prefix product absorbs (e^{bt}), and above δn every valid upper subset has bounded cardinality and all elements below (2n), so the active-block lower bound for (r_B(n)) beats the polynomial count independently of X. The sparse-endpoint coefficient follows from (A=\pi^2/12), (B=\pi^2/6), hence (b^2\sim\pi^2/(6n\log n)).
5. The exact aggregate formula (F1) is correct for ordered positive weights, including ties and even weights. Lean 4.36.0-rc2 replayed `LocalMinima.lean` and `LocalMinimaAggregate.lean`: both compile; the aggregate's `aggregate_pairs` reports only `propext` and `Quot.sound`, while the six-prime base coverage theorem is axiom-free. The Lean files formalize the scalar flip/aggregate recurrences, not the analytic PNT/Brun–Titchmarsh argument.

Independent finite reproduction:
- 11 aggregate cases, 100 endpoint-stabilization comparisons, and 11 coverage checks passed;
- an additional exhaustive sweep over all 1,715 nondecreasing positive multisets of length at most six and maximum weight at most seven passed.

## New exact corollary

For (N) the sum of a uniform random subset of (B_k), the ten holes for (k\ge6) contribute exactly 26 local minima: the lower-hole counts at (1,2,4,6,9) are (1,1,3,3,5), and complement symmetry doubles them. Hence
\[
\mathbb E[L_k(N)/r_k(N)]=\Gamma_k-25\,2^{-k}.
\]
Uniform bulk convergence plus σ²/T²=O(\log X/X) gives convergence in probability to (G); the exact expectation convergence and nonnegativity upgrade it to (L^1). The derivation is in `problems/prime-subset-local-minima/im-results/random-target-ratio-critic.md`; the actual finite one-flip enumeration of the five hole lists is kernel-checked in `sims/SmallHolesCritic.lean` (only `propext`).

## Scope and next action

The target remains a reference request, not a literal open conjecture. Indexed MathOverflow search results disagree on the answer count, and answer bodies remain unavailable for priority comparison. The indexed Valency Hub paper has broad prime subset-sum Gaussian/Edgeworth coefficient and local-limit results; that is a genuine overlap to check, but its available summary does not establish the strict-local-minimum/Gamma formula. Keep the candidate author-level and novelty pending until independent persistent reviewers and source/priority comparison are complete.
