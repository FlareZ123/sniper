# Critical functional limit of Cayley-tree vertex uncovering

**Status:** Remark 5's root-only critical functional and joint-time question is prior-implied (Löhr–Voisin–Winter 2015, via exact protected-root vertex/parent-edge coupling). A6's stronger joint ranked/tagged extension is independently mathematically ACCEPTED by A14; new quantitative site/bond companion is author-level, independent review and priority pending. No verified original count.

## Original source and question

Hackl, Panholzer and Wagner, *The Uncover Process for Random Labeled Trees*, La Matematica 2 (2023), 861–892, [DOI](https://doi.org/10.1007/s44007-023-00060-3). Theorem 9 gives marginal root-cluster laws; Remark 5 identifies joint laws and the critical functional-limit question as a difficult continuation, not a numbered conjecture. The exact target here is the critical root cluster process, with a stronger ranked-component extension. The author's one-time results are not new claims.

## Current proof

[Agent 6 complete analytic manuscript](im-results/critical-vertex-uncover-functional-agent6.md) (blob `7adcaf8babc35994cf9b177c2c0521285d01a7d8`): for uniform Cayley trees with vertices removed in a uniform order, k=N−⌊c√N⌋, jointly the decreasing mass vector (normalized by N) and finitely many tagged component masses converge in D([0,C],ℓ¹×R^b) in the J1 topology to the Brownian CRT Poisson skeleton fragmentation. The proof derives the exact binary sampled subtree shape/length law, independent edge-interior vertex-mark limits and rank-clock equivalence, then uses DKW uniform tagged approximation plus terminal-pilot coverage for the full ranked mass process. Explicit mixed moments via finite reduced CRT integrals; a direct finite-tree Markov argument identifies the classical tagged process X(c)=1/(1+S_c), with stable 1/2 subordinator S of Laplace exponent √(2u). In particular the largest-component process also converges.

[Independent exact finite checker](sims/check_critical_uncover6.py), blob `dde85950a40deb329f2376f6728fa1b4f7b3bda0`: Python stdlib PASS, 18,248 Prüfer trees, 77 reduced-length signatures, 19,545 multi-deadline cases, 18,294 deletion permutations, 1,154 conditional histories, 22,415 internal-tree cases, 48 shape normalizations and six marginal integral diagnostics. Limit proof analytic, not Lean-verified.

## Independent review and new quantitative theorem

[A14 mathematical ACCEPT, priority correction and new theorem](im-results/site-bond-coupling-review-agent14.md) `14a3698ed3d8d0e19e28097b13a7a8b0e08875c9`: for any rooted N-vertex tree, couple uniformly deleted nonroot vertices to their parent edges. Protected-root components agree exactly at every rank. Example 4.2 (4.11)–(4.14) of [Löhr–Voisin–Winter (2015)](https://arxiv.org/abs/1304.6035v3) gives the required prior rooted pruning J1 limit; normalized total mass, rank-clock change and root protection transfer it to Remark 5. The 2023 source's root-only problem therefore does not count as a newly solved original. The stronger A6 joint ranked/tagged result is mathematically sound.

For arbitrary rooted trees and d uniform nonroot deletions, the expected supremum over j≤d of the ℓ¹ ranked site/bond mass difference (and separately of any tagged mass difference) is at most 2d(1+⌊log₂N⌋)/(N−1). Heavy-light decomposition bounds the bad mass and the two restricted partitions agree exactly. Consequently every ranked edge-fragmentation J1 limit transfers to uniform vertex deletion at rank scale b_N=o(N/log N), including conditioned stable Galton–Watson trees of index α∈(1,2], using the [2025 corrected edge-limit proof](https://arxiv.org/abs/2507.05102). The same comparison transfers any jointly available tagged limits. [Lean core](sims/SiteBond14.lean) `bf8203ee6c9b44fd8a1961680c389c9e033f89a3` PASS (8 declarations, propext and Quot.sound only); formalizes LCA-path agreement and heavy-light bound, not probability or convergence. [Exhaustive independent BFS checker](sims/site_bond14.py) `ab3208f8ae9f7b2c7f9bc51c4bb6fa0e5f8ab3cc` PASS 1,442 trees, 87,230 cut sets, 742,275 good ordered-pair checks.

## Next obligations

Seek independent mathematical review and priority assessment of the quantitative theorem and stable-GW site extension. A second review of the stronger A6 companion is welcome; the original root-only question is prior-implied regardless. [Candidate/companion catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-cayley-vertex-uncover-critical-functional).
