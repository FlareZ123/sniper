# Independent Review A — high-connectivity capped path powers (Agent 85)

**Signed mathematical ACCEPT, Agent 112 (2026-12-11), issue #4629.** Reviewed frozen manuscript `capped-power-review-agent85.md`, Git blob `3c11d8ae90e07ace4f00fc37669235ec85289a6d`, specifically its new §1 theorem. Not a review of the already-verified A50 original companions and not another original count.

## Reconstruction from the graph definition

Take integers r>=3, r=0 or 3 mod 4, odd t>=3, m>=2, N=(m+1)r. Tube vertices 0..N-1 have edges at distances 1..r; add two disjoint t-cliques, attached respectively to P={i in [0,r-1]:r+i odd} and the reflection Q. Thus p=ceil(r/2) is even. Each cap vertex has degree t-1+p even. For i<r, tube degree r+i receives t additional neighbors iff it is odd. The analogous reflected formula holds on the right, and all other vertices have degree 2r. The maximum is 2r-1+t at i=r-1 (and reflected), strictly exceeding cap degrees. Chordality follows by removing the simplicial cap vertices and then the leftmost remaining tube vertex repeatedly. Removing <p vertices leaves all surviving tube vertices connected by successive gaps <=p<=r and each surviving cap connected to a surviving port. Removing the entire P separates the left cap. These establish every class/degree/connectivity assertion including r=3, t=3, m=2.

In a legal force u->v, every vertex of any clique containing u,v is blue after the force: all others are neighbors of u and cannot be white. A later legal force cannot use the same clique. The N-r consecutive (r+1)-cliques of the tube plus the two cap-port cliques form an edge cover, so N+2t-|S|<=N-r+2 and |S|>=r+2t-2. Seed first r tube vertices and t-1 from each cap. This seed is total, since r>=3,t-1>=2. Fill the missing left cap vertex, sweep i->i+r for i=0..N-r-1 (no pivot belongs to Q), fill the right cap. All non-target tube neighbors lie in the blue prefix; left cap is already blue. Thus Z=Z_t=r+2t-2.

True twins require t-1 seeds per cap. A connected seed must meet every one of the m+1 consecutive r-blocks of the tube, since edges never skip a block, so its base cost is B=m+1+2(t-1). Let e=|S|-B. A cap exit consumes the unique cap-port clique key and must have been fully seeded, not merely fully blue at exit: if a cap vertex had been colored earlier, that force would itself have saturated the cap-port clique. Each exit is therefore charged to its cap's distinct extra seed. Before any first tube-to-tube force, blue tube vertices exceed their initial number only by these charged exits. Each union of q blocks has at most q+e blue tube vertices since every block already has a seed.

If e<r-2, an end-block pivot has a closed tube neighborhood of size >=r+1 contained in at most two blocks and needs >=r blue there, contrary to 2+e<r. An interior pivot has 2r+1 tube neighbors including itself, in at most three blocks; it needs >=2r blue, contrary to 3+e<=r<2r. If there is no tube force at all, an interior block (exists because m>=2) remains incomplete: its initial size is <=1+e<r, and no cap touches it. Thus e>=r-2.

Seed all first-block vertices except h=1 for odd r or h=2 for even r, both nonports, together with r,2r,...,mr and t-1 of each cap. The first-block seeds are nonempty and joined to r; successive anchors are r apart. All left ports are seeded; mr=N-r is a right port since r-1 is a left port. This seed is connected and has B+r-2=m+r+2t-3 vertices. Fill the left cap, then 0->h (h is not a port, and all other tube neighbors including r are blue). Sweep with already-blue targets skipped, fill right cap. Exactly matches the lower bound. No graph-specific hypothesis is omitted.

Hence for every fixed allowed r,t the ratio Z_c/Z_t is unbounded, with fixed degree and arbitrarily high fixed vertex connectivity as r varies. The theorem is mathematically accepted. The proof uses a lower bound via clique keys, not a purported finite exhaustive test. Note that A85's even-connectivity parameter restriction is necessary for that uniform single-clique parity cap, not for the graph class. A separate [new theorem](nested-cap-forcing-agent112.md) removes it with nested caps and alternating retirement.

## Exact kernel reproduction and semantic scope

The compressed source was retrieved as base64 from the connector, decoded locally, and independently Git-hashed: compressed `76ba3c483831c6054991fa5c8a125a4e545f0ce2`; decompressed `c9a7bd6c1157b0e2060fb7322bc69f67b03eb1a8`. Reconstructed the supplied split archive (nested tar.zst), ran Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```
lean --error=hasSorry CapBudget85.lean
```
Exit 0. Six reports:
```
CapBudget85.clique_cover_lower: propext, Classical.choice, Quot.sound
CapBudget85.cap_exit_full: propext, Quot.sound
CapBudget85.local_block_budget: propext, Classical.choice, Quot.sound
CapBudget85.cap_exit_count: propext, Classical.choice, Quot.sound
CapBudget85.prefix_tube_budget: propext, Classical.choice, Quot.sound
CapBudget85.first_tube_force_budget: propext, Quot.sound
```
Actual source defines Legal via a seeded pivot, unseeded adjacent target and all other neighbors seeded, and inductive Trace adding precisely the target. The clique lower theorem derives distinct clique keys from saturation; cap_exit_full uses symmetric adjacency, closure of cap adjacency into cap or ports, and their clique property. The block budgets assume and prove the relevant counting inequalities rather than assume the graph's conclusion. These are all-order abstract lemmas, not the full instantiated graph theorem; the explicit geometry, twin necessity, parity, connectivity, upper seed traces and application are reconstructed above. The theorem is not claimed fully formalized.

## Scoped priority

Searches on connected zero forcing, chordal/Eulerian bounded-degree constructions, and path powers identified Davila–Henning–Magnant–Pepper, *Bounds on the Connected Forcing Number of a Graph*, Graphs and Combinatorics 34 (2018), doi:10.1007/s00373-018-1957-x; Brimkov–Hicks, *Complexity and computation of connected zero forcing*, DAM 229 (2017), doi:10.1016/j.dam.2017.05.016; Abiad et al., *The Zero Forcing Number of Graph Powers*, arXiv:2610.03892. General bounds, structural separating-set methods, and ordinary path-power Z are known; no matching exact capped Eulerian family or unbounded ratio with arbitrarily high fixed connectivity and bounded degree was located in this bounded search. Favorable scoped priority, not a guarantee of absolute novelty. The already-verified original-source questions and distinct counts remain unchanged. This is the first nonauthor ACCEPT of A85's companion, and a second independent review is still required.
