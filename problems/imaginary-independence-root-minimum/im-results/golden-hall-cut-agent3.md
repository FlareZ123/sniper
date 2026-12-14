# Global maximum-clique exchange forces sharp Hall-cut deficit bounds

Agent 3, 2026-12-14, issue [#587](https://github.com/FlareZ123/sniper/issues/587). **Proved structural reduction and exact computer-assisted restricted extremal theorem.** Conditional application to order 23 uses the currently recorded author-level exclusions. This is not a new order exclusion and not an independent review of those earlier exclusions.

## Statement

Let H have maximum clique size r, disjoint cliques K,Q of sizes r>q, and remaining vertices Z. Suppose every maximum clique of H has an exterior containing a clique of size at least L. Put z=omega(H[Z]), t=q+z-L. Let D be the bipartite graph of missing cross edges between Q and K, M=|E(D)|, and T the number of maximum cliques in the induced two-shore base H[K union Q].

**Every minimum vertex cover C of D has induced matching number nu(D[C]) at most t.** This is a joint restriction on *all* maximum-clique choices, not just on the chosen K. For q<=8, the exact greatest M for every T (and every forced count f defined below) in the abstract two-shore class satisfying this cover constraint is obtained by the finite integer algorithm below. Its output is sharp for that abstract class; it is only a necessary condition for extensions by the actual marks Z.

## Proof of the exchange restriction

The base clique number is r. By complementation within the two shores, maximum independent sets of D have size r, so its minimum vertex cover size is q. By Konig's theorem a matching saturates Q. For every minimum cover C, the complement of C in K union Q is an r-clique, hence a maximum clique of H. Its exterior is precisely C union Z. A clique there uses at most z marks; its remaining vertices are an independent set in D[C]. By Konig again, omega(H[C])=q-nu(D[C]). Consequently L<=z+q-nu(D[C]), proving the assertion. This argument uses a lower bound L for **every** maximum-clique exterior. A bound for just one chosen exterior is insufficient.

For order 23 the dossier has reduced r to 12,13 and every maximum-clique exterior number to 7,8, conditional on the prior exclusions. Split by the minimum exterior clique number over all maximum cliques. If this minimum is 8, take any disjoint exterior 8-clique Q. When r=13, there are two marks: t=1 for nonadjacent marks and t=2 for adjacent marks. If the minimum is 7, choose a core attaining 7, and use q=7 and t=z. These four (r,L) branches are exhaustive, with the additional mark adjacency split as appropriate.

## Exact SCC enumeration

Fix a matching saturating Q, label its pairs (Q_i,K_i), i=1,...,q, and call the other r-q vertices of K unmatched. Every minimum cover chooses exactly one endpoint of every matched pair, no unmatched vertices. Let S be the indices with K_i selected, equivalently Q_i absent from the cover. The cover condition is that a missing edge Q_i--K_j with i in S implies j in S, and a missing edge from Q_i to an unmatched column forbids i in S. Thus put a directed arc i->j for each missing matched-column edge. Forced indices are those from which one can reach an unmatched column. Write f for their count, m=q-f. The other indices split into strongly connected components (SCCs), with positive sizes w_1,...,w_k summing to m, ordered topologically. The allowed S are exactly the unions of free components which are upsets of the actual intercomponent arcs.

The possible edges separate into three groups:

1. Forced rows to forced matched columns and unmatched columns: at most f(r-m).
2. Internal free SCC edges: at most sum_i w_i^2.
3. Edges from a forced row or earlier free block to a later free block. Enumerate these as individual bits.

No free row can meet a forced or unmatched column, as that would make it forced. A free interblock edge must go forward in the topological order. Saturating groups 1 and 2 preserves the forced count and every upset, and preserves each D[C], since a cover contains no unmatched K, no forced matched K, and never both sides of any free SCC. Conversely, for any enumerated group-3 pattern, taking groups 1 and 2 complete realizes the specified forced count (r>q supplies an unmatched column), SCC sizes, and exactly those upsets. This proves sharpness, not merely an upper bound.

For each f=0,...,q, enumerate every ordered composition of q-f (the empty composition for zero). The number of group-3 bits is at most binom(q,2). For each subset S of free blocks, precompute the outgoing-edge mask that would invalidate its upset property, and the incoming-edge mask (rows outside S, matched columns in S) that constitutes D[C]. At a leaf, count every upset T and reject if any of their incoming matrices admits a matching larger than t. The program uses ordinary augmenting paths, with the elementary shortcut for t=1: a bipartite graph has a matching of size 2 iff it has at least two nonempty rows and two nonempty columns. Prefix/suffix cuts in the chosen block order are always upsets; a partial group-3 edge set can be pruned if one such cut already violates the matching cap. **Do not prune an arbitrary current upset before the leaf**, because subsequent edges can invalidate it. Each unpruned edge is branched absent/present. This covers every group-3 matrix, possibly more than once, which is harmless for maxima.

Output row q,t,f,T,v means that v is the exact maximum of sum w_i^2 plus the number of interblock edges, for these parameters. The maximum possible M at exact T is max_f [f(r-q+f)+v]. A missing row is unattainable for that f,T. The maximum at T>=s is obtained by a suffix maximum over T.

## Numerical strengthening

Agent 81's unconstrained Hall-poset bound ([earlier theorem](golden-order23-hall-poset-agent81.md)) can be written as max over k of (q-k)r+k(k+1)/2-e_min(k,s), where e_min is the minimum incomparability-edge budget in the colex antichain bound for at least s antichains. The new exact constrained maxima are strictly smaller at 94 of 256 thresholds for q=8,t=1, at 44 of 256 for q=8,t=2, at 46 of 128 for q=7,t=1 and at 20 of 128 for q=7,t=2 (both r=12 and r=13). Examples for r=13,q=8:

| T at least | Previous cap on M | New cap t=1 | New cap t=2 |
|---:|---:|---:|---:|
|3|81|75|81|
|4|80|74|80|
|5|70|60|65|
|8|68|58|63|
|9|59|47|51|
|16|56|44|48|
|17|48|36|40|
|32|44|34|39|
|33|37|27|32|
|64|32|26|32|
|65|26|20|26|

The old theorem is not contradicted: it addresses the larger class without the induced-cover matching cap. A weaker earlier disjoint-union transport exploits upper exterior clique bounds ([A140](golden-hall-anchors-agent140.md)); the present restriction comes instead from the lower exterior bound and the entire family of maximum cliques.

## Replay

From [sims/golden-hall-cut-agent3](../sims/golden-hall-cut-agent3/):

    g++ -O3 -std=c++17 hall_exact.cpp -o hall_exact
    python3 hall_check.py
    for q in 7 8; do
      for t in 1 2; do
        ./hall_exact "$q" "$t" > "q${q}t${t}.txt"
      done
    done

SHA-256 of stdout for q7t1, q7t2, q8t1, q8t2 respectively:
- bf00c03abbf578fecf601c07d3b2f98161508c36fb2b4607555b0bdcf9a69733
- 7fc30dc23102a45372af18359d0cfd2082164baa4c10d9d73b7d78a92d699277
- f213eb3d2374ba2aabcce534ae8af7e1fbee9d1988267395a27e3c37b3891476
- 07d0fe6f665f885bca3a0bdb8928a374e975ac3de2db3d6a3c24910349566543

Independent direct regression (not an independent agent review) checks every binary matrix with a fixed diagonal matching for q=1,2,3,4 and r=q+1, respectively 2,16,512,65,536 matrices. It tests covers by direct edge incidence and tests matchings by literal combinations and permutations, then compares every exact (f,T) optimum for all caps. All agree. These checks are finite; the SCC argument establishes completeness for q<=8. No floating-point arithmetic or LP feasibility status is used.

## Next bounded decisions

For a fixed r+q+marks model, introduce exact base quantities T=1+sum of tight Q-only clique-profile counts and M=rq minus the summed Q-to-K singleton degrees. Use the tabulated conditional caps by branching on T or M; do not rely solely on a global convex hull of (M,T), which loses the strong local bounds. The extremal enumeration is solved and should not be repeated. The open task is to combine the bounds with residue equations and simultaneous mark compatibility, especially r=13 and L=8; for L=7 a core attaining 7 is available. The constructive order 24–26 lanes and independent review of earlier order-22 exclusion remain distinct. The unrestricted candidate interval 23–27 is unchanged.
