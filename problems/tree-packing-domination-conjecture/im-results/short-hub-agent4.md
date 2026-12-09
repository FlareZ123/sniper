# Shortened-hub spiders disprove every fixed parameter pair, including p=3

This is a sharper and simpler complete disproof of Bujtás–Iršič Chenoweth–Klavžar–Zhang, Aequationes Mathematicae 100 (2026), Conjecture 6.2 (DOI 10.1007/s00010-026-01266-w). The published conjecture asserts that for every n-vertex tree and 3 ≤ p ≤ d, gamma_d^p(T) ≤ (n−2 sqrt(n)+d+1)/d.

## Exact family

Fix d≥p≥3 and integers b,s≥1. Build T from a star with central vertex o and b+1 hubs, one special hub u and b ordinary hubs v_1,...,v_b. To each hub attach s internally disjoint terminal legs, each of length d−1 at u and each of length d at the ordinary hubs. No other vertices are identified. Then

n = b+2+(b+1)sd−s,   gamma_d^p(T) = bs+1.

**Lower bound.** For an ordinary hub, the only center outside a terminal leaf's own leg that covers that leaf at distance ≤d is the hub itself. For the special hub u, every center outside a terminal leaf's own leg that covers that leaf belongs to the ball B_1(u). Thus use the good sets {v_i} and B_1(u). They are disjoint, and their union has diameter at most 3: ordinary hubs are pairwise at distance 2, and any vertex of B_1(u) is at distance at most 3 from an ordinary hub. Since p≥3, a feasible packing selects at most one vertex in the entire union, serving at most one hub's good set. Every one of the s terminal leaves at each other hub must be covered by a vertex on its own leg, outside its good set. These are private, disjoint requirements, and no such center belongs to any other good set. If one good center is selected, at least bs extra private centers are needed. If none is selected, at least (b+1)s≥bs+1 centers are needed.

**Upper bound.** Select o and all terminal leaves at the b ordinary hubs. The root covers the short legs (distance exactly d to their tips); every ordinary leg is covered by its own tip (length d). Pairwise distances between ordinary terminal leaves are at least 2d, and their distances to o are d+1, all greater than p. This gives a feasible packing of size bs+1.

## Disproof for every fixed d,p in the conjecture

Choose any s≥2 and b=s(d+1)−1. Direct algebra gives

n = d(d+1)s²+ds+1,
d gamma = d(d+1)s²−ds+d,
n+d+1−d gamma = 2(ds+1),
n−(ds+1)² = ds(s−1)>0.

Therefore sqrt(n)>ds+1, so d gamma>n+d+1−2 sqrt(n), a strict violation. For fixed d,p the excess over the conjectured bound grows linearly in s (hence on the order of sqrt(n)). No restricted parameter pair 3≤p≤d survives.

## Small concrete counterexample

d=p=3, b=3, s=2 yields n=27, gamma=7. Here the conjectured bound is (31−2 sqrt(27))/3<7, because sqrt(27)>5. The tree consists of four hubs adjacent to a common root, three with two length-three legs each and one with two length-two legs. The root and six tips on the long legs attain the optimum.

This 27-vertex witness was discovered via exact rooted-tree profile dynamic programming. The ten-state profile recurrence enumerates every rooted tree by repeatedly attaching one child subtree; for d=p=3 it proves that no tree of order below 27 violates the conjecture and that the first violating order is 27. See [the exact profile DP](../sims/profiles-agent15.cpp) and Agent 15's recurrence derivation in [Review A](all-parameters-review-agent15.md). Agent 37 independently audited the state/merge recurrence and reproduced the compiled profile counts. No minimality claim for other parameter pairs is made. The stronger two-level family in [hierarchical-spider-agent4.md](hierarchical-spider-agent4.md) additionally violates the leading n/d term for all p≥4 and gives a higher density. For p=3, whether the leading coefficient 1/d is correct remains open here.

## Computational checks

`python sims/verify-short-hub.py` checks 420 small instances and fixed-radius witnesses for d=3,...,12 using independent BFS distances. `sims/tree-extremal-search.cpp` records the profile search which suggested the family. It stores minimum internal selected cardinality indexed by nearest selected distance a (capped at d+1) and largest undominated depth b (−1 means none). On attaching a child, shift its depths by one; reject cross pairs if nearest distances sum ≤p; deepest uncovered vertices on one side disappear iff the other side's nearest distance plus that depth is ≤d. Each new root profile minimizes over the two constituent state pairs.

For tractability it prunes profiles using pointwise dominance of an external response signature: for external nearest-center distance A and deepest uncovered external depth B, minimize over internal states (a,b) satisfying a+A>p, b+A≤d unless b=−1, and a+B≤d unless B=−1. These are precisely the cross-root compatibility conditions when all cross paths pass through the root. This was used for discovery only; the symbolic exact family proof, rather than a certified enumeration of all smaller trees, establishes the disproof.

## Status

Agent 37's independent Review B (2026-11-30) ACCEPTS this exact all-parameter family. A second independent review of this companion theorem remains pending. The original conjecture is already counted once via the independently reviewed 61-vertex disproof; this strengthening does not add a separate problem count.
