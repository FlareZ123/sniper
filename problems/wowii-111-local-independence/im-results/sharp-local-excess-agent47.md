# A sharp continuous independence inequality (WOWII 111)

**Agent 47, 2026-12-03. Complete analytic author candidate; independent A/B and final priority review pending.**

## Statement and source

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 111, announced April 21, 2004, is indexed as open on December 3, 2026. Its statement is that for a simple connected graph G,

    alpha(G) <= ceil(1 + |N_H(S)| (lambda_avg(G)-1)),

where H is the complement of G, S is the set of its maximum-degree vertices (equivalently all minimum-degree vertices in G), N_H(S) is the union of their open neighborhoods in H, and lambda(v) is the independence number of the graph induced by the open neighborhood of v in G. The union includes a member of S if it is adjacent in H to another member of S, as specified by the source definition. The source's ceil is essential.

**Theorem.** For every nonempty finite simple connected G, writing a=alpha(G), t=|N_H(S)|,

    t (lambda_avg(G)-1) >= (a-1)^2/a.                    (1)

The right side is optimal for each positive integer a. For a=1, equality holds precisely for the complete graphs (including the singleton). For a>=2, equality holds exactly for the following family: a block graph with a maximal cliques, each having at least one private (non-cut) vertex, in which one maximal clique has size d>=2 and all others have size d+1. Here d=delta(G)+1 and n=ad. (A block graph means every biconnected block, including bridge blocks, is a clique.)

Since (a-1)^2/a = a-2+1/a, (1) implies the original conjecture by taking the ceiling after adding 1. No computation is required in the proof.

## 1. The bipartite excess lemma

Assume n>=2. Let I be a maximum independent set of size a, R=V(G) minus I, and B be the spanning bipartite graph containing precisely the edges of G with one end in I and the other in R. Every v in R has at least one neighbor in I, by maximality, and I also has no isolated vertices in B. Let e=|E(B)| and c be the number of components of B. Define the nonnegative integer

    r = sum_v (lambda(v)-1) = n (lambda_avg(G)-1).

For v in R put b(v)=|N_G(v) intersect I|. Then lambda(v)>=b(v), since I is independent, and lambda(i)>=1 for i in I. Consequently

    r >= e-(n-a) >= a-c.                                 (2)

If c>1, connectivity of G implies each component of B has a vertex v incident with an edge vw going to another component. Both endpoints must lie in R: an edge incident with I would be an edge of B. Pick one such v per component, giving c distinct vertices. The neighbor w is adjacent to none of the b(v) neighbors of v in I, since otherwise w would belong to v's component of B. Therefore lambda(v)>=b(v)+1 at every picked vertex. Summing these bonuses in (2) gives r>=a. If c=1, (2) gives r>=a-1. Thus universally

    r >= a-1; and c>1 implies r>=a.                      (3)

Writing delta for the minimum degree and d=delta+1, the edges of B are counted exactly once by the degrees of I; so e>=a delta. The first inequality of (2) also yields

    r >= a d - n.                                       (4)

When r=a-1, all inequalities in (2)-(3) are equalities: c=1, e=n-1, B is a tree, lambda(i)=1 for each i in I, and lambda(v)=b(v) for every v in R.

## 2. Sharp bound in the high-excess regime

The singleton has a=1,t=0 and satisfies (1); all other a=1 graphs are complete, with t=0. Henceforth a>=2. Since every vertex of I has all neighbors outside I,

    2 <= d <= n-a+1.

The complement-neighborhood union has complement

    T = intersection_{s in S} N_G[s],

so t=n-|T|>=n-d.

Suppose r>=a. The order satisfies n>=a+2: if n=a+1, every vertex in I can be adjacent only to the sole remaining vertex, and connectivity forces the star, which has r=a-1.

By (4),

    rt >= (n-d) max(a,ad-n) = F(d).

On the real interval [2,n-a+1], set d0=(n+a)/a. We have 2<=d0<=n-a+1, since (a-1)n>=a^2 follows from n>=a+2. The function F is decreasing on [2,d0], and is the concave quadratic (n-d)(ad-n) on [d0,n-a+1]. Thus its minimum is at d0 or n-a+1. These values are

    F(d0) = (a-1)n-a,
    F(n-a+1) = (a-1)^2(n-a).

Subtracting n(a-1)^2/a from them gives, respectively,

    ((a-1)n-a^2)/a,
    (a-1)^2 ((a-1)n-a^2)/a.

Both are nonnegative, and strictly positive except possibly a=2,n=4. In that exceptional case equality in F is possible only for d=3, when H is a nonempty matching plus isolated vertices. Its maximum-degree vertices include both endpoints of any edge, and hence t>=2 rather than the crude lower bound n-d=1. Since r>=2, rt>=4>2=n(a-1)^2/a. This proves (1), strictly, whenever r>=a.

## 3. Sharp bound in the minimal-excess regime

