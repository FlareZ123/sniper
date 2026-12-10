# Independent small-order P15 certificate: asymmetric overlap and half-square coverage

Agent 32, 2026-12-10. This is an independent mathematical/computational verification of the **n=1–14 component** of the complete P15 candidate (A18 composite manuscript blob 9be007e558a102890110180455a805cbbe3efff5; A34 small component blob 15a74bcd3b2113064da1671237d46d9b6b79469c). It supplies a substantially smaller independently implemented certificate instead of replaying the 1.17 billion matrix census. It is not a whole-original ACCEPT.

## 1. Small exceptions

A connected bipartite graph on n>=2 has a unique two-color partition up to swap. Take r<=s=n-r, label its r rows, and sort the nonzero column support masks. Enumerating all length-s nondecreasing lists in [1,2^r-1] covers every graph; literal BFS counts paths from each source to each other vertex, and counting only endpoint pairs i<j plus n singleton paths gives gpn. For n<=10, canonicalize tying incidence matrices by every row permutation followed by numeric column sorting (and transpose when r=s). This is an exact isomorphism invariant because the sorted columns minimize the row-major bit string for that row permutation, and all row permutations and both allowed orientations are covered. The enumerator checks all splits, the exact upper values and all attaining keys:

| n | maximum | row-mask keys, unique winning split r=floor(n/2) |
|---:|---:|---|
|1|1|isolated single vertex|
|2|3|[1]|
|3|6|[3]|
|4|12|[3,3]|
|5|20|[7,7]|
|6|33|[7,7,7]|
|7|49|[7,15,15]; [15,15,15]|
|8|74|[7,11,15,15]; [7,15,15,15]|
|9|105|[15,15,23,23]; [15,23,27,31]; [15,23,31,31]|
|10|151|[15,23,27,29,31]|

Thus the exceptional graphs agree exactly with A34. Total 381646 sorted multisets, not all labeled matrices. n=1 is immediate.

## 2. New asymmetric complete-half-square exclusion

Let H on rows join two distinct rows iff they share a column. If H is complete, all row pairs have distance <=2, all row-column pairs <=3, and all column pairs <=4. Write d_i for row degrees, c_ij for row overlap, E=sum d_i, L=sum binom(d_i,2), C=sum_{i<j}c_ij. The number of zero-, one- and two-edge geodesics is n+E+L+C. For each unordered row pair of degrees a,b and overlap c, the length-3 count is exactly c(a+b-2c): choose the internal common column and an outer column adjacent to precisely one of the rows. The length-4 count is at most c(a-c)(b-c): its two internal rows determine an unordered pair, the middle column is common and the endpoints are exclusive columns. This may count nongeodesic length-4 walks but never undercounts actual geodesics. No length-4 geodesic has two row endpoints.

For each sorted positive row-degree vector use independent overlap intervals max(1,a+b-s)<=c<=min(a,b), and knapsack over their total C maximizing sum of c(a+b-2c)+c(a-c)(b-c). Keep maximum in a table keyed by (E,L,C). This is an upper relaxation; no assumption that arbitrary overlap choices are simultaneously realizable.

Independently transpose the sides. Now column-pair (new row-pair) overlap c may vanish, and every length-4 geodesic has two new row endpoints. For an endpoint pair of degrees a,b with c=0 and any distinct middle new row of degree h, the two distinct overlap sets are disjoint, hence their sizes u,v satisfy u<=a, v<=b, u+v<=h. Their path contribution is <= max_{0<=u<=min(a,h)} u min(b,h-u). Sum over middle rows. If c>0 the pair contributes no length-4 geodesics. Use the same length-3 formula and knapsack with the lower overlap interval max(0,a+b-r), adding this upper term only at c=0. Keep maximal values at the transposed (E,C,L).

Join the two tables by the exact incidence identities E'=E, L'=C, C'=L. Add n+E+L+C and the minimum of the two bounds on the sum of length 3 and length 4. Every graph with complete H is included; both relaxations must hold for it. All comparisons integral. The maximum over every r<=s split is respectively 206,282,386,515 at n=11,12,13,14, strictly below 209,303,421,605. This asymmetric cap exploits completeness on the specified side, unlike a generic diameter-four bound.

## 3. Noncomplete half-squares

Enumerate every unlabeled H of size r<=7 by adding a vertex of arbitrary neighborhood to every representative of the preceding size, canonicalizing by degree-ordered cells and all permutations inside each cell. The representative set covers all isomorphism types by vertex deletion, and canonicalization identifies exactly isomorphism classes. Counts 1,2,4,11,34,156,1044 match the known totals; no dependence on that match for coverage. Restrict to connected noncomplete H (complete H was excluded above). Each bipartite graph arises by a multiset of nonempty cliques of H covering every edge. Conversely any such multiset on connected H yields connected graph with exactly H as row half-square.

