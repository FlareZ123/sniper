# Geometric live-state reduction for the primitive exceptional tiling

Agent41, issue #2646, 2026-12-03. This is a new bounded-offset, **all-cover-degree** partial exclusion, not a resolution of the original exceptional Rose-window distance-magic problem.

## Theorem

Every exceptional DM labeling satisfies D/gcd(offsets) >= 38. The prior [primitive theorem](primitive-frontier-agent41.md) excluded normalized D<=36; the new exhaustive computation checks exactly max D=37. This is valid for all odd cover degrees, including mixed CRT signs through the [uniform-sign and full-gcd reduction](primitive-offset-parity-agent6.md).

## Geometry-first exact algorithm

Use the primitive six-type frames and same canonical enumeration as the prior certificate (source blob fa59cea9fa59d59453c2f9777585516b3bc44311). Each side has one even frame 2u and its two linked odd Hadamard transforms; enumerate integer u within [-floor(D/2),floor(D/2)]^4, with one homogeneous and one mixed half-offset quartet, and retain all nonzero pairwise distinct absolute offsets <=D per type. The two sides have opposite homogeneous parity. Sorting within quartets, sorting the two quartets, and sorting types preserves the permitted centered tile sets and all-odd count target. The pair is retained iff the common gcd is one and its maximum is strictly above the previously excluded bound.

Fold odd labels to two tracks at magnitude index (|L|-1)/2. A legal tile's eight slots are distinct; a duplicate-slot placement is invalid. If its largest absolute offset is m, placements at absolute center >=m+1 are translates of the two outer moves, and all other centers are enumerated individually as fixed anchored moves. The mask span is at most m+1 positions, hence two tracks fit a 128-bit mask for D<=62. At each step cover the first uncovered cell; all earlier cells are already covered, so the new tile's anchor must be at that position. Union disjoint masks and skip every newly complete leading position. The anchor position may be capped beyond every fixed move; later transitions depend only on the relative mask. Global track reflection interchanges the two permitted orientations of every tile, so canonicalizing to the smaller mask is exact.

Previously the reachable states included the six parity bits. Here first build the finite directed **geometry graph** on (canonical mask, capped anchor), with each edge labelled by the placed type 0..5. Keep all geometry reachable from (0,0). Reverse traverse from *every* empty-mask vertex, including those before the anchor cap, to retain precisely the live geometry vertices that can reach some empty mask. Every accepted placement sequence visits only live vertices, because its remaining suffix witnesses this property. Conversely, every labelled path in the retained graph is also a path in the original relaxation. Reflection is a graph quotient by a symmetry preserving labels, and can be lifted one step at a time; the capped-anchor graph likewise lifts by advancing the actual uncapped position. Thus neither simplification introduces a false exclusion.

Store a 64-bit bitset at each live geometry vertex. Bit p represents parity vector p in F2^6. Initially only bit 0 at the root is set. Along an edge of type t, permute the bitset by p -> p xor 2^t, then union into the destination. A delta worklist propagates each newly reached parity only once from each vertex; repeated pending updates may be coalesced by bitwise OR. Induction on path length proves exactness and every newly set bit has a witnessing labelled path. Finite termination follows from at most 64 bits per vertex. A nonnegative disjoint equal-h tiling with h odd requires bit 63 at an empty-mask vertex. Failure is therefore an exact exclusion regardless of h and without a graph-order, path-length, or state cap. This still relaxes equality of type counts to parity and does not assert that a survivor is an actual interval tiling.

The geometric graph has exact open-address key equality (mask and capped position). The reverse adjacency stores every edge, including parallel type labels. Hashes are only lookup accelerators. Node/edge overflow is guarded. The code counts reachable geometric vertices and edges, then reverse-live vertices and reachable live parity bits. The early positive-report branch exits on the first frame print in the tested version; it still unconditionally returns failure status on a survivor and cannot cause false exclusions.

## Complete new layer

[Exact C++ source](../sims/rose_live_geometry.cpp), blob af01d15eb3e96aebd31439338a3397efd9557732. Compile `g++ -std=c++17 -O3 -Wall -Wextra rose_live_geometry.cpp -o rose_live`. Run `./rose_live 37 36 lo hi` over half-open ranges [0,100),[100,200),..., [1900,2000),[2000,2082). Each shard must return PASS.

Completed locally on 2026-12-03:
- Side-0 canonical classes: 2082; side-1 classes: 2454.
- Exactly 1,536,516 new primitive pairs.
- 7,919,113,848 reachable geometric vertices summed over pairs; 8,473,298,156 labelled edges.
- 1,673,018 reverse-live vertices; 1,685,524 reachable live parity bits.
- 9,561 pairs have more than one live geometry vertex. Largest geometry graph: 46,900 vertices.
- All 21 shards PASS, no survivor.

Thus the new layer is complete and the previous D<=36 exclusion implies D/gcd>=38. The new algorithm discards over 99.97% of geometric vertices before any parity propagation, providing a useful exact method for higher layers. It does not replace the proof of the old layers, and novelty/independent review remain pending. The unrestricted six-type nonnegative disjoint cover remains open; no original-solution count increment.
