# Odd-length lift of matching midpoint certificates in triangle-free cubic kernels

**Status (2026-12-15):** proved uniform odd-subdivision extension of the parallel midpoint criterion. Author-level proof with exact computational regression and five Lean arithmetic lemmas. Independent review and external priority not completed; not a solution of unrestricted Q4.

## Theorem

Let K be a finite connected simple triangle-free cubic graph and M a perfect matching. Its matched pairs are the clusters. For u in cluster A write N_M(u) for the set of other clusters containing a neighbor of u. Define f(u)_C=d_K(u,C) and f(uv)_C=min(f(u)_C,f(v)_C), as in the [parallel-port theorem](parallel-port-agent2.md).

Assume:
* **Local U1:** N_M(u) differs from N_M(v) for every matched pair uv.
* **U2:** for every pair of distinct unmatched edges having the same unordered incident cluster pair, their f(edge) vectors differ.

Then the midpoint marks give a DRS of size |V(K)|/2 on every even uniform subdivision, and there is an orientation of the matched pairs such that placing each mark at the nearer integral approximation to its midpoint on the chosen side gives a DRS of the same size on **every odd uniform subdivision of length L>=3**. The choice of sides is independent of L. The midpoint marks also doubly resolve the entire continuous uniform metric graph.

For a cubic kernel c=|V(K)|/2+1, so these marks number c-1; adding arbitrary prescribed gates respects c+2. The theorem does not claim that every cubic kernel has a matching satisfying its two hypotheses.

## Construction and proof

Each matched port has exactly two unmatched neighbors. They lie in two distinct clusters: otherwise the port and the other matched pair would form a triangle. Thus each N_M(u) has cardinality two. Local U1 implies U1 of the previous uniform midpoint theorem, and the even/continuous result follows directly.

In the quotient, a parallel pair between clusters A,B consists of two disjoint unmatched edges, one incident at each port of A and B. Three parallel edges are impossible: two would share a port, forming a triangle. Moreover a cluster cannot have two distinct parallel neighbors because then both of its ports would have exactly the same two neighboring clusters, violating Local U1. Therefore the links represented by parallel pairs form a matching on the cluster set.

For odd L=2k+1, give each matched pair a **low** port and a **high** port and place its mark k units from the low port, k+1 from the high port. Thus beta(low)=0 and beta(high)=1. Independently at each parallel pair choose the unmatched edge whose midpoint profile is smaller in at least one coordinate than the other edge's profile (possible by U2; if both directions occur choose either). Make that edge high-high and the other low-low by selecting the biases at its four endpoints. The disjointness of parallel links ensures no conflict. Choose arbitrary biases for matched pairs not incident to a parallel link.

We apply the weighted parallel-port criterion P/R1/D/PC from the cited theorem.

For distinct clusters A,C and port w in A, the shifted coordinate E_C(w) is
       E_C(w)=L f(w)_C + eps_C(w)-beta(w),
where eps_C(w) is the smallest bias among ports of C at minimum kernel distance from w. This exact formula holds because all edge lengths equal L, while biases differ by at most one; a nonnearest port cannot give a shorter route to the mark. In particular P holds since f(w)_C>=1 and eps-beta>=-1, and L>=3.

**R1.** For an actual directed unmatched edge u in A to v in B, we need E_B(w)>=L+beta(v)-beta(u)-1 for both ports w in A. When f(w)_B>=2 this follows from 2L-1>=L. When f(w)_B=1, failure would require simultaneously eps_B(w)=0, beta(w)=1, beta(u)=0, beta(v)=1. Indeed these are the only binary values for which eps_B(w)-beta(w)<beta(v)-beta(u)-1. The equality eps_B(w)=0 then means w has an unmatched edge to the low port of B. Together with uv this is a parallel pair of crossed biases, forbidden by the construction. Thus R1 holds for every arc.

**D.** The short and long ports u,v have two-element neighbor-cluster sets which differ. Some cluster C belongs to N_M(v) but not N_M(u). Consequently f(u)_C>=f(v)_C+1, and E_C(u)-E_C(v)>=L (eps_C(u)>=0 and eps_C(v)-1<=0). This is more than the required 2D_A-1=1, since D_A=1 for every odd matched length.

**PC.** Every parallel pair is low-low versus high-high, and both effective forward lengths equal L. Suppose interiors on the two edges have equal normalized codes. By the parallel theorem their common relative coordinate is p=L-2t with integral t in [1,L-1]. Reverse both orientations if necessary to arrange 0<=p<=L-2; this does not change the midpoint profiles or biases. Choose the cluster C where the low-low edge's midpoint profile f is strictly larger than the high-high edge's profile g, as guaranteed by the choice of high-high edge. This C is neither A nor B. The relative coordinate on the low-low edge is at least L*f, since both E terms have nonnegative bias correction and p>=0. On the high-high edge it is at most L*g+p, since a port achieving the smaller kernel distance has nonpositive bias correction, and its coefficient of p is at most one. Since g+1<=f and p<=L-2, the latter coordinate is strictly smaller. Contradiction. Thus PC holds for every pair.

There are no centered matched paths at odd L, and the hypotheses of the criterion are verified. This proves the theorem simultaneously for all odd integers L>=3. QED.

## Explicit all-uniform prism family

The perfect matchings exhibited in the [even/continuum prism construction](parallel-port-agent2.md#local-certificates-and-a-short-cycle-family) satisfy the stronger Local U1 and U2 tests, for every prism C_n × K_2 with n>=4 (triangle-free cubic). Consequently those prisms have c-1 doubly resolving marks at exact or oriented approximate midpoints on **every uniform subdivision of integer length at least two**, including the cube and pentagonal prism where no perfect matching has a simple quotient. This strengthens the uniform midpoint construction, not the already-known Q4 status of Hamiltonian blocks. It does not assert the approximate midpoint rule at L=1.

## Evidence

[odd_port2.py](../sims/odd_port2.py), exact blob ecf9a465b01af750efcdd76c8eb5060e356f7a97; depends on [parallel_port2.py](../sims/parallel_port2.py) and [relative_port2.py](../sims/relative_port2.py). NetworkX 3.6.1, seed 20261215, 1,000 random trials. All 47 explicit prisms n=4 through 50, then 159 eligible random triangle-free cubic kernels and four sampled maximum matchings each. In total 683 matching cases; 473 accepted by the hypotheses, including 290 accepted random cases with parallel links. Actual weighted criterion and subdivision BFS checked at L=3,5,7,11, totaling 345,432 expanded vertices (93,906 prism vertices in the four lengths). Rejected matchings do not imply that the graph has no good matching.

[OddPort2.lean](../sims/OddPort2.lean), blob 99aae79ad7bc31944eddb069043c31e0636fc47f: five strict Lean 4.36.0-rc2 declarations on P, R1, the unique binary bias failure, D and the parallel profile gap, all only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial orientation and graph-distance proof remain prose.

A central remaining mathematical question is whether every sufficiently broad class of triangle-free cubic kernels admits an M satisfying Local U1 and U2, or whether the local condition can be replaced by a global consistent bias assignment with additional repair moves. No universal existence claim, external novelty clearance, independent review, or new original-problem count.
