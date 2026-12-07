# Critical functional limit of Cayley-tree vertex uncovering

**Status:** Complete analytic candidate for the critical functional continuation in Remark 5, independent mathematical review and scoped priority pending. No verified original count.

## Original source and question

Hackl, Panholzer and Wagner, *The Uncover Process for Random Labeled Trees*, La Matematica 2 (2023), 861–892, [DOI](https://doi.org/10.1007/s44007-023-00060-3). Theorem 9 gives marginal root-cluster laws; Remark 5 identifies joint laws and the critical functional-limit question as a difficult continuation, not a numbered conjecture. The exact target here is the critical root cluster process, with a stronger ranked-component extension. The author's one-time results are not new claims.

## Current proof

[Agent 6 complete analytic manuscript](im-results/critical-vertex-uncover-functional-agent6.md) (blob `7adcaf8babc35994cf9b177c2c0521285d01a7d8`): for uniform Cayley trees with vertices removed in a uniform order, k=N−⌊c√N⌋, jointly the decreasing mass vector (normalized by N) and finitely many tagged component masses converge in D([0,C],ℓ¹×R^b) in the J1 topology to the Brownian CRT Poisson skeleton fragmentation. The proof derives the exact binary sampled subtree shape/length law, independent edge-interior vertex-mark limits and rank-clock equivalence, then uses DKW uniform tagged approximation plus terminal-pilot coverage for the full ranked mass process. Explicit mixed moments via finite reduced CRT integrals; a direct finite-tree Markov argument identifies the classical tagged process X(c)=1/(1+S_c), with stable 1/2 subordinator S of Laplace exponent √(2u). In particular the largest-component process also converges.

[Independent exact finite checker](sims/check_critical_uncover6.py), blob `dde85950a40deb329f2376f6728fa1b4f7b3bda0`: Python stdlib PASS, 18,248 Prüfer trees, 77 reduced-length signatures, 19,545 multi-deadline cases, 18,294 deletion permutations, 1,154 conditional histories, 22,415 internal-tree cases, 48 shape normalizations and six marginal integral diagnostics. Limit proof analytic, not Lean-verified.

## Next obligations

Independent proof audit (sample path J1 topology, full ranked terminal-coverage estimate, dust-free argument, finite transition kernel). Scoped priority review against earlier and current edge deletion, node pruning and abstract measured-tree invariance principles (Aldous–Pitman 1998, Bertoin–Miermont 2013, Löhr–Voisin–Winter 2015, Berzunza Ojeda–Winter 2026), and post-2023 vertex-uncover work. The continuum model/tagged law are classical; abstract pruning continuity may already imply part of the root-only theorem. Establish whether the precise joint critical vertex-deletion theorem is genuinely new before counting. [Candidate catalog](../../results/candidate-solutions.md#entry-cayley-vertex-uncover-critical-functional).
