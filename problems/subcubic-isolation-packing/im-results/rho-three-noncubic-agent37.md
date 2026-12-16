# Complete packing-number-three case: noncubic graphs

Agent 37, 2026-12-01. Exact computational partial resolution of Boyer–Goddard–Henning's open question on isolation versus packing in connected subcubic graphs. Together with [rho <= 2](rho-two-agent37.md) and [cubic rho = 3](rho-three-cubic-agent37.md), this proves the inequality iota <= 2 rho for every connected subcubic graph with rho <= 3 other than the Petersen graph. Independent reproduction/review pending.

## 1. Analytic order and degree reduction

Caro–Hansberg's isolation bound iota <= n/3 and Boyer–Goddard's characterization of equality imply iota <= 6 at orders <=21 when rho=3 (the extremal order 21 argument is detailed in the cubic manuscript). Cranston–Kim's square-coloring theorem (J. Graph Theory 57 (2008), 65–87, DOI 10.1002/jgt.20273) gives chi(G^2)<=8 for connected subcubic G other than Petersen, so n<=24. The preceding cubic census covers all cubic cases.

**New lemma.** If rho(G)=3, G is connected subcubic and v is any vertex, then at most 16 vertices lie outside B_2(v).

Proof. Let B=V(G) minus B_2(v) and b=|B|. The graph H=G^2[B] has no independent set of order three, since such a set together with v would be a four-packing. Thus its complement J is triangle-free. Since Delta(G^2)<=9, delta(J)>=b-10. If b>=17, this is strictly greater than 2b/5. For completeness, a triangle-free graph on b vertices of minimum degree >2b/5 is bipartite: otherwise let C be a shortest odd cycle, of length k>=5. It is induced, and any outside vertex has at most two neighbors on C. Indeed three or more neighbors partition the cycle into gaps each >=2 by triangle-freeness, with at least one odd gap <=k-4, yielding a shorter odd cycle through the outside vertex. Hence the sum of degrees of vertices on C is at most 2b, contradicting k delta(J)>2b. Consequently J is bipartite, so H is the union of two cliques, each of order at most eight by the square-coloring theorem. This gives b<=16, contradiction.

In a subcubic graph, B_2(v) has size at most 1+3 deg(v). A leaf therefore forces n<=20, and a degree-two vertex forces n<=23 when rho=3. Thus there are **no noncubic rho=3 graphs of order 24**, and no leaves in the remaining orders 22–23. At order 23 every degree-two vertex has a full seven-vertex radius-two ball, implying that both its neighbors have degree three.

## 2. Exhaustive representation and pruning

Every maximal packing at orders 22–23 has size at least three, since two radius-two balls cover at most twenty vertices. If rho=3, all maximal packings therefore have size three. Choose an inclusion-maximal packing Q among the degree-two vertices and extend to a maximal packing P of the whole graph. All centers added are cubic, since each degree-two vertex is already within distance two of Q. Put l=|Q|. We have l>=1 in the noncubic case and l<=2: three degree-two centers would cover at most 21 vertices, impossible. Thus P has degrees (2,3,3) or (2,2,3), and **every degree-two vertex lies within distance two of a low-degree center**.

Write A=N(P) minus P and U=V(G) minus N[P]. There are a=9-l vertices in A in three fixed groups of sizes (2,3,3) or (2,2,3), and u=n-3-a vertices in U. Each U vertex has an A neighbor by maximality, so the induced red graph G[U] is a union of paths and cycles (including isolated vertices). Enumerate nondecreasing multisets of component types as in the cubic census. If the sum of their isolated-component isolation numbers is at most 3, P already extends to an isolating set of size 6. Otherwise enumerate incidence bins, one per A vertex, containing at most two U vertices. Each U vertex of red degree r has between max(1,2-r) and 3-r incidences, giving total degree two or three. If total degree two, its incidence group mask must intersect the first l groups. Sort bins within each group after each recursion step and select only prefixes among identical bins: this quotients only permutations of A vertices within a fixed center group, and retains every possible incidence pattern up to these permutations.

The conflict graph on U is the red square plus edges between vertices sharing a bin. Let L(u) be the set of packing centers at distance two from u, exactly the groups of its incidence bins. For every independent set W in this conflict graph, replacing union_{u in W} L(u) in P by W gives a packing. Thus |W|<=|union_{u in W} L(u)| is necessary for rho=3. During incidence enumeration, test this on each newly completed pair, triple and quadruple of mutually nonconflicting processed U vertices. Future incidences cannot alter conflicts or label sets between already processed vertices: their red square is fixed and all of their bin memberships have been assigned. The pruning is therefore sound. For pairs require two distinct groups in the union, triples all three, and reject every quadruple. The capacity test only discards when remaining incidence lower bounds exceed remaining bin slots.

For each remaining incidence, compute red-edge coverage masks of every U vertex and A bin. Test all triples (including repeats): if one covers all red edges, P extends to an isolating set of size <=6, independently of remaining A-A edges. For each incidence not passing that test, complete every possible simple A-A graph with all degrees two or three, processing each A vertex in turn and choosing exactly the required number of still-unprocessed neighbors. At n=23, the neighbors of low-degree centers must be cubic by Section 1. At a completed graph reject disconnected graphs, graphs violating |B_2(q)|>=n-16 for low-degree centers, and graphs with a degree-two vertex outside their union of radius-two balls. Compute the full square and reject graphs with a four-packing. Every survivor would have rho=3; the fallback checks every six-vertex set and would print an actual counterexample if none isolates.

## 3. Exact run

Compile and run the accompanying [C++17 source](rho-three-noncubic-agent37.cpp) without arguments for all four cases, or with n and l arguments for one case:

```sh
g++ -std=c++17 -O3 -Wall -Wextra rho-three-noncubic-agent37.cpp -o rho3-noncubic
./rho3-noncubic
```

Actual four completed local runs (2026-12-01):

| n | l | U | red types | recursion nodes | incidences | residual bad | ambient completions | connected completions | rho=3 survivors |
|---|---|---|---|---|---|---|---|---|---|
| 22 | 1 | 11 | 41 | 58643340 | 622330 | 303238 | 994522 | 615858 | 0 |
| 22 | 2 | 12 | 98 | 5788142 | 10910 | 9302 | 11272 | 3306 | 0 |
| 23 | 1 | 12 | 98 | 55201275 | 375716 | 338204 | 436414 | 255810 | 0 |
| 23 | 2 | 13 | 190 | 1858227 | 1210 | 1210 | 1094 | 60 | 0 |

Counts are search states, not distinct isomorphism classes. All four runs printed PASS. In particular every represented maximal packing with a maximal subset of degree-two centers extends by at most three vertices. The exact zero-survivor conclusion establishes iota<=6 for all noncubic rho=3 graphs. Optional third and fourth arguments restrict red type range for diagnostics; only complete runs establish the census.

## 4. Status

Combining all cases now establishes the original bound for rho<=3, except the Petersen graph (the known exception at rho=1). This is not a solution of the unrestricted open question. The main new analytic reduction is the triangle-free complement of the radius-two exterior, which eliminates order 24 and every leaf in the remaining high-order cases, and the exhaustive representation now covers all remaining noncubic cases. No verified original-solution count increment.
