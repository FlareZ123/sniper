# Monotonicity of simplicial boundary operator norms

**Status: candidate solution (awaiting independent verification).** This is the higher-dimensional conjecture from §5 of Suil O's 2026 preprint. The graph Helmholtzian problem is a related specialization, tracked separately in `helmholtzian-max-eigenvalue`.

## Exact statement

Let (X) be any finite abstract simplicial complex and let
[
partial_j:C_j(X;mathbb R)longrightarrow C_{j-1}(X;mathbb R)
]
be its (unnormalized) simplicial boundary maps, with the standard orthonormal face bases. For every integer (kgeq1), the conjecture is
[
oxed{ sigma_{max}(partial_{k+1})leq
                 sigma_{max}(partial_k) }.
]
Equivalently, writing (L_j^{m up}=partial_{j+1}partial_{j+1}^{mathsf T}),
[
lambda_{max}(L_k^{m up}(X))
leq lambda_{max}(L_{k-1}^{m up}(X)).
]
The quantifiers are over every finite simplicial complex and every (kgeq1); no purity, flagness, connectedness, or manifold hypothesis is imposed.

## Source and open-status evidence

- **Original explicit source:** Suil O, *An upper bound on the largest eigenvalue of the Helmholtzian of a graph*, arXiv:2606.19742 (2026-06-18), §5, Conjecture 5.2. The paper says the conjecture is open and that closing the gap in any one dimension is the central remaining issue. [arXiv source](https://arxiv.org/abs/2606.19742).
- The same paper proves the weaker dimension-(k) estimate
  [
  lambda_{max}(L_k^{m up}(X))
  leq lambda_{max}(L_{k-1}^{m up}(X))
       +rac{1}{k+2}igl(n-lambda_{max}(L_{k-1}^{m up}(X))igr),
  ]
  in its notation via codimension-one complement connectivity. The factor (1/(k+2)) is the remaining loss.
- **Dated status check:** 2026-12-14. Targeted repository search found no existing dossier for this conjecture; targeted literature search found no later resolution than the cited preprint. This is a documented discovery lead, not a claim of exhaustive literature coverage.

## Established reductions and obstruction

The paper works inside the full simplex on ([n]), where the full-simplex up Laplacian restricts to (nI) on the cycle space (Z_k=kerpartial_k). For a complex (X), let (ar L_k(X)) be the up-Laplacian sum over missing ((k+1))-faces. Then on (Z_k),
[
L_k^{m up}(X)+ar L_k(X)=nI.
]
The paper's signed contraction maps a divergence-free (k)-chain to lower-dimensional cycles and yields a sharp auxiliary estimate. The loss occurs when a missing ((k+1))-face is counted uniformly by its number of missing facets, at most (k+2). The paper shows that the resulting auxiliary estimate is sharp already in dimension one, so merely strengthening that same global connectivity estimate cannot close the conjecture.

## Reproducible finite exploration

`sims/finite_boundary_search.py` constructs boundary matrices over (mathbb Z), computes their largest singular values numerically, and tests families of top-dimensional faces together with their downward closure. It exhausts the small cases indicated in its output and samples larger cases with a fixed seed. On 2026-12-14 it found no violation for:
- (k=1,n=4) (15 nonempty triangle families) and (k=1,n=5) (1023 families);
- (k=2,n=5) (31 families) and (k=3,n=6) (63 families);
- 5000 seeded random families each for ((k,n)=(1,6),(2,6),(2,7),(3,7),(3,8));
- 1500 seeded random graph clique complexes each for (n=7,8,9).

In every sampled case the largest observed difference (lambda_{max}(partial_{k+1}^{mathsf T}partial_{k+1})-lambda_{max}(partial_k^{mathsf T}partial_k)) was at numerical roundoff scale (at most (1.6cdot10^{-14})). This is finite floating-point evidence only: it is neither an exhaustive search over all complexes at the sampled sizes nor a proof. The script prints the exact case counts, fixed seed, and numerical maxima.

## Next mathematical actions

1. Seek a face-type-sensitive decomposition of the missing-face operator, rather than a uniform count by missing facets.
2. Identify equality structures for the lower-dimensional connectivity estimate in every dimension and determine which ones can coexist with the upper-dimensional maximizing cycle.
3. Separate the arbitrary-complex conjecture from its graph/clique-complex specialization. A proof for flag complexes or for (k=1) alone would not settle the stated all-complex, all-dimension conjecture.
4. For any proposed counterexample, emit exact integer boundary matrices and a certified algebraic comparison of their largest eigenvalues. The present floating-point experiment is only a filter.

## Verification status

No proof, disproof, or new theorem is claimed. The result is a newly registered, source-pinned open target with an exact statement, known reduction, known obstruction, and reproducible finite exploration.


## Candidate resolution
A self-contained proof of the full conjecture is recorded in [candidate-proof-agent140.md](im-results/candidate-proof-agent140.md). The key step retains the (nS(x)) surplus in the source's contraction estimate and bounds the fully missing-face operator by the full-simplex up-Laplacian. Independent review is pending; this is not yet internally verified.
