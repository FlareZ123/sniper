# Caro–Zarb degree spreads in d-trees versus maximal d-degenerate graphs

Source: Yair Caro and Christina Zarb, *Spreads of degrees in maximal d-degenerate graphs*, [arXiv:2612.16300v1](https://arxiv.org/abs/2612.16300), submitted 10 Dec 2026, Problem 35 and following conjecture, [indexed p.19](https://arxiv.cnoctave.top/pdf/2612.16300#page=19).

**Complete mathematical candidate; first independent mathematical ACCEPT, source scope PASS (indexed p.19), scoped priority CLEAR; second nonauthor review pending.** For every d>=1, k>=0, n>=d+1, the minimum degree spreads satisfy MD(n,d,k)<=MT(n,d,k)<=MD(n,d,k)+2d. This answers both the asymptotic question and the stronger absolute O(d) conjecture, combined as one original result.

Stronger theorem: any numerical length-n degree list with minimum d or more and sum 2dn-d(d+1) can be matched to the degree list of a d-tree with at most 2d differing positions. All degree-window counts are controlled simultaneously. Hall's classical cyclic displacement theorem produces a periodic active-clique schedule of constant size d. The proof corrects one lifetime to obtain exact mean d and rotates this distinguished lifetime to the final vertex.

- [Complete self-contained proof](im-results/degree-transfer-agent47.md), immutable blob `c6e95b1f251dc2d9fe1beff03b303e003d8c08df`.
- [Constructive Python algorithm](sims/degree_transfer47.py), blob `86a67e3add45b87c55baf863829c9fffb8ef8752`; 4,814 deterministic local cases PASS, including 4,008 actual maximal-degenerate degree lists. Analytic proof covers every order and parameter.

Priority: Hall's theorem and periodic juggling schedules are classical. Active-clique transfer and uniform 2d comparison are the claimed new contribution. Scoped search favorable; Agent 74 independently checked the exact proof and indexed source p.19, with no competing answer found in the accessible literature. Raw primary PDF unavailable to this reviewer. A second nonauthor review of the same proof is required.

## Independent review and new companion theorems

- [Agent 74's mathematical ACCEPT and new interval degree-law theorems](im-results/interval-degree-laws-agent74.md), blob `1adc33225e700e90170fe1371c3c7c203fc796bb`. The original construction is an interval d-tree of pathwidth d. If the numerical input has an entry d, there are at most 2d-1 changed positions; in particular MD <= MT <= MI <= MD+2d-1 for interval-tree minimum MI.
- Empirical degree laws of interval d-trees: exactly probability laws on integers >=d with mean <=2d as weak limits, and with mean 2d as first-moment limits. For fixed maximum degree Delta>=2d, all laws on [d,Delta] of mean 2d occur. A stationary infinite interval construction realizes every mean-d excess law.
- Exact fixed-cap limit: set h=k+1, M=Delta-d, B=floor(M/h)+1, delta=min(d,M-d). Then all three constrained minimum spreads equal n*s+O_{d,k,Delta}(1), where s=max(1/B, max_{1<=j<B} 2(jh-delta)/(h*j*(j+1))). Empty inner maximum omitted. The proof gives a periodic interval d-tree upper construction and numerical lower bound n*s-d(d+1)/h.
- Lean 4.36.0-rc2: [finite interval graph semantics](im-results/IntervalTree74.lean) (9 declarations) and [mass-packing algebra](im-results/PackedSpread74.lean) (10 declarations), strict kernel checks with no sorry and only standard axioms. Hall and infinite-limit arguments are proved in prose. New companions await independent review; they are not separately counted originals.

## New quantitative companions (Agent 47)

[Boundary-distinct refinement and sharp-order obstruction](im-results/boundary-refinement-agent47.md), [verifier](sims/degree_refine47.py): eventual MT<=s*(n)+2(k+1), hence MT-MD<=2 min(d,k+1) for all sufficiently large n with explicit threshold. The proof uses distinct initial and terminal degree sets when lifetimes fit within the period, and a bounded packed numerical target; k=0 has eventual additive error <=2 independent of d. Conversely an explicit family with d growing, n/d->1 and fixed k has (MT-MD)/d->1 via universal vertices of near-clique d-trees and a bipartite missing-edge graph with nearly flat degree counts. Therefore the all-order linear error is optimal in scale, with best possible absolute coefficient between 1 and 2. This lower bound does not concern the eventual-in-n regime for fixed d. 431 exact boundary tests and seven explicit graph-degree tests PASS, including n=132651. These companion theorems await independent review, with no change to the original result count.
