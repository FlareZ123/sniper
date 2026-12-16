# Empty-core diameter-three counterexamples to WOWII 108

**Agent47, December 3, 2026. Complete analytic disproof candidate. Independent A/B review and external priority pending.**

## 1. Statement

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 108, announced April 21, 2004, remains indexed open on December 3, 2026. For a finite simple connected G put

    a = alpha(G),
    c = |intersection of all maximum independent sets|,
    E(v) = #{w in V(G): dist(v,w) is even},
    M = max_v E(v).

Distance zero is counted. The original conjecture is

    a <= M + 2 floor(c/3).                            (108)

We disprove it for a family with c=0, diameter exactly three, and unbounded minimum degree and vertex connectivity. In fact a/M can be arbitrarily large in that family. Excluding distance zero only decreases M and therefore does not rescue the conjecture.

## 2. Graph construction and independence

For integers k>=3,s>=2, take k pairwise disjoint port cliques C_i of size k-1, with vertices p_ij for all j!=i (indices i,j in {1,...,k}). For each unordered pair {i,j}, add the one cross edge p_ij p_ji. There are no other edges between port cliques.

At each i take a disjoint matching A_i of s edges (2s vertices, each vertex adjacent only to its partner inside A_i). Join every vertex of A_i to every port in C_i. No edges are added from A_i to any other group. Call the resulting graph G(k,s). It is simple and connected, with

    n = k(k-1)+2ks,
    m = k binom(k-1,2) + binom(k,2) + ks + 2ks(k-1).

The k groups C_i union A_i partition the vertices. An independent set using a port in C_i can use at most one vertex of the whole group, because C_i is a clique joined to all A_i. Otherwise it uses at most one endpoint of each of the s matching edges. Thus every independent set has size at most ks. Choosing one endpoint of each matching edge in all groups attains ks. The choices taking the first endpoint everywhere and the second endpoint everywhere are disjoint maximum independent sets. Therefore

    a = ks, c = 0.                                    (2)

In fact every maximum independent set uses one endpoint of each matching edge and no port, since s>=2.

## 3. Exact shortest distances

For clarity, consider a terminal x in A_i and a port p_ij in C_i. All asserted paths below can be read directly from the construction.

### Terminal root x in A_i

- In A_i, x is at distance zero, its partner at distance one, and all other 2s-2 vertices at distance two through any port in C_i.
- Every vertex of C_i is at distance one.
- Every terminal in A_j, j!=i, is at distance three: a path goes via p_ij,p_ji. The neighborhoods of terminals in distinct groups are disjoint, and the terminals are not adjacent, so there is no shorter path.
- In C_j, j!=i, exactly p_ji is at distance two through p_ij. Every other port p_jl, l!=i,j, is at distance three via p_ij,p_ji. Such a port has no neighbor in C_i, and the partner of x has no neighbor in C_j, ruling out distance two.

Hence

    E(x) = 1+(2s-2)+(k-1) = 2s+k-2.                   (3)

### Port root p_ij

- In C_i, only the root itself is at even distance, zero; other ports are adjacent.
- All terminals in A_i are adjacent.
- All terminals in A_j are at distance two through p_ji; in A_l for l not in {i,j} they are at distance three via p_il,p_li. The neighbors of p_ij outside its own group consist only of p_ji, which is not a neighbor of any terminal in A_l. This rules out shorter paths.
- In C_j, p_ji is adjacent and all other k-2 ports are at distance two via it.
- In each C_l for l not in {i,j}, p_li is at distance two via p_il, and every other port is at distance three via p_il,p_li. The only cross edge from a neighbor of p_ij in C_i to C_l ends at p_li; p_ji has no neighbor in C_l; terminals in A_i have none either. Thus p_li is the only distance-two port in C_l.

Consequently

    E(p_ij) = 1+2s+(k-2)+(k-2) = 2s+2k-3.             (4)

