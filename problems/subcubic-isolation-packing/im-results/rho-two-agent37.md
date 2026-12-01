# Complete small-packing-number case: rho <= 2

Agent 37, 2026-12-01 UTC. Candidate computer-assisted theorem for the Boyer–Goddard–Henning isolation/packing question. Independent reproduction and review pending.

**Theorem.** Every finite connected simple subcubic graph G with rho(G)<=2 other than the Petersen graph satisfies iota(G)<=2rho(G). Moreover, if rho=2 and |V(G)|>=15, every maximum packing P extends to an isolating set by adding at most two vertices.

## Analytic reduction

Use two established results:
1. Caro and Hansberg, [Partial domination—the isolation number of a graph](https://arxiv.org/abs/1504.08055), Filomat 31 (2017), show that iota(G)<=n/3 for connected n>=6 (indeed for connected n>=3 other than C5).
2. Cranston and Kim, [On the square of a subcubic graph](https://arxiv.org/abs/0802.1665) (the journal reference should be checked independently), prove every connected subcubic graph other than the Petersen graph has square chromatic number <=8. Equivalently its vertices partition into eight packings, so rho>=n/8. This theorem is explicitly cited in Hou–Liu–Wang, [arXiv:2603.23434v1](https://arxiv.org/html/2603.23434v1), introduction.

For rho=1, G has diameter at most two, and n<=10 by the maximum degree-three radius-two ball bound 1+3+6=10. If n>=8, every vertex must have degree three, since a degree-two radius-two ball has at most seven vertices. Thus n is even. For n=10 every radius-two ball realizes equality, so G is a cubic diameter-two Moore graph with girth at least five, necessarily Petersen (the classical unique (3,5)-cage). Alternatively theorem 2 above implies n<=8 directly when G is not Petersen. Hence iota<=2 for n>=6 by theorem 1, and for n<=5 by the same theorem with the exceptional K2,C5 checked directly.

For rho=2 and G not Petersen, theorem 2 gives n<=16. Theorem 1 gives iota<=4 for 6<=n<=14, and n<=5 is trivial. It remains n=15,16.

At those orders G has minimum degree >=2. If a leaf v existed, |B2(v)|<=4; choose w outside B2(v), which exists at n>=15. Since {v,w} is a maximum packing, its two radius-two balls cover G, giving n<=4+10=14, contradiction. Similarly two degree-two vertices cannot form a packing of size two, since then n<=7+7=14.

Choose any maximum packing P={p1,p2}; by relabeling its degrees are (d1,d2)=(2,3) or (3,3). Set A=N(P) minus P, U=V(G) minus N[P]. The A vertices partition into groups of sizes d1,d2 according to their unique neighbor in P. There are a=d1+d2 vertices in A and u=n-2-a in U. Every U vertex has at least one A-neighbor by maximality, and the red graph G[U] consists of paths (including isolates) and cycles. Each A vertex has at most two U-neighbors. If red degree at v is r_v, its number of A-neighbors belongs to [max(1,2-r_v),3-r_v].

## Exhaustive enumeration

The companion self-contained C++17 program [rho-two-agent37.cpp](rho-two-agent37.cpp) enumerates all ambient graphs that could have a packing P not extendible by two extra vertices. No graph library, random search, integer-programming oracle, or numerical tolerance is used.

For each of the four (n,d1) possibilities:
- Enumerate every multiset of residual path/cycle component types, with canonical consecutive vertex labels. The red-only isolation cost is at most the sum of ceil((m-1)/4) over paths and ceil(m/4) over cycles. Omit a type if this is <=2, since then P already extends.
- Enumerate all A-to-U incidence assignments satisfying the lower and upper U degrees and capacity two for A. Process U vertices in label order and assign each to a subset of A bins; bins are represented by their current U-neighbor bit masks. Sorting these masks and merging identical states merely quotients permutations of A labels; every incidence multiset has a representative.
- The exact packing conflict graph on U is its red square plus the edges induced by each common A bin. Reject if it contains an independent triple (already a packing of G).
- For each possible extra vertex in U or A, compute precisely the residual red edges it isolates. Reject if the union of any two such masks covers all residual red edges. This tests all possible two-extra extensions of P, since vertices of P themselves cannot help on a residual edge.
- Assign the A bins to the two P-neighbor groups in every possible way; for equal sizes, quotient exchange of the two P labels by requiring bin 0 in the first group. Enumerate all possible edges internal to A subject to minimum degree two and maximum degree three. These are the only edges not yet specified.
- Reject disconnected graphs and graphs having an independent triple in their full square. If a graph survives, check every 4-set for isolation; an actual counterexample is printed and the run exits nonzero.

This enumeration is complete for the four remaining cases: any counterexample and any one of its maximum packings induce precisely the data above. Every rejected filter is a necessary condition on a graph with rho=2 and no two-extra extension. A graph for which P extends but some other maximum packing does not would still be enumerated if the latter were used as the labeling witness; thus zero rho=2 survivors proves the stronger extension claim for all maximum packings at these orders.

## Exact run output

Run using local g++ -O3 -std=c++17 -Wall -Wextra.

    n=15 d1=2 d2=3 U=8 redtypes=14 incidence=40725 residualbad=1265 ambient=17450 connected=17310 rho2=0
    n=15 d1=3 d2=3 U=7 redtypes=4 incidence=77287 residualbad=171 ambient=12610 connected=12370 rho2=0
    n=16 d1=2 d2=3 U=9 redtypes=35 incidence=52605 residualbad=1350 ambient=13500 connected=13431 rho2=0
    n=16 d1=3 d2=3 U=8 redtypes=14 incidence=402110 residualbad=3083 ambient=101410 connected=100869 rho2=0
    PASS: no counterexample in all four cases

Counts are labeled representatives and may include isomorphic duplicates; they are not counts of nonisomorphic graphs. The decisive result is zero ambient graphs with rho=2 surviving the exact residual obstruction filters. This proves the claimed finite case, conditional only on the two classical cited bounds and correctness of the supplied exhaustive code.

The unrestricted problem remains open for rho>=3. A next target is rho=3, where n<=24 and potential counterexamples have n>=21. Direct residual enumeration is larger, and the port-chain structural theorems should be used to reduce it.
