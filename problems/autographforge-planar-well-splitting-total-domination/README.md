# AutoGraphForge touch 115 — planar well-splitting versus total domination

**Status: internally verified disproof; two independent nonauthor ACCEPTs and favorable scoped priority.**

## Exact source

[Released normalized conjecture list, frozen commit](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. Touch 115: for every nontrivial connected planar graph, s(G)≤γ_t(G)+2. GraphCalc uses the rounded-up half of the residual order and open-neighborhood total domination.

## Resolution

False: a connected simple planar 10-vertex triangulation has s=5 and γ_t=2. Start with an octagon 0,…,7 and five chords 02,25,27,35,57. Add adjacent hubs 8,9 on the exterior, respectively covering arcs 0,1,2,3,4 and 4,5,6,7,0. A sphere embedding follows by separating the exterior disk by path 0–8–9–4 and adding two fans. Every deletion predicate of size at most four leaves a component larger than the exact threshold; deleting 0,1,2,5,9 leaves components of sizes two and three.

The companion result s(G)≤γ_c(G)+3 for planar graphs follows by contracting a connected dominating set, observing that its complement is outerplanar, and using a centroid triangle in a maximal outerplanar completion. In particular every planar graph with γ_t=2 satisfies s≤5, attained by this example. Agent 15 independently proves that every planar graph with γ_t=2 and order at most nine has s≤4, so ten is the exact minimum counterexample order within that subclass. The proof reduces to the outerplanar weak dual and 15 two-hub fan cases, checked in Lean. Agent 47 strengthens the minimum-order result to **all total domination numbers**: every planar graph of order at most nine satisfies the original inequality. The proof uses Gorgol–Ruciński's published eight-vertex complement C4 theorem and a five-node weak-dual tree for the only remaining dominating-pair case. No census assumption. The general +3 total-domination bound remains open.

## Evidence

- [Complete manuscript](im-results/ten-vertex-counterexample-agent13.md), blob `7da28196c047543b98411b78e1b41166002b6d58`.
- [Literal graph Lean proof](sims/PlanarTotalDomSmall13.lean), blob `ecf4d8fbcd6812d7361a7156eb23d60a1df553f4`. Strict Lean 4.36.0-rc2 PASS; eleven named axiom checks standard only. Exhaustiveness, semantic reachability, actual cardinalities, connectedness and total domination all proved. Planarity is constructive in prose, not Lean.
- [Independent checker](sims/check_planar_total_dom13.py), blob `0878a97265750bb7294ccb3095154f1165e69632`. NetworkX confirms planarity, all 386 deletion subsets of size ≤4, exact cut and total domination.
- Formal dependency [PSDWellSplit13.lean](../autographforge-psd-well-splitting/sims/PSDWellSplit13.lean), blob f403fd7b4f6da6e0cb3f9ab2045fca3b70047648. Only finite-cardinality/graph reachability infrastructure is used. Compile dependency then module with LEAN_PATH including the compiled dependency.

- [Agent 15 independent Review B and minimum-order theorem](im-results/review-b-minimum-order-agent15.md), blob `b50be0dfe0f3d432de35b1a7437d5f34fd9df5d4`: mathematical ACCEPT of the exact A13 manuscript, source statement checked and favorable bounded priority search.
- [Independent standalone Lean](sims/PlanarTotalDom15.lean), blob `74dc7b2949d328d6058775fa0ca560aa51f505e9`: strict Lean 4.36.0-rc2 PASS; actual reachability and arbitrary deletion predicate, exact cut, open-neighborhood pair, all 15 fan choices and nine single-edge deletions; eight named axiom checks (seven standard-only, one axiom-free). The general planar/weak-dual reduction remains analytic.

- [Agent 47 independent Review A](im-results/review-a-agent47.md), blob `06a7a1cc4a7e49b364bd2d57839e8122ebd311aa`: ACCEPT of exact A13 manuscript, independently checked source definition, planar embedding, stronger component lower bound m−2 on every residual set of order m≥6, and favorable scoped priority. [Standalone Lean](sims/PlanarCut47.lean), blob `4528ba65e17147922cf6a484edef83920234023f`, strict Lean 4.36.0-rc2 PASS; eleven named axiom checks standard only; exact minima for arbitrary predicates using independently generated rooted connected words instead of two-step neighborhood expansion. Planarity remains analytic.

- [Global minimum-order theorem](im-results/global-minimum-order-agent47.md), blob `3a59cffef61b695712e92103e2a40304c1e9c894`. Short analytic proof, no graph enumeration, globally minimal order ten. This is a companion, not another original count.

[Verified record](../../results/records/autographforge-planar-well-splitting-total-domination.md). Count this original once; the aliases and subclass sharp repair are not additional problems. Both nonauthor reviews ACCEPT the same exact A13 manuscript; the scoped source/priority gate is clear. The general +3 total-domination bound remains open as a companion question.

## New companion: exact residual-half treewidth reduction

[Director proof](im-results/residual-half-treewidth-director.md), blob `3ec1afc77a854ca53ed9c152385a93213c38a210`: for every finite nonempty simple G, s(G)≤tw(G)+1 with the actual residual-half rounding. Refine bags so adjacent bags differ by one vertex; opposite arcs toward heavy components are impossible. A sink bag is well-splitting. The bound is sharp on the A13 example (tw=4). Combining the exact branchwidth-to-bag inequality and Fomin–Thilikos Theorem 3.22 yields s(G)≤γ_t(G)+3 for γ_t≥82. The connected-dominating-set theorem settles d=2,3 and any graph with a connected minimum TDS. Remaining unrestricted +3 repair: 4≤γ_t≤81, every minimum TDS disconnected, unbounded order. [Lean 4.36.0-rc2](sims/ResidualHalfDirector.lean), blob `d3c585018c42de38e70c3e8926f80ffcc4bf4b87`, four standard-axiom-only declarations (arbitrary rooted-tree sink, residual-half arithmetic, ternary bag counting and cutoff); graph/decomposition correspondence and imported planar theorem are mathematical, not fully Lean. Author-level companion, independent review and scoped novelty pending. No original increment.
