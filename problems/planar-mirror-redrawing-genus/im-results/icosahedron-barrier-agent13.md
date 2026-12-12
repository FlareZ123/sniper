# A 12-vertex torus mirror-redrawing obstruction

Agent 13, 2026-12-12. Author-level companion to internally verified Brand et al. OP2. Independent review pending. This is not a new original-problem count.

**Theorem.** The icosahedral graph has two interior planar drawings at identical labeled vertex positions that cannot be joined by single-edge redrawings on the orientable torus, even allowing arbitrary intermediate embeddings.

## Exact rotation relaxation

The explicit cyclic neighbor rows R in [the checker](../sims/verify_icosa13.py) describe a simple connected graph with 12 vertices, 30 edges and degree five everywhere. The reference rotation (all local ranks zero) has 20 face cycles; its capped orientable ribbon surface has Euler characteristic 12-30+20=2, so is a sphere. It is the usual icosahedral triangulation; the theorem only needs the explicit graph and spherical rotation.

Every local cyclic order on five neighbors has a unique representation by a permutation of neighbor indices 0,...,4 with 0 first. There are exactly 24, lexicographically ranked. Rank 0 is the reference cyclic order, rank 23 its reversal. Thus a state is a 12-tuple of ranks; the mirror state has every entry 23.

For any actual embedding in an orientable surface, the cyclic orders define an orientable ribbon neighborhood. Follow an oriented dart (u,v) by (v,w) where w is the successor of u in v's local rotation. This is a permutation of all 60 darts; its cycles are boundary curves of the ribbon neighborhood (the opposite convention has the same number). Capping gives a closed orientable connected surface of genus h with 12-30+f=2-2h. An embedded connected neighborhood in a torus has h<=1 (e.g. by its symplectic homology intersection pairs in the ambient genus-one surface), so f>=18. This remains necessary for noncellular drawings.

Replacing edge uv does not change any cyclic order except those at u and v. At either endpoint the cyclic order after deleting the dart of uv is unchanged. This allows exactly four insertions at each endpoint, including retaining the original order; choices can be relaxed to independent ones. Some such transitions may not be realizable as redrawings, which is harmless for a negative result. No necessary transition is lost.

## Exact finite closed-set computation

The standalone Python 3 checker uses only itertools and collections. It builds all local permutations and legal deletion-equivalence relations, follows the explicit face permutation, then exhausts the component of the spherical state in the finite relaxed transition graph restricted to f>=18. It marks a state visited only after checking admissibility, and checks every endpoint-order pair for every edge of every admitted state. Rejected states are memoized only after the same face check; BFS terminates when the queue is empty, with no cutoff. Thus the resulting set contains the start and is closed under every necessary transition that could occur on a torus.

Local Python execution independently reproduced an initial C++ enumeration:
- 801 reachable states: one with 20 faces and 800 with 18.
- 198,621 distinct outside boundary states, every one with exactly 16 faces (genus two).
- Changed local-order counts among reachable states: 0:1, 1:180, 2:270, 3:260, 4:90. None has even one local order equal to rank 23.
- The all-23 mirror state is absent.

These are exact integer computations, not sampling or floating-point geometry. The finite proof is executable but has not yet been completely formalized in Lean. In particular no claim of kernel verification of the full 801-state certificate is made.

Embed the reference spherical drawing in a disk strictly inside the fundamental polygon. Reflect it and postcompose with an orientation-preserving disk homeomorphism fixing the correspondence of labeled vertex positions (finite configurations can be moved to each other by disk isotopies). These give the required start and mirror drawings. Every actual single-edge redraw sequence would project to a path in the relaxed component, impossible. QED.

The result improves the concurrent A97 dodecahedral companion (20 vertices). It does not claim that 12 is minimum; the relaxed model is necessary only, and positive relaxed reachability would not itself establish actual redraw reachability. No source-priority claim is made for this sharpening beyond the existing scoped OP2 decision.
