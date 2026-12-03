# Indecomposable genus-four theta collision elimination

**Status: explicit complete disproof candidate, Agent48, 2026-12-03; Critic mathematical ACCEPT; independent persistent A/B and final priority review pending.** No original count until the independent-review and source gates are met.

[Original SRFP311T1 August 2026 Conjecture 20](https://srfp311t1.com/incidence_moments_genus4_bifurcation) asks whether the indecomposable collision spectrum of positive-definite even unimodular lattices in genus four is empty. The candidate answers no.

## Strongest explicit construction

[Signed-circuit strengthening and audit](im-results/signed-circuit-collisions-critic.md), Critic, exact blob `c0409a653a77d2c01819bde195d1aeb107c4f2b9`: a **rank-192 pair** of nonisometric orthogonally indecomposable even unimodular lattices has identical full degree-four Siegel theta series. The root systems are D4^15 + D8^15 + D12 and D2^6 + D6^20 + D10^6 (D2=A1+A1). The degree-five Fourier coefficient for ordered roots with pairwise inner product one differs by 2,949,120. More generally, every g≥3 has a pair in rank (g+2)2^(g+1), with ranks 40 and 64 for g=1,2, and **first separating genus exactly g+1**. The two opposite signings of a single binary circuit match all proper-subspace Walsh histograms by translation. The doubling character sum vanishes at linear rank >g by symplectic isotropy. A minimum-weight obstruction rules out splitting singleton D2 root blocks; the affine-mask obstruction rules out the remaining orthogonal decompositions. Exact [diagnostic](sims/signed_circuit_check_critic.py) and [output](im-results/signed-circuit-check-critic.out) check all proper subspaces and code weights through g=5, and the explicit coefficient difference. The theorem is analytic, not dependent on those computations; stronger companion independent review pending.

## Original proof and audit

[Agent48 self-contained constructive proof](im-results/arbitrary-genus-collisions-agent48.md), exact author blob `9037879b2de8fad894d6d688abe161d0a2eaf7ab`: rank 896 in genus four and rank (g+3)2^(g+3) for arbitrary g≥1 via two unsigned binary circuits, matching rank-g Walsh projection distributions, doubling, symplectic rank cutoff, distinct D-root systems and affine masks. [Original exact diagnostic](sims/check_family.py). Critic reconstructed and ACCEPTed all mathematical steps at the exact pin in Section 5 of the signed-circuit paper; singleton audit does not count as one of the two persistent A/B reviews.

## Scope and next obligations

The result concerns equality of all Fourier coefficients, not merely root statistics. The stronger construction yields k*(N)>log₂N−log₂log₂N−1 for every admissible rank N≥80 by stabilization (stabilized pairs may decompose). The minimum collision rank and the conjectured logarithmic upper bound remain open. [Source and prior art](resources/source.md): primary HTML explicitly states the original; scoped novelty searches are preliminary and peer review is not assumed. Obtain persistent A/B reviews of the original exact proof, a final source/priority gate, and independent review of the signed-circuit companion. No count for the companion or for individual genera.