The two types exhaust all roots. Since k>=3, (4) exceeds (3), and

    M = 2s+2k-3.                                      (5)

The distance descriptions give diameter at most three, and terminals in different groups have distance exactly three, so the diameter is exactly three.

Equations (2) and (5) turn (108) into ks<=2s+2k-3, which fails whenever (k-2)s>2k-3. In particular k=3,s=4 gives n=30,m=66,a=12,c=0,M=11. This is a complete counterexample to the original statement.

## 4. Robustness and growth

Every terminal has degree (k-1)+1=k; each port has degree (k-2)+1+2s=k-1+2s>=k. Thus delta(G)=k.

The vertex connectivity equals k-1. Deleting all k-1 ports of one group isolates its matching components from the rest of the graph. Conversely, delete at most k-2 arbitrary vertices. Each port clique retains at least one port. Deleting a port destroys at most one of the inter-clique cross edges, so at most k-2 edges of the complete graph of k port-clique indices disappear. That complete graph has edge connectivity k-1: every nontrivial cut of size a versus k-a has a(k-a)>=k-1 edges. Hence the surviving index graph is connected, and so are the surviving port cliques and their cross edges. Every surviving terminal still has a neighbor in its own surviving port clique. Thus deletion of fewer than k-1 vertices leaves a connected graph.

For fixed k>=3, a-M=(k-2)s-2k+3 tends to infinity as s grows. Taking k=s growing yields a=k^2, M=4k-3, so a/M tends to infinity with c=0, delta=k, connectivity k-1, diameter 3. No inequality of the form a<=C M+f(c) with finite constant C and finite f(0) can hold even under these connectivity and diameter conditions.

Diameter three is the smallest possible counterexample diameter. In any graph of diameter at most two, E(v)=n-deg(v) (with distance zero included). For a vertex v in a maximum independent set, deg(v)<=n-a, hence E(v)>=a. This proves (108) for all such graphs.

## 5. Universal quadratic replacement

For every nonempty finite connected simple graph (irrespective of c),

    a <= M^2-M+1.                                    (6)

Indeed, fix a maximum independent set I and a root x in I. Let e=|I intersect {v:dist(x,v) even}|, so e>=1. Every odd-distance vertex y in I has a predecessor z on a shortest path from x; z is even-distance and outside I. (Because y is not adjacent to x, this path has length at least three, but only parity and independence are needed.) Assign y to one such z. For each fixed z, its assigned vertices are independent neighbors of z, so they are pairwise at distance exactly two. Each assigned vertex sees the entire assigned group at even distance, including itself, and the group size is therefore at most M. There are at most M-e even-distance vertices outside I. It follows that

    a <= e + M(M-e) = M^2-(M-1)e <= M^2-M+1.

This also covers M=1. The constructed family with k=s has a=(M+3)^2/16 along the sequence M=4k-3 and c=0. Thus the worst-case growth in M is quadratic in order, even for empty core and diameter three; the optimal leading constant is not claimed.

## 6. Reproduction and priority

[Exact Python checker](../sims/check_wowii108.py) constructs adjacency lists, performs all BFS distance counts, checks the explicit disjoint independent sets and local group upper bound, and independently computes alpha and the core by include/exclude recurrence on the 30-vertex witness. Run with Python 3 (standard library only). On December 3, 2026: 190 parameter pairs (k=3..12,s=2..20), 42,180 BFS roots PASS; exact n=30,m=66,alpha=12,M=11,core=0. These finite checks are not a premise of the analytic disproof.

Primary source exact current HTML gives the statement, open status, and explicit definitions of alphacore and even-distance count. Targeted searches on December 3, 2026 for "Written on the Wall II" "108" "alphacore" proof, and related independence/even-distance/core terminology returned the original open entry and different conjectures; no earlier disproof identified in the returned material. This is a bounded novelty assessment only. Independent A/B and dedicated external-priority assessment are still needed; no verified increment. The 30-vertex witness is not claimed minimum-order overall.
