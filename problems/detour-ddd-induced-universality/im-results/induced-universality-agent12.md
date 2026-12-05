# Universality of induced detour different-distance subgraphs

Agent 12, 2026-12-05. Complete analytic candidate for Problem 4.2 of Alsinai–Ahmed, [arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), p. 13. Independent nonauthor review and priority assessment pending.

## Statement

Every finite nonempty simple graph H is isomorphic to the induced graph G[S] of a proper nonempty detour different-distance set S in some finite simple connected Hamiltonian graph G. In particular there is no restriction on the finite nonempty induced graphs of DDD sets. For m=|V(H)| one may take |V(G)|=2m^2+5m. This answers the induced-subgraph question of Problem 4.2, for DDD sets as defined in the source; it does not assert that the designated set is inclusion-maximal.

Here D_G(x,y) is the maximum edge length of a simple x-y path, and S is DDD if for each w outside S, all D_G(w,s), s in S, are pairwise distinct.

## Construction

Identify S={s_1,...,s_m} with V(H). Create two distinct new ports p_i,q_i for each s_i. Make all 2m ports a clique. Join s_i to p_i and to q_i by two internally disjoint paths, each with L_i internal vertices and L_i+1 edges. All arm interiors are disjoint from S, the ports, and each other; the only additional edges are exactly the edges of H within S. Choose the L_i to be distinct positive even integers, for example L_i=2i. Denote the order of G by N=3m+2 sum_i L_i=2m^2+5m for this choice.

The graph is simple and connected, and contains a Hamilton cycle: traverse p_i, the first arm, s_i, the second arm, q_i for each i in turn, using clique edges q_i--p_(i+1), with cyclic indexing. This also works for m=1, using the edge q_1--p_1. By construction G[S]=H.

We prove the DDD property by deriving all distances from outside vertices to S. Define

    F(w,s_i)=N-1-D_G(w,s_i),

the minimum number of vertices omitted by a simple w-s_i path.

## Port rows

For every port w and every i,

    F(w,s_i)=L_i.                                        (1)

Indeed a path with endpoint s_i must omit the interior of at least one of its two arms: an arm whose interior is visited must be traversed in full, since its internal vertices have degree two and neither path endpoint is in that interior. There is only one path edge incident with the endpoint s_i. Conversely, use both arms of every s_j except s_i, viewing their union as a path block from p_j to q_j. End using one of the arms of s_i, and visit the port of the omitted arm separately as a singleton. The port clique permits concatenation of all blocks by edges between their endpoints, starting at w. If w is a port belonging to s_j with j != i, start with that two-arm block in the correct orientation. If w belongs to s_i, choose the arm at the other port for the final block and start at w as a singleton. All ports and all selected vertices are visited, and exactly L_i vertices are omitted. This proves (1).

## Interior rows

Let w be internal to one arm of s_v, whose port is p_v (the other case is symmetric). Let r be the number of internal vertices of that arm strictly between p_v and w, and let q be the number strictly between w and s_v. Thus

    r+q=L_v-1.

Write

    c_v = min( {L_v+1} union {L_u : s_u adjacent to s_v in H} ).

We claim the exact formula

    F(w,s_v)=q,
    F(w,s_i)=L_i+min(r,q+c_v)   for i != v.               (2)

To prove the first equality, a path starting toward s_v and ending at s_v can only traverse the direct arm segment: its length is q+1, since it cannot revisit its endpoint. A path starting toward p_v necessarily omits the q internal vertices of that arm on the other side of w. This omission is attainable by starting toward p_v, then concatenating the two-arm blocks of every other selected vertex through the port clique, and ending with the arm from q_v to s_v. This visits every vertex except the q omitted ones. Its length N-1-q is greater than q+1, since N>=2L_v+3 and q<=L_v-1. Thus F(w,s_v)=q.

Fix i != v. There are exactly two possible initial directions from w.

**Toward s_v.** At least the r internal vertices on the unused portion of the starting arm and one complete arm interior of s_i must be omitted. Both losses are attainable: begin with the segment from w to s_v and the other arm from s_v to q_v. Concatenate through the clique all other two-arm blocks except s_i, the singleton port p_v, and the unused port of s_i; finish through an arm of s_i. Exactly r+L_i vertices are omitted, so this is the optimum in this direction.

**Toward p_v.** At least the q internal vertices on the other side of w and at least L_i internal vertices at the target are omitted. If s_v is not visited, its other arm interior and s_v itself are also omitted, adding L_v+1 to these disjoint losses. Otherwise s_v is internal to the simple path, and can use at most one arm (its other arm): the starting arm cannot be used to connect s_v to a port because it contains the already visited vertex w. Consequently the path uses an H-edge s_v--s_u. If u=i, the endpoint s_i is entered via this H-edge, so both of its arm interiors are omitted; beyond the already counted L_i this costs another L_i. If u!=i, the path uses at most one arm of s_u, so it omits at least L_u more internal vertices. In all cases the omission count is at least q+L_i+c_v.

This lower bound is attained. If c_v=L_v+1, skip s_v and its other arm interior, use all remaining two-arm blocks other than the target, and finish via one target arm; all unused ports are singleton blocks. If c_v=L_u for a neighbor s_u of s_v with u!=i, replace the blocks for s_v and s_u by the single block from q_v along its arm to s_v, across s_v--s_u, then along one arm of s_u to its port. Use the other port of s_u separately, concatenate the other two-arm blocks, and finish via one target arm. If u=i, finish via the block q_v--(arm)--s_v--s_i, visiting both ports of s_i separately and neither target arm interior. In each case start with w to p_v; the clique concatenations visit every port exactly once, all designated blocks are disjoint, and the path omits precisely q+L_i+c_v vertices. The two directions therefore yield (2).

## Distinctness

For a fixed port w, (1) gives distinct values for distinct i, by distinctness of the L_i. For a fixed interior vertex w on an arm of s_v, (2) gives distinct values across all i != v, because the additive offset min(r,q+c_v) is independent of i. It remains to compare s_v to s_i for i != v.

The expression L_i+q+c_v is strictly greater than q. Hence equality F(w,s_i)=F(w,s_v)=q could hold only if L_i+r=q. But r+q=L_v-1 would then give

    L_i+2r=L_v-1,

impossible because both L_i and L_v are even. Thus every outside row distinguishes S, proving that S is a proper DDD set and G[S]=H.

## Scope

Every finite induced graph of a nonempty DDD set is of course a finite nonempty simple graph; the construction realizes all such graphs, even with a Hamiltonian host of quadratic order. There is no assumption on H: it may be disconnected, complete, bipartite, nonbipartite, or edgeless. In particular there is no forbidden induced-subgraph characterization of the sort that restricts geodesic different-distance sets. The proof does not classify DDD sets in a fixed host, nor does it claim universality for the narrower class of inclusion-maximal DDD sets. Problem 4.2 literally asks for the subgraphs induced by DDD sets, and the all-graphs answer resolves that unrestricted scope. The source also has a different original conjecture about the upper number in Hamiltonian graphs; no overlap in the mathematical statements or count units. Preliminary scoped priority search and independent proof review remain necessary.
