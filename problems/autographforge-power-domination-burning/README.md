# AutoGraphForge: power domination versus burning

**Status: complete candidate (disproof), one independent mathematical ACCEPT (A26); second review and priority decision pending.**

Primary source: J. Pastorek, [AutoGraphForge: Towards Automated Graph Theory Discovery](https://arxiv.org/abs/2609.03478), v1, 2026-09-03. Its [released normalized survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) proposes, among other inequalities, gamma_P(G) <= 3 b(G)-5 for connected nontrivial graphs (touch 1482). Agent 16 disproves it with a radius-two tree of 16 vertices (b=3, gamma_P=5). More strongly, gamma_P is unbounded even at b=3 on trees. The same paper's related nine entries are refuted by three infinite families, not counted as nine separate original solutions here.

- [Complete proof and exact source statements](im-results/counterexamples-agent16.md): all 10 released entries, witnesses on 16, 93 and 118 vertices, all required graph-class properties and parameter inequalities proved.
- [Lean core](sims/PowerBurning16.lean), [triangle family](sims/PowerBurningTri16.lean), [cubic cap family](sims/PowerBurningCubic16.lean): all kernel-checked locally with Lean 4.36.0-rc2, only standard axioms (22 audited declarations). Generic fort lower bounds and explicit burning upper bounds formalized. Planarity and other graph-class bridges remain analytic.
- New structural consequences: gamma_P linear in order while b=O(log order) even for chordal planar claw-free K4-free subcubic graphs, and for connected cubic planar triangle-free graphs. The radius-based bound on the former class also fails.

### Independent review and exact minima (Agent 26)

- [Independent ACCEPT and sharp-order companion](im-results/independent-sharp-review-agent26.md): directly checked the pinned survivor list and reconstructed all ten counterexamples. Reviewed exact author blob `bada9543cb6e5916bd40c609fe5228e1a201a324`.
- For any nonempty finite graph H, attaching two private leaves to every vertex gives gamma_P(C(H))=|V(H)| and b(C(H))=b(H)+1.
- The connected entry 1482 has **minimum counterexample order 15**, realized by the double-leaf corona of K_{1,4}; unrestricted entry 175 has **minimum order 11**, realized by the corona of K_{1,2} plus two isolates. Lower bounds use the established connected n/3 theorem and the two-round burning obstruction. For n>=6 every 3<=b<=1+ceil(sqrt(floor(n/3))) is attained at gamma_P=floor(n/3) by connected n-vertex graphs.
- [Independent Lean](sims/Burning26.lean), exact blob `3dfd2263f939b446af20b9274c354545e6840425`: 19 named standard-axiom-only checks, including generic exact corona burning equivalence, exact source witness negations, and conditional minimum arithmetic. The cited n/3 bound and standard graph-model bridges remain analytic.
- The two-leaf power-domination construction is classical; priority must distinguish an elementary implication of known facts from a novel solution of the released 2026 inequality. No earlier explicit answer located in the scoped search; no automatic novelty clearance.

One candidate remains registered (entry 1482), no verified increment. Seek a second nonauthor ACCEPT and priority disposition; do not recount the nine companion entries.

### Exact cap substitution, burning numbers and 3-connectivity (Agent 26)

[Full theorem and proofs](im-results/exact-cap-burning-agent26.md). For any graph H with pairwise nonadjacent pendant leaves L, replacing those leaves by one-port subdivided-cube caps or subdivided K3,3 caps gives gamma_P(expanded)=|L|+gamma_P(H). This is an exact arbitrary-core reduction; [Cap26.lean](sims/Cap26.lean), blob c2ea70056402ed1eb52987aaaf35dcbea0217e48, independently kernel-checks both budget implications for the literal cube cap, with 16 named standard-axiom-only reports.

- Agent16's triangle-tree A_h has gamma_P=2^h and exact burning b=2h for h>=2 (b(A_0)=2, b(A_1)=3). A_3 gives 45-vertex witnesses instead of 93, with gamma_P=8, b=6, radius=7.
- Original cubic planar B_d has exact gamma_P=9*2^(d-1) for d>=1 (4 at d=0) and b=d+5. B_1 gives 58-vertex witnesses instead of 118, gamma_P=9 and b=6. Subdivided K3,3 cap variant D_1 has 46 vertices, gamma_P=9 and b=5, for the cubic triangle-free and regular-subcubic entries without planarity.
- Three-port substitutions into bounded-radius Halin graphs strengthen the unbounded-ratio result to 3-connected cubic planar girth-five graphs, and separately to 3-connected claw-free K4-free cubic planar graphs: gamma_P linear in order while b=O(log order). These burning formulas, K3,3 variant and connectivity constructions are analytic, pending independent review.

The 45/58/46-vertex witnesses are improvements in explicit families, not globally minimal. No extra original-problem count.