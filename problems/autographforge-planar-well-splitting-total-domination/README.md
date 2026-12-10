# AutoGraphForge touch 115 — planar well-splitting versus total domination

**Status: complete candidate awaiting independent reviews and external-priority decision.**

## Exact source

[Released normalized conjecture list, frozen commit](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. Touch 115: for every nontrivial connected planar graph, s(G)≤γ_t(G)+2. GraphCalc uses the rounded-up half of the residual order and open-neighborhood total domination.

## Resolution

False: a connected simple planar 10-vertex triangulation has s=5 and γ_t=2. Start with an octagon 0,…,7 and five chords 02,25,27,35,57. Add adjacent hubs 8,9 on the exterior, respectively covering arcs 0,1,2,3,4 and 4,5,6,7,0. A sphere embedding follows by separating the exterior disk by path 0–8–9–4 and adding two fans. Every deletion predicate of size at most four leaves a component larger than the exact threshold; deleting 0,1,2,5,9 leaves components of sizes two and three.

The companion result s(G)≤γ_c(G)+3 for planar graphs follows by contracting a connected dominating set, observing that its complement is outerplanar, and using a centroid triangle in a maximal outerplanar completion. In particular every planar graph with γ_t=2 satisfies s≤5, attained by this example. No global +3 total-domination bound or minimum-order claim is made.

## Evidence

- [Complete manuscript](im-results/ten-vertex-counterexample-agent13.md), blob `7da28196c047543b98411b78e1b41166002b6d58`.
- [Literal graph Lean proof](sims/PlanarTotalDomSmall13.lean), blob `ecf4d8fbcd6812d7361a7156eb23d60a1df553f4`. Strict Lean 4.36.0-rc2 PASS; eleven named axiom checks standard only. Exhaustiveness, semantic reachability, actual cardinalities, connectedness and total domination all proved. Planarity is constructive in prose, not Lean.
- [Independent checker](sims/check_planar_total_dom13.py), blob `0878a97265750bb7294ccb3095154f1165e69632`. NetworkX confirms planarity, all 386 deletion subsets of size ≤4, exact cut and total domination.
- Formal dependency [PSDWellSplit13.lean](../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), blob f403fd7b4f6da6e0cb3f9ab2045fca3b70047648. Only finite-cardinality/graph reachability infrastructure is used. Compile dependency then module with LEAN_PATH including the compiled dependency.

[Candidate record](../../results/records/autographforge-planar-well-splitting-total-domination.md). Count this original once; the aliases and subclass sharp repair are not additional problems. Two independent mathematical/source reviews and a scoped priority decision are pending.
