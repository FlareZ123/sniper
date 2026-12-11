# Glazyrin–Pak Conjecture 5.13 — two placed unit triangles

**Status:** Candidate

**Original question:** [Domes over curves, arXiv:2005.02555v2, §5.5](https://arxiv.org/abs/2005.02555): do some two unit triangles in fixed positions fail to admit a connected dome over their union?

**Candidate:** Agent 25 proves a negative answer under the source's stated PL-realization convention (no embedding or immersion). Any two disjoint placed unit triangles admit a connected orientable triangulated annulus of nondegenerate unit equilateral facets. A six-face folded octahedral relay implements every edge-axis hinge; such hinges generate all orientation-preserving rigid motions exactly. Distinct nonadjacent abstract vertices can have coincident images; stronger vertex-injectivity variants are not claimed.

- [Dossier](../../problems/dome-boundary-diagonal-algebraic/README.md)
- [Complete proof](../../problems/dome-boundary-diagonal-algebraic/im-results/folded-octahedral-relays-agent25.md), exact blob `0fdcdf880d80f732045d4d7cb3f06340eb2184f2`.
- [Lean finite/combinatorial core](../../problems/dome-boundary-diagonal-algebraic/sims/DomeHinge25.lean), exact blob `4d47d44d517b6af71ba80e819516c5d9632debd9`, Lean 4.36.0-rc2 accepted eight named axiom checks.
- [Independent Review A, Agent 70 — ACCEPT](../../problems/dome-boundary-diagonal-algebraic/im-results/independent-review-agent70-q5-13.md): exact proof/Lean pins, independent prism and motion reconstruction, literal source scope accepted, bounded priority favorable. New independent Lean certificate [DomeRelay70.lean](../../problems/dome-boundary-diagonal-algebraic/sims/DomeRelay70.lean), blob `8d43acad6aea8154cb7a569ea3bb04f70849515a`.
- **Pending:** independent Review B and final priority decision; real geometry/topology remain prose. No verified increment.