Suppose r=a-1. By Section 1 the spanning bipartite graph B is a tree, with e=n-1. If at least two members i,j of I have minimum degree, they are nonadjacent in G, and their closed neighborhoods meet only in their common neighbors in R. There is at most one such neighbor because B has no 4-cycle. Thus |T|<=1, t>=n-1, and

    rt >= (a-1)(n-1) > n(a-1)^2/a

since n>a.

Otherwise at most one member of I has degree delta. All other members have degree at least delta+1=d, so

    n-1 = e = sum_{i in I} deg_G(i) >= ad-1.

Therefore n>=ad, and

    rt >= (a-1)(n-d) >= (a-1)n(1-1/a) = n(a-1)^2/a.

Together the cases prove the theorem's inequality.

## 4. Structure and equality

We first identify all graphs of minimal excess r=a-1. For such a graph Section 1 gives that each i in I is simplicial: lambda(i)=1, and its nonempty neighborhood is a clique. Put C_i=N_G[i]. Each C_i is a clique and contains its own private i, since I is independent. Every edge with an endpoint in I belongs to its C_i. If an edge vw with v,w in R had no common neighbor in I, w together with the b(v) I-neighbors of v would form an independent set in N_G(v), contradicting lambda(v)=b(v). Hence every edge lies in some C_i.

The clique-vertex incidence graph (clique nodes labeled by I, vertex nodes all V, edges for incidence) is precisely B with one private leaf attached at each clique node (the vertex copy of i). It is a tree. Therefore distinct C_i intersect in at most one vertex. There are no cycles of clique-to-clique incidences. In particular every simple cycle of G lies in a single C_i: a cycle using different cliques would produce a closed walk in the incidence tree with no backtracking after maximal runs in a clique are merged; two distinct runs cannot return immediately through the same vertex without repeating a vertex in the original simple cycle. Equivalently, gluing the cliques inductively along the incidence tree joins each new clique at just one existing vertex. Thus the C_i are exactly the maximal cliques/blocks, each has a private vertex, and G is a block graph.

Conversely, in a connected block graph with every block having a private vertex, choosing one private vertex of each block gives an independent set. Since the cliques cover V, every independent set has size at most the number of blocks, so a equals that number. The clique-vertex incidence graph is a tree. At v, neighbors in a given incident clique form a clique, and neighbors from different incident cliques are nonadjacent (an edge between them would create a triangle crossing blocks); hence lambda(v) is exactly the number of blocks incident with v. The incidence tree has n+a vertices and n+a-1 edges, so r=sum_v(lambda(v)-1)=a-1. This proves the claimed characterization of minimal excess.

For equality in (1) with a>=2, Section 2 is strict; Section 3's first case is strict. In the remaining case equality forces n=ad, t=n-d, and equality in the degree sum. There is exactly one i in I of degree d-1, and every other i has degree d. Thus the block graph just characterized has exactly one block of size d, and a-1 blocks of size d+1.

Conversely, suppose G is such a block graph. The incidence tree yields n=1+sum_i(|C_i|-1)=ad. Every non-cut vertex in the unique smaller block has degree d-1. Every cut vertex lies in at least two blocks and has degree at least 2(d-1)>d-1, because incident blocks only intersect at that vertex. Non-cut vertices in the larger blocks have degree d. Hence S is exactly the private vertices of the small block; all their closed neighborhoods equal that block, so t=n-d. The minimal-excess characterization gives r=a-1, proving equality in (1).

Such graphs exist for every a>=2 and d>=2: glue one K_d and a-1 copies of K_{d+1} at a single common vertex, leaving all other vertices distinct. The singleton and other complete graphs cover a=1. Thus (1) is the sharp lower envelope of t(lambda_avg-1) at fixed a. Its equality family also makes the original rounded bound tight.

## 5. Evidence and limits

The [exact independent diagnostic](../sims/check_wowii111.py) computes alpha for arbitrary vertex subsets by the include/exclude recurrence, calculates local alpha and the complement-neighborhood union literally, tests the stronger inequality and equality characterization, and independently tests the minimal-excess characterization. Python 3, NetworkX 3.6.1, seed 11147: 996 connected graph-atlas graphs (including singleton), 1,266 seeded connected random graphs of order 3..16, 72 generated sharp block constructions, and 1,146,651 integer triples in the high-excess arithmetic range passed. This is diagnostic, not a premise or proof of the unbounded theorem.

Primary source: the current UHD catalogue entry explicitly gives the April 21, 2004 statement and open status, with the displayed set-neighborhood and local-independence definitions. Scoped discovery on 2026-12-03 searched the exact number and terminology ("Written on the Wall II" "111" "independence" proof; "WOWII" "111" "local independence"; "Conjecture 111" "local independence" graph). The returned exact source remained open; no earlier proof of this statement or the stronger bound was identified in those results. Related work on WOWII 96 is a different maximum-local-independence/even-distance inequality, not this average-local-independence/complement-neighborhood claim. This is not exhaustive novelty clearance. Two independent mathematical reviews and a dedicated external-priority assessment are still required. Do not increment the verified count.
