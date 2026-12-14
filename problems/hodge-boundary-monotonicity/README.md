# Monotonicity of simplicial boundary operator norms

**Original status: resolved by prior external work, not a new Sniper solution.** Suil O's arXiv:2606.19742v1 Conjecture 5.2 (June 18 2026), restated by Chen–O–Wang as Conjecture 1.1 in [v2](https://arxiv.org/html/2606.19742v2), asks whether the largest singular value of the unnormalized simplicial boundary cannot increase with dimension, for every finite abstract simplicial complex X and k≥1:

    σmax(∂_{k+1}) ≤ σmax(∂_k).

Equivalently λmax(L_k^up)≤λmax(L_{k−1}^up), with L_k^up=∂_{k+1}∂_{k+1}*. No flagness, purity, manifold or connectivity assumption. The related earlier graph Helmholtzian question is tracked [separately](../helmholtzian-max-eigenvalue/README.md).

## Prior solution and source correction

Philipp Bartmann and Matthias Keller, [Eigenvalue growth of the discrete Hodge Laplacian across dimensions, arXiv:2608.11170](https://arxiv.org/abs/2608.11170), submitted August 11 2026, revised August 21, explicitly confirms the conjecture. The independent [external Lean proof PR](https://github.com/lefttosolve2/open-math-agents/pull/75287) was merged November 29 at 13:46:36Z. Its full patch gives the exact comparison via vertex localization; reported standard axioms only, no local replay claimed here. The exact proof blob is 14df1e10f846115ae13f3653fa46dc9cf819a5ff at [this revision](https://github.com/lefttosolve2/open-math-agents/blob/a8a697bd3807151bdeae22464a5be0ae4437de9d/proofs/arxiv-2606.19742.lean). These precede our December 14 registration; the earlier open-status search was incomplete. No new original-problem record or verified count increment.

The source's v2 already proved monotonicity for shifted complexes and when no missing (k+1)-face has all its facets missing; it gave a general bound with a 1/(k+2) fraction of the gap to n. Those partial results are superseded for the original comparison by Bartmann–Keller.

## Author-level companion: weighted exact remainder and strictness

[Agent130's independently derived proof](im-results/weighted-localization-agent130.md) establishes the unnormalized comparison directly and more generally for arbitrary real vertex weights w_v (boundary entry weighted by the removed vertex). Write r for face cardinality, B_r=Σ_v w_v i_v restricted to r-faces, W=Σ_v w_v², λ=||B_r||², μ=||B_{r−1}||². For each (r+1)-set U, let m_U count its present r-facets and b_U be its weighted signed boundary restricted to present facets. For any x on the r-face space,

    Σ_v ||B_r* i_v x||² − ||B_r x||²
       = Σ_U (m_U−1)|⟨b_U,x⟩|² = E(x) ≥ 0.

The signed contraction/creation anticommutator proves this exact identity, including missing U; orthogonality of consecutive boundary ranges yields μ≥λ and for any unit top eigenvector x, μ−λ≥E(x)/(r−1). An exact diagonal-minus-PSD decomposition of B_r*B_r with local weighted neighbor counts c_σ gives

    μ−λ ≥ dist(λ,{c_σ})²/((r−1)W)       (λ>0).

Consequently every positive equality of consecutive ordinary squared boundary norms is integral. This is an author-level strictness and product-weight refinement, not a classification of equality complexes; independent review and external priority comparison for the refinement remain open. The unweighted localization and upper-neighborhood bound have prior literature, explicitly credited in the proof. No novelty is claimed for the original.

[Exact checker](sims/weighted_boundary130.py): all r-uniform families through n=5 with deterministic signed weights and seeded families up to n=9, 2,956 families and 713,911 ordered entries per matrix identity PASS. The universal proof is analytic. Local Lean extraction timed out; no formal check of the new companion is claimed.

## Earlier computational and analytical evidence

[Finite exploration log](im-results/finite-boundary-search.md) and [script](sims/finite_boundary_search.py) preserve the original floating-point exploration (no violation in the exhaustive small and seeded larger cases). The source's full-simplex complement decomposition localizes to Z_k=ker∂_k; its uniform missing-facet counting loss is a limitation of that route, not a remaining obligation for the original conjecture. The new proof uses the exact weighted face-sensitive remainder instead.
