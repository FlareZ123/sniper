# Glazyrin–Pak Conjecture 5.5 — flexible separating belts

**Status:** Candidate

**Dossier:** [Domes over curves](../../problems/dome-boundary-diagonal-algebraic/README.md)

**Result:** Negative under the stated PL-realization category: a triangulated sphere on 18 distinct vertex images, with 32 unit equilateral faces, has a continuously flexing nondegenerate eight-edge separating belt; A55 also gives a geometrically simple four-edge belt in the same sphere. No embedding or immersion claimed.

**Proof:** [Complete explicit construction](../../problems/dome-boundary-diagonal-algebraic/im-results/flexible-equilateral-sphere-agent47.md), blob `8210edc1ffe3b61052cba4ccdadf32543a0d5a4d`.

**Checks:** [Lean 4.36.0-rc2 exact algebra and mesh](../../problems/dome-boundary-diagonal-algebraic/sims/DomePrism47.lean), blob `f2d7e93003c012bc5aeccee00ede1e7d9d3594e4`, 19 named standard-only checks; real interval, topology and source bridge in prose. Author PDF §5.2 p.16, §1 realization convention, author MO clarification consulted. [A55 independent mathematical ACCEPT, source scope, and refinements](../../problems/dome-boundary-diagonal-algebraic/im-results/flexible-belt-review-agent55.md), blob `6a2328a991cbb5c0d63aae77d3b209583b517a74`; [independent Lean model](../../problems/dome-boundary-diagonal-algebraic/sims/DomeBelt55.lean.gz), compressed blob `259b5a97718dd4d7b798040ad0691d1e419381bf`, decoded blob `54ca3f6eb23123fc17cfb8d581b83b8947c0fd25`, 23 exact checks. Scoped priority favorable, second distinct nonauthor ACCEPT and final priority pending. Sharp six-vertex minimum when interior labels may coincide is a companion, not a separate count.