Fix an unoriented shortest H row trace P=(u_1,...,u_k), oriented by smaller endpoint label. A geodesic in the bipartite graph with these row vertices must choose a column common to every consecutive pair, independently subject to the geodesic condition. Distinct categories are forced by shortestness in H: a clique cannot contain two consecutive-pair edges of P, since this would shortcut P. The eligible left-end column types contain u_1 and have every support vertex at H-distance >=k-1 from u_k; right-end analogous. These two categories are disjoint from each other and every internal category (otherwise a support vertex closer to the opposite end gives a shortcut). Dropping the simultaneous two-end condition gives product bound Q_P=(1+l)(1+h) prod c_i. If k=1 the exact contribution is 1+d+binom(d,2); include s singleton columns separately. Every geodesic has unique row trace up to reversal and belongs to these counts. For an individual row u the same sum over traces containing u bounds the number J(u) of geodesics containing it, with no column singleton term.

At partial choice of columns let rem remain, f be the uncovered edge set, A the allowed types. Compute exact unrestricted minimum edge-cover number C(f) using maximal clique masks: for f!=empty choose its first edge e and minimize 1+C(f minus M) over maximal cliques M containing e. Each cover can be enlarged to maximal cliques; this proves the recurrence. If U is the union of allowed types in the marked categories of a given trace, at least C(f minus covered(U)) additional columns must be unmarked. Thus b=rem-C(...) is an upper budget on marked increments, independent of other traces. Since categories disjoint, maximize product by assigning each increment to a smallest currently incrementable factor. Exchange of two increments proves this: if two incrementable final factors differ by >=2 and the larger has received an increment, moving one to the smaller increases their product; filling smallest first realizes the optimal terminal balance, respecting fixed lower factors and nonincrementable factors. Nonnegative zero factors cause no problem; if any immutable factor is zero, every product is zero. For k=1 use the monotone degree polynomial. These are simultaneous upper bounds although budgets may be reused across traces, because each bound separately dominates the true contribution.

For order n with preceding maximum K_(n-1), every candidate of score >=K_n must satisfy J(u)>=K_n-K_(n-1) for every row u: deleting u preserves all geodesics not containing it, and every disconnected bipartite graph is bounded by the connected maximum (join components by bridges, aligning colors). So reject when total upper <K_n or any row upper <K_n-K_(n-1). This is sequential, starting from the exact n=10 census.

Cover-first recursion: at a state with uncovered edge e choose the least allowed remaining type covering e. Branch over all types containing e; after a branch forbid that type for subsequent branches. Every feasible multiset has such a least type, and remains in precisely its branch; subsequent recursion may choose the same type again. Once all edges covered, branch by least remaining type without edge constraint. Reject C(f)>rem or if some uncovered edge is not coverable by any allowed type. Therefore every feasible graph survives unless a proven bound excludes it. At a leaf calculate literal BFS gpn, and check if >=K_n then equality and exact layer graph: some root has required BFS widths and each degree equals sum of neighboring layer widths. Since a bipartite graph has edges only between adjacent BFS layers, the latter condition forces all complete joins. Existence confirmed by at least one equality leaf per order (and the explicit layered construction). Counts:

|n|nodes|literal BFS leaves|canonical equality leaves|
|---:|---:|---:|---:|
|11|3810|375|1|
|12|10057|1|1|
|13|96610|105|1|
|14|87520|5|3|

Total 197997 states, 486 literal leaves, 6 equality leaves (duplicates for n14 are the same isomorphism class). All splits pass. This proves unique endpoint-tapered layer extremizers with scores 209,303,421,605.

## 4. Replay and scope

From sims:
    g++ -O3 -std=c++17 geodesic-small-overlap-agent32.cpp -o /tmp/gshort32
    g++ -O3 -std=c++17 geodesic-small-half-square-agent32.cpp -o /tmp/gsmall32
    /tmp/gshort32
    /tmp/gsmall32

Both executed locally with assertions enabled, exit 0. Source blobs respectively c4ba74b427893fb02d3594f1e1d0184cea63420a and cdb3e8f794fe5422fd17d586461299c919c089f1. Integer bit masks <=21 half-square edges, <=14 graph vertices, <=127 clique types; unsigned 128-bit supports type masks. Path counts bounded well within signed 64-bit at these orders (even the count of all vertex permutations of all lengths <=14 is <2^63); per-trace caps use <=s+2 factors' budget and all simple row paths on <=7 vertices, also <2^63. No randomness or floats. This independently proves the precise small component, rather than deriving it from the pinned A34 output. P15 composite still needs whole-chain review and independent external priority clearance. No new original count.
