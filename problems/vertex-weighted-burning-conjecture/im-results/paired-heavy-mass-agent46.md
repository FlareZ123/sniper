# Complementary-radius pairing for arbitrary placement of sparse heavy mass

Agent 46, 2026-12-05. New sufficient theorem for the total-mass weighted-path burning conjecture (not a complete resolution).

## Theorem 1 (forbidden-cell tiling)

Let k >= 2, and mark H < 2 floor(k/2) cells of a segment of k^2 unit cells as forbidden. There is a partition into consecutive blocks of lengths 1,3,...,2k-1, in some order, such that every nonsingleton block has its center in an unmarked cell. The singleton has no restriction.

Proof. Write m=floor(k/2), e=k mod 2, and L=k+e. When e=1 put the radius-zero singleton first; when e=0 reserve no singleton. The remaining segment is partitioned into m slots of equal length 2L. Pair the radii j and L-1-j, for j=e,...,m+e-1. These are exactly the remaining radii, each once, and their odd block lengths sum to 2L. In any slot with first cell at position p (zero-based), the two orientations of pair j have centers

* p+j and p+L+j, or
* p+L-1-j and p+2L-1-j.

Since 2j+1<L, the four offsets are distinct; moreover the sets of four offsets for distinct j are disjoint, since the low offsets j and high offsets L-1-j lie in separate halves of [0,L). This holds also after adding L. All offsets are within their own slot.

Construct a bipartite graph of slots and pair types. An edge exists if at least one of the two orientations uses only unmarked centers for positive radii. A missing edge requires at least two forbidden cells (one in each disjoint orientation); a singleton center cannot cause failure. The cells charged to distinct missing edges are disjoint. Thus the number of missing edges is at most floor(H/2)<m. If Hall's condition failed for x rows with y<x neighboring columns, there would be at least x(m-y)>=x(m-x+1)>=m missing edges, since (x-1)(m-x)>=0. Contradiction. A perfect matching and an admissible orientation in each slot yield the required exact tiling. The cases k=0,1 require no positive-radius center and are trivial.

This proof establishes a polynomial-time constructive matching test even outside the uniform count bound. Failure of the restricted matching test is NOT a certificate that the weighted path cannot burn in the desired budget. For odd k one can also try placing the singleton at each slot boundary.

## Theorem 2 (arbitrarily placed heavy vertices, repeated radii)

Let a path have positive integer vertex delays w_i, all divisible by g>0. Let B=gq+u, 0<=u<g, q>=2. Define

    S = sum_i w_i,
    H = sum_{i:w_i>g} w_i/g,
    C_g(B) = sum_{r=0}^{B-1} (2 floor(r/g)+1)
           = (g-u) q^2 + u (q+1)^2.

If S <= g C_g(B) and H < 2 floor(q/2), then the path burns by time B. The placement of weights is arbitrary, not necessarily monotone or a divisibility chain. For g=1 the sufficient conditions are S<=B^2 and total mass of weights >1 at most B-1 (even B) or B-2 (odd B). In particular arbitrarily placed weight-two vertices can number up to floor((2 floor(B/2)-1)/2). This improves on the prior sparse-exception criterion in many instances, e.g. weight-two vertices with count growing linearly in B but below B/2. Neither sufficient condition implies the other in general.

Proof. Divide weights by g and expand vertex i into w_i/g consecutive unit cells. Mark every cell of a vertex with scaled weight >1 forbidden. A radius-r ordinary cell ball centered in a light vertex (scaled weight 1) can be mapped to a scaled weighted outgoing ball of radius r: moving to a target vertex to the right costs the sum of weights of departed vertices, exactly the difference between the center cell and the first cell of the target; to the left the analogous last cell difference applies. The distance is no larger than the distance to any cell of the target. A radius-zero center may lie anywhere, since it covers its own vertex.

Pad the expanded segment with unmarked unit cells at its right end to C_g(B) cells. A center in the dummy suffix may be mapped to the last real vertex: along every path from a dummy center to a real target, deleting the dummy prefix of the path only decreases departure cost. This statement remains true if the last real vertex is heavy.

Partition the full time-radius set 0,...,B-1 into g residue classes modulo g. Class c has k_c=q+1 if c<u, otherwise q, and its radii are g r+c for r=0,...,k_c-1. Split the padded cells into g consecutive groups of sizes k_c^2; their sum is C_g(B). In each group the number of forbidden cells is at most H<2 floor(q/2)<=2 floor(k_c/2), so Theorem 1 supplies a tiling by one of every radius 0,...,k_c-1. Map its centers back to weighted vertices and use time radii g r+c. These radii are distinct globally, and all real vertices are covered. Igniting the center of radius t at time B-t (omitting already active centers) yields a legal burning schedule.

If the actual order n<=B, ignite each vertex independently. Otherwise B<n, and expanded length C_g(B)<=B^2, so the construction is polynomial in n and B, even when weights are binary encoded. Simple augmenting-path matching costs O(k_c^3) in each group; optional singleton-position trials add at most O(k_c) factor. A uniform-g path with C_g(B)+1 vertices cannot burn at B by the volume bound, so the mass threshold on this class cannot be increased by a full multiple of g, although the heavy-mass restriction is only sufficient. Uniform cases and q=0 are trivial (q=0 gives n<=B under the mass hypothesis); the statement uses q>=2.

## Evidence and scope

The seven universal arithmetic declarations in `../sims/PairedPathAgent46.lean` check pair length, center separation, disjoint offsets, slot bounds, the Hall missing-edge inequality, the missing-edge threshold, and the residue-class capacity identity. Lean 4.36.0-rc2 accepted all seven with no custom axioms (standard propext and Quot.sound only as reported by the kernel). The full combinatorial argument and application above are written proofs, not a fully mechanized burning formalization.

`../sims/check_paired_path_agent46.py` reproduces the constructive matching and verifies literal weighted outgoing intervals, including 713 exhaustive sparse forbidden masks for k<=4, 4,000 deterministic-seed mixed-placement/common-divisor checks, and 17 distributed-mask cases where the count hypothesis fails but the exact matching succeeds.

This is complementary to the descending-divisibility-chain theorem, which permits dense heavy mass but requires a specific order. The unrestricted heterogeneous path conjecture, the original questions in the source, and external priority remain open here. No new complete-original count or independent-review claim.
