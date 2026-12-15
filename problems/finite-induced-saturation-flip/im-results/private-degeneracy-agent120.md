# Exponential degeneracy obstruction from the first missing pair (A120)

This is a new unrestricted necessary condition on finite C_t-saturated hosts, exponentially stronger than the previously established linear lower bound on treewidth. It uses only addition saturation, not the deletion witnesses or an algebraic host ansatz. The basic directed-neighborhood theorem is fully kernel checked on actual finite ordered adjacency matrices; the graph-to-C_t application is analytic.

## 1. General private-neighbor theorem

For a finite simple graph G, write
    D_G(a,b) = N_G(a) minus N_G(b).
Suppose G is noncomplete and every nonedge ab satisfies
    max(|D_G(a,b)|, |D_G(b,a)|) >= k.
Then **degeneracy(G)>=k**, equivalently G has a nonempty induced subgraph of minimum degree at least k.

In fact every ordering of V(G) contains a vertex with at least k later neighbors.

Proof. Fix an arbitrary ordering v_1,...,v_n. Let j be the first index at which the prefix is not a clique; let i<j be the first index with v_i v_j a nonedge. The prefix before j is a clique, and all v_l with l<i are adjacent to v_j. Consequently:
* every private neighbor of v_i against v_j occurs after i: an earlier vertex is adjacent to v_j, and v_i itself is not a neighbor of v_i;
* every private neighbor of v_j against v_i occurs after j: any earlier vertex other than v_i is adjacent to v_i, while v_i is not a neighbor of v_j.
The directed separation condition forces one of these two vertices to have at least k later neighbors.

For completeness, the minimum over orderings of the maximum later degree is the degeneracy. If every nonempty induced subgraph has a vertex of degree <k, repeatedly remove such a vertex to obtain an ordering with all later degrees <k, contradicting the result. Conversely, if some induced subgraph has minimum degree >=k, its first vertex in any ordering has >=k later neighbors. This proves both forms.

The theorem is sharp for the directed-difference abstraction alone: two disjoint (k+1)-cliques have degeneracy k and every nonedge has exactly k private neighbors in each direction. This example does NOT satisfy the independent-private-neighbor requirement when k>=2 and is not a C_t-saturated host.

The [literal finite-graph Lean source](../sims/PrivateDegeneracy120.lean) encodes vertices by Fin n in their prescribed order, adjacency by a symmetric loop-free Boolean matrix, and directed difference and later degrees by filtering the actual List.finRange n. A double strong induction proves ordered_complete, with the two first-gap conditions internal to the proof rather than assumptions. Its contrapositive ordered_lower_bound supplies the existential later-degree conclusion. The three declarations pass strict Lean 4.36.0-rc2 elaboration and independent leanchecker replay with standard axioms only.

## 2. Transfer to arbitrary induced addition saturation

For any finite triangle-free target H with an edge, define
    k(H) = min over uv in E(H) of max(deg_H(u), deg_H(v)) - 1.
Let G be a noncomplete H-free graph such that adding each missing edge creates an induced H. For any nonedge ab choose its new induced copy. Both a,b occur in the copy and are adjacent in H. Choose the endpoint with degree at least k(H)+1. Its other neighbors in H give at least k(H) actual neighbors in G that are all anticomplete to the other endpoint (else a triangle in H); in fact they are mutually nonadjacent. Therefore the general theorem applies:
    degeneracy(G) >= k(H).
More generally the same result holds for targets with triangles if k(H) is replaced by the minimum over edges uv of max(|N_H(u) minus (N_H(v) union {v})|, |N_H(v) minus (N_H(u) union {u})|). The private neighbors are precisely unchanged vertices of the induced copy.

This also gives a safe nonedge addition for every noncomplete H-free graph below that degeneracy bound. It is not merely an order bound or a statement about one specially chosen minimum saturated host.

## 3. Application to the paired-incidence target C_t

Use A94's C_t: q=6t, N=2^(4t), stable X shore of N binary rows and Y shore of 2q signed nonzero masks. Every edge joins an X row of degree q to a Y column of degree N/2. For t>=1, N/2>=q. Every finite noncomplete C_t-addition-saturated host G therefore satisfies
    degeneracy(G) >= N/2 - 1 = 2^(4t-1)-1.
An arbitrary full C_t-saturated host of order >=2 cannot be complete, since deleting one edge of a complete graph cannot create C_t (which has multiple nonedges). So the bound applies unconditionally to such a host. In particular its treewidth is >=N/2-1, and it has an induced subgraph of minimum degree >=N/2-1, an exponential dense-core obstruction. Arboricity is at least ceil((N/2-1)/2), by the edge count of that core. All bounded-degeneracy host families, including all planar hosts and all fixed-minor-excluding families, are ruled out for sufficiently large t. This strictly strengthens the earlier linear treewidth/degree obstruction and is distinct from the known exponential host-order and all-field rank obstructions. It does not say the minimum degree of the entire G is exponential.

## 4. Robust removal of dense subsets

For the triangle-free target, the chosen private neighbor set in the induced addition witness is independent. Let S be any vertex subset and suppose G-S is noncomplete. At most alpha(G[S]) members of that private set can be lost when deleting S. Thus for every nonedge of G-S the directed separation threshold is at least k(H)-alpha(G[S]) (interpreted as zero if negative). Applying the theorem gives
    degeneracy(G-S) >= max(0,k(H)-alpha(G[S])).
In particular removing any union of c cliques costs at most c in the degeneracy bound, even if those cliques are individually enormous. For C_t the bound is N/2-1-alpha(G[S]). The graph G-S need not itself be H-saturated. This allows dense parts of a putative host to be discarded without losing the exponential core obstruction.

As one application, vertices of global degree <=N/2-2 form a clique: a nonedge between two of them would fail the high-endpoint witness property. After removing that clique, if the residual is noncomplete it still has degeneracy >=N/2-2. This observation alone is weaker than the ordered theorem, but is a useful structural restriction.

## Reproducibility and scope

[Exact Python diagnostic](../sims/private_degeneracy120.py) checks all 33,861 noncomplete labeled graphs of orders 2 through 6, using minimum-degree peeling to compute degeneracy and checking both first-gap private-neighbor containments, plus 20 sharp directed-difference examples. The proof in Section 1 is unbounded, independent of this enumeration. The actual ordered graph theorem is kernel checked; the triangle-free induced-copy transfer, C_t application, and robustness statement are analytic. No unrestricted nonexistence of finite hosts or original-problem count change is asserted. The remaining target is to exploit both-toggle incidence geometry to exclude arbitrarily large, high-degeneracy finite hosts. Independent mathematical review and scoped priority audit pending.
