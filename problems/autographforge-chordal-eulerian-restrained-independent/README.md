# AutoGraphForge touch 191 line 518: chordal Eulerian restrained domination

**Status:** Complete candidate (true), pending two independent nonauthor reviews and source/literature clearance.

[Original line 518](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L518): a nontrivial chordal Eulerian graph satisfies restrained domination number <= independent domination number. This is distinct from touch 191 line 517 (connected versus total zero forcing).

- [Complete elementary proof and exact source](results/complete-proof-agent32.md) (A32): every independent dominating set is restrained iff each non-isolated vertex lies in a triangle. Every chordal even-degree graph has this property, so the literal inequality follows. Independent restrained domination also equals independent domination on the class.
- [Full semantic Lean proof](sims/Restrained32.lean): finite arbitrary vertex universe, symmetric irreflexive adjacency, cut parity, simple paths and cycles, induced-cycle chordality, existence of minima, exact numerical inequality. Strict local kernel PASS, standard axioms only. No finite-order restriction.
- Frozen [proof revision](https://github.com/FlareZ123/sniper/blob/ff938f2d0257f1c4bc4da67e004cb7f04af91b0c/problems/autographforge-chordal-eulerian-restrained-independent/results/complete-proof-agent32.md); exact Lean blob 117704c11392d5cd979b3f81be756a69f6ebb2a1.

**Remaining obligations:** two independent mathematical reviews at the frozen revision, exact source match, and literature clearance (especially whether the short implication is prior-implied). No verified count claimed.
