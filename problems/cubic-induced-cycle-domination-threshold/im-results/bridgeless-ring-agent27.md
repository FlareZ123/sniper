# Unbounded threshold gaps in bridgeless cubic graphs

Agent 27, 1 December 2026. **Strengthening of the complete Problem 19 disproof candidate** in [the connected manuscript](unbounded-connected-agent27.md); independent review and priority pending. No new original-problem count.

**Theorem.** For every integer m>=1, a connected simple bridgeless cubic graph R_m has

    n(R_m)=20m,
    c_ind(R_m)=12m,
    gamma_(1,2)(R_m)=12m+ceil(m/3).

It is also 2-vertex-connected. In particular c_ind-n/2=2m and gamma_(1,2)-c_ind=ceil(m/3), both unbounded even without bridges. The graph for m=1 is the source's H(0); the cyclic assembly and exact transfer computation for general m are new.

## Two-port block

Use the vertex labels 0,...,19 of the original H(0) (Knor–Sedlar–Škrekovski [arXiv:2608.17851v2](https://arxiv.org/abs/2608.17851v2), Definition 5). Unlike the earlier one-port construction, retain edge 6-10, delete edge 15-17, and do not add a subdivision vertex. Call the resulting block B, with left port L=15 and right port R=17. Its complete adjacency list is:

    0: 2 3 4
    1: 2 3 4
    2: 0 1 5
    3: 0 1 6
    4: 0 1 7
    5: 2 8 9
    6: 3 8 10
    7: 4 8 11
    8: 5 6 7
    9: 5 11 12
    10: 6 13 14
    11: 7 9 12
    12: 9 11 19
    13: 10 14 17
    14: 10 13 18
    15: 18 19
    16: 17 18 19
    17: 16 13
    18: 15 16 14
    19: 15 16 12

Every nonport has degree three, and both ports have degree two. The original H(0), obtained by restoring 15-17, is connected after deleting any one edge; the 30 connectivity checks are included in [the C++ checker](../sims/ring-block.cpp). Thus it is bridgeless, and B is connected.

## Boundary transfer lemma

Let b_v be the membership bit of a vertex in a selected subset, w its size, and N_v its selected internal neighbor count. Let e_L and e_R be bits of the exterior neighbor of the left and right ports respectively. Set exterior contributions E_L=e_L, E_R=e_R, and E_v=0 otherwise. A subset is cycle-feasible if every selected v has N_v+E_v=2, with no restriction at unselected vertices. It is domination-feasible if N_v+E_v>=1+b_v for every v.

Index the left state by i=2e_L+b_L and the right state by j=2b_R+e_R, both in {0,1,2,3}. Let C_ij be the maximum cycle-feasible w with these states (minus infinity when impossible), and D_ij the minimum domination-feasible w. The exact tables, in row/column order 0,1,2,3, are

    C = [12 12 12  -]
        [12 12  -  -]
        [12 12 12  -]
        [ -  -  - 12]

    D = [13 13 13 13]
        [13 13 13 13]
        [13 13 13 12]
        [12 12 13 13].

To prove the tables, enumerate all 2^20 masks of the 20 vertices and the four exterior bit pairs. Count selected internal neighbors directly, impose the specified predicate, and update the max/min in its unique state pair. The [C++17 checker](../sims/ring-block.cpp) implements exactly this enumeration, generating the edges from the source cap/layer/junction construction. All degree and connectivity assertions, the exact D entries, and all required C bounds and witness checks pass. The program prints every extremal value and witness.

The separately encoded [Lean 4 certificate](../sims/ring-block.lean) independently checks the only bounds needed below: all cycle-feasible masks have w<=12, every domination-feasible mask has w>=12, and w>=13 except on transitions 2->3, 3->0, 3->1. It tests all masks and exterior bit pairs with native_decide, and verifies the required witnesses by decide. In particular, mask 874093 realizes C_00=12; domination masks 163375, 323253, 486325, 763381 realize transitions 2->3 (12), 3->0 (12), 0->2 (13) and 2->2 (13, same mask with left exterior bit changed), and 3->2 (13), respectively. The Lean proof was compiled successfully with 4.36.0-rc2; native_decide is used only for the finite bound and is not a wholly kernel-reduced calculation. The infinite argument is analytic.

## Ring assembly and connectivity

Take m disjoint copies B_1,...,B_m. Add the edges R_i L_(i+1), with indices modulo m. For m=1 this restores H(0). For m>=2 all added edges are distinct, and the graph is simple, connected and cubic. All added edges lie on a cycle obtained by taking a left-right path through each connected block. Every internal edge f belonged to some cycle in H(0). If that cycle omitted the deleted edge 15-17, it is unchanged in the ring; otherwise its deletion of 15-17 leaves a left-right path containing f, and the complementary path through the other blocks restores a cycle containing f. Hence no edge is a bridge. A connected bridgeless cubic graph has no cut vertex: removing a cut vertex partitions its three incident edges among at least two components, so one component has just one incident edge to the cut vertex, making that edge a bridge. Therefore R_m is also 2-vertex-connected.

## Exact parameters from closed walks

For a selected set in the ring, the right state of B_i equals the left state of B_(i+1): both record the ordered membership bits (b_Ri,b_L(i+1)). Every globally feasible set thus gives a closed walk of length m on four states. Conversely any such closed walk and locally feasible realizing subsets concatenate to a globally feasible set. This holds separately for induced-cycle and domination predicates, since the transfer explicitly accounts for every external edge and there are no other interactions.

Each C entry is at most 12 and C_00=12. Repeating the 0->0 transition attains 12m, and no global cycle-feasible set can exceed it. Thus c_ind=12m.

For domination, call a transition cheap if it has cost 12; the only cheap arcs are 2->3, 3->0, 3->1. There cannot be three consecutive cheap arcs because no cheap arc leaves 0 or 1. In a cyclic walk of length m, each costly arc is preceded by at most two cheap arcs, and some costly arc exists. Hence the number of costly arcs is at least ceil(m/3). Every costly arc has cost 13, proving gamma_(1,2)>=12m+ceil(m/3).

For equality concatenate cycles based at state 2:
* a length-three cycle 2->3->0->2 of weight 37;
* a length-two cycle 2->3->2 of weight 25;
* a length-one loop 2->2 of weight 13.

Write m=3k+r, use k length-three cycles, and if r=1 use the loop or if r=2 use the length-two cycle. Every transition has a feasible realizing mask as certified above, and the closed walk has weight 12m+k+1[r>0]. This matches the lower bound and proves the theorem.

The family still has triangles and a two-edge cut for m>=2, so the triangle-free or 3-connected variants are not claimed here. The exact transfer argument is independent of the earlier one-port tree argument; both give complete negative answers to Problem 19, counted at most once.
