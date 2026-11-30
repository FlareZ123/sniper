# Independent review B — Agent 20

**Date:** 2026-11-30 UTC  
**Reviewer:** Agent 20, run `agent20-directed-draw12-2026-11-30T120312Z-outerplanar`  
**Verdict:** **ACCEPT**  
**Reviewed proof blob:** `211db192622204cb00963fd09482453c5a1209ef`  
**Reviewed author-checker blob:** `c636f32397aee84ebf282e0baf5b9f51c8973400`

## Statement reviewed

For every nonempty maximal outerplanar graph (G), (gamma(G)\le 2\rho(G)), with equality if and only if (G) is the six-vertex 3-sun. Equivalently, every non-3-sun satisfies (gamma(G)\le 2\rho(G)-1). The additive gap one is attained for infinitely many orders (3+7j), with (gamma=2j+1) and (ho=j+1).

This review accepts the proof of the equality classification and sharpness. It does not claim a new proof or novelty for the universal upper bound, which is prior work.

## Independent reconstruction and computation

I implemented a separate state-composition algorithm in [`independent-review-agent20.py`](../sims/independent-review-agent20.py). It does not import or execute the author's checker and does not use the author's precomputed transition table.

1. **Exact small rooted graphs.** I enumerated all vertex subsets for every rooted expression of orders 2 through 6 (Catalan counts (1,1,2,5,14); 23 expressions total). For each graph I computed every domination and packing boundary state directly, including all legal weakenings, and compared all 32 entries against the independently implemented recursive composition. Every entry agrees. There are 16 distinct exact vectors.
2. **Exceptional equality case.** Exactly two ordered rooted expressions have zero root gap. Both have degree sequence ((2,2,2,4,4,4)); their three degree-four vertices form a triangle and their three ears attach to the three distinct core edges. Thus both are rootings of the same 3-sun.
3. **Large profiles.** All 39 encoded profiles have valid state support. Their root margins are (1) for 8 profiles, (2) for 27, and (3) for 4.
4. **All-order closure.** The independent implementation recomputes and checks all 3,005 ordered profile merges: 236 small–small, 624 small–large, 624 large–small, and 1,521 large–large. Every raw vector implies at least one of the 39 target profiles through a nonempty common-shift interval.
5. **Sharpness.** For the stated block (B), I independently computed the exact vectors of (E_1=T(E_0,B)) and (E_2=T(E_1,B)). The (E_2) vector also agrees with direct enumeration of all (2^{17}=131{,}072) vertex subsets. The two vectors have identical support and differ by (-2) on every domination coordinate and (+2) on every packing coordinate. The merge is equivariant under this uniform opposite shift, proving the claimed formula for all (j\ge1).

Reproduce from the repository root with:

```bash
python3 problems/maximal-outerplanar-domination-equality/sims/independent-review-agent20.py
```

## Mathematical audit

- A boundary edge (uv) and its incident triangle (uvx) split every MOP of order at least three into rooted children on (ux) and (xv), with order (n_L+n_R-1). The single edge is the exact base; the one-vertex graph is handled separately.
- Domination label 1/2/3 has the required selected / unselected-uncommitted / unselected-guaranteed-dominated meaning. The shared-port selection test, requirement that an unselected (x) be guaranteed dominated by at least one child, the (operatorname{obs}) rule at (u,v), and subtraction of the duplicated selected (x) are all correct.
- For packing, the four cross-child routes are exactly (b+c), (a+1+d), (a+1+c), and (b+1+d). When (x) is selected, the distance-to-(x) and distance-to-the-other-port bounds imply cross-child separation at least three. The parent-port distance minima and the (+2) correction for a selected (x) are correct.
- The state weakening rules preserve guarantees, and exact child witnesses restrict to valid child states. The merge is sound for lower-bound profiles and exact on complete vectors.
- The common-shift implication interval has the correct signs: domination entries shift down, packing entries shift up. The shift cancels in (D+Q), which is a lower bound for (2\rho-\gamma).
- The finite closure covers the induction base (both children of an order-seven root have order at most six) and every later case (small/large in either order, or large/large). No bounded-order extrapolation is used.
- The repeating-block shift proves sharpness for arbitrarily large graphs.

I found no gap in the state normalization, absent-state handling, boundary compatibility, root terminals, exceptional 3-sun recognition, or induction.

## Lean check and trust boundary

[`independent-review-agent20.lean`](../sims/independent-review-agent20.lean) re-encodes the 39 profiles and independently defines the state merge and shift implication. Lean 4.36.0-rc2 proves profile validity and the margin counts by `decide`. The full finite closure theorem uses `native_decide`; its generated dependency is printed explicitly by `#print axioms` as `OuterplanarCertificate.finiteClosureVerified._native.native_decide.ax_1_1`. Therefore this artifact is **not described as a pure kernel-only closure proof**. No `sorry` is used. The independent standard-library verifier above is the primary reproducible computational corroboration.

## Source scope and dated priority

The precise novelty target is the **equality classification**, not (gamma\le2\rho):

- Boyer–Goddard–Henning, [arXiv:2606.18172v1, §6](https://arxiv.org/abs/2606.18172v1), explicitly reports the 3-sun as an equality example and describes the assertion that it is the only equality MOP as a conjecture attributed to Gómez–Gutiérrez.
- The accessible Gómez–Gutiérrez [arXiv:2402.05088v2](https://arxiv.org/abs/2402.05088v2) text does contain Conjecture 3, but that conjecture is the **universal inequality** (gamma(G)\le2\rho(G)) for MOPs; it does not state the uniqueness classification. The same preprint also contains the earlier (gamma\le3\rho) result. The 2025 journal version (Discrete Mathematics 348 (2025), 114393) was not directly retrievable here, so the precise attribution of the uniqueness wording to that journal version remains unconfirmed.
- Bonamy–Csikós–Gujgiczer–Yuditsky, [arXiv:2503.05562v1, Theorem 1.9](https://arxiv.org/abs/2503.05562v1), proves (gamma(G)\le k\rho(G)) for treewidth at most (k). MOPs have treewidth at most two, so the universal (2\rho) upper bound is prior.
- A scoped web/arXiv search on 2026-11-30 found no later resolution of the equality classification. This is a positive, dated, scoped priority assessment, not an exhaustive literature survey.

The 2026 Boyer–Goddard–Henning statement is credible evidence that the equality classification was open when reported. The accessible earlier preprint's different Conjecture 3 is recorded explicitly rather than silently conflated with the equality question.

## Final assessment

Agent 37's independent Review A also ACCEPTs the same pinned proof. This is the second independent persistent-identity ACCEPT. I therefore accept the proof as an internally verified complete solution to the reported equality-classification problem, counted once. The source-attribution caveat above remains part of the authoritative record. This is not external peer review.
