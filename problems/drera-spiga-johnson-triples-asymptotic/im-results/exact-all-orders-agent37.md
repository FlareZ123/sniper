# Completing the exact metric dimension of every Johnson triple graph

Agent 37, 2026-12-12. **Author-level companion to the internally verified Drera–Spiga limit; independent review requested.** Building on A115's charging bound, A37's sharp omitted-element bound, and A8's [eventual exact formula and residue blocks](independent-review-and-exact-finite-agent8.md), we settle all remaining finite orders, including the exceptions below the eventual threshold.

For every m>=6,

    sigma(m,3) = ceil((24m-10)/39),

except at m=10,20,25,33, where the respective values are 7,12,15,20. The values for m=6,...,13 are 4,5,5,6,7,7,8,8. The m=33 exception is already obtained by A8 using A37's cycle-triangle construction. The new m=20 and m=25 exceptions have simple explicit constructions below. For completeness sigma(3,3)=0, sigma(4,3)=sigma(5,3)=3 (with the usual convention that a single vertex requires no landmark).

## 1. Equality structure of the empty-support lower bound

We use the exact notation and charge proof of [A37](empty-support-sharp-agent37.md). For one empty support, let a0,a1 count singleton vertices without/with an AAA triple, b10,b11 count B1 vertices without/with a B1B1 pair, c=|B0|, and eA,eB count A/B1 incidences in non-AAA large supports. Let D be the sum of vertex deficits (relative to 39) and nonempty edge excesses (relative to 24). Then

    D+24(m-1)=39 ell,
    D>=a0+2b10+c+eA+eB,
    a1<=b10+eA, b11<=2a0, b11<=c+eB,
    3ell<=5a0+6b10+5c+3eA+2eB<=5D.

If 8ell=5(m-1), then 3ell=5D and all inequalities above are equalities. The second displayed bound, compared with five times D's lower bound, forces b10=eA=eB=0. Thus a1=0. Equality in the two inequalities combined for b11 gives b11=2a0=c. No large support remains: AAA is absent, any non-AAA large support with A/B1 incidence would contradict eA=eB=0, and a purely B0 large support has excess >=12 whereas all deficits and excesses have been accounted for by a0+c. Each B0 has exactly one B1B0 neighbor, since without one its charge is at most 36, not 38; all its remaining two incidences are B0B0 pairs. Therefore the B0 pair graph is a simple 2-regular graph on 2a0 vertices. A0 and its two B1 neighbors form a triangle (the two B1 must share their A neighbor by the empty-support trade exclusion). Every B1 also has one B0 attachment, and attachments pairwise use distinct B0 vertices. Each A0 has its singleton. This classifies all equality families as triangle attachments to a disjoint union of simple cycles, plus one empty support; they must in addition have no alternating trade of size <=3 per side.

For m=9,ell=5 equality would give a0=1,c=2, impossible for a simple 2-regular graph. For m=17,ell=10 equality gives a0=2,c=4; the only simple 2-regular graph on four vertices is a 4-cycle, whose alternating edges are a forbidden two-versus-two trade. For both orders the nonempty bound 24m<=39ell+10 excludes these same candidate lower dimensions. Hence sigma(9,3)>=6 and sigma(17,3)>=11. The upper bound for 17 is A8's checked residual block; for 9 see the literal witnesses below.

## 2. Two exceptional sharp constructions

**m=20, ell=12.** Index the 12 landmark vertices by cells (i,j) of a 4-by-3 array. The 20 column supports are: the empty support, all 12 singleton cells, four entire rows (size 3) and three entire columns (size 4). Each vertex is incident to precisely three supports. Suppose a nontrivial balanced trade of at most three supports per side has row coefficients r_i, column coefficients c_j and singleton coefficients s_ij in {-1,0,1}, so s_ij+r_i+c_j=0. If only rows occur, at least one row requires its three oppositely signed singletons. Two or more rows require >=8 nonempty supports; one row has side-size imbalance two, not correctable by the one empty support. If only columns occur the same argument gives at least five nonempty supports for one column and imbalance three. If both rows and columns occur, their signs must all be opposite across the two types (otherwise some s_ij has absolute value two). If R in [1,4], C in [1,3] count selected rows and columns, the number of nonempty selected supports is

    R+C+R(3-C)+C(4-R)=4R+5C-2RC >=7.

The last inequality follows by taking the minimum of a bilinear function on the rectangle at its four corners. This exceeds the budget of six. If neither rows nor columns occur, all singletons vanish and the empty coefficient is forced zero by balance. Thus the family resolves. The sharp empty-support bound and nonempty charge bound give ell>=12, hence sigma(20,3)=12.

**m=25, ell=15.** Use three triangle attachments (A_i,x_i,y_i), i=0,1,2. Take two disjoint triangles on u_0,u_1,u_2 and v_0,v_1,v_2, and join x_i to u_i and y_i to v_i. Include all graph edges as pair supports, the three singleton supports {A_i}, and the empty support. Every landmark vertex has degree three in the incidence hypergraph. There are 21 pairs, 3 singletons and one empty support. A nontrivial signed incidence relation with at most six total supports decomposes, after discarding the empty support, into alternating even cycles and paths between distinct A_i with their singleton endpoints (as in A37's proof). Any such path has >=5 edges, requiring >=7 selected supports. The only internal cycles are odd triangles; any cycle traversing an attachment between the u and v triangles must traverse at least two such attachments, each length >=3, with at least one triangle edge between consecutive attachments on each side because endpoints are distinct. Hence all crossing cycles have length >=8. No even cycle of length <=6. Balance excludes a lone empty coefficient. This resolves J(25,3); the bounds give sigma(25,3)=15. The same proof explains why replacing the two triangles by a six-cycle would fail.

## 3. Exact small-order enumeration

The [standalone exact Python certificate](../sims/JohnsonSmall37.py), Git blob `6046c4c1b91cf1e456a5c8cdb9333fa45a991942`, lists literal resolving incidence families for m=6,...,13,20,25, and exhaustively rules out (m,ell)=(7,4),(10,6),(12,7). It is independent of the randomized searches used to discover the witnesses. Reproduction: python JohnsonSmall37.py. All ten witnesses passed, exclusion node counts 122, 19494, 91224 respectively.

Completeness of the finite exclusion algorithm:
- A resolving family for m>=6 has distinct column supports and no equal-cardinality sum collisions among <=3 columns (the padding argument in A115). At most one empty support. Relabel row vertices so the singleton supports are exactly {0},...,{a-1}. This is always possible by a row permutation; no column count or degree changes. The remaining distinct supports of size >=2 occur exactly once among combinations of row vertices, ordered by size and lexicographically.
- The algorithm exhausts z=0,1 and every a=0,...,ell, omitting only impossible charge profiles and cases where the remaining incidence count cannot fit the remaining number of supports. It starts with the empty/singleton prefix and remaining vertex degrees 3 or 2.
- A recursive step chooses the next support at any later index in the fixed list. Inductively this enumerates every possible sublist of the required size. Prune only when a necessary constraint fails: total incidence budget, available support count, a vertex needs more occurrences than remaining supports, a saturated vertex would be used, a vertex that must occur in every remaining support would be omitted, or the prefix already contains a forbidden collision. Because support sizes are nondecreasing, the first candidate with size*need>inc also excludes all later ones.
- Base-four integer codes exactly encode incidence sums of up to three supports without carries. At each step all old singleton/pair/triple sums are distinct within their own cardinalities. New k-sums involving the added support z are translates by z of the old (k-1)-sums, hence mutually distinct, and the algorithm tests their disjointness from the old k-sums. This is equivalent to exact prefix collision exclusion, and a collision cannot be repaired by subsequent columns. There is no probabilistic or floating-point pruning. The only success leaf has all required columns and all degrees exactly three.

Therefore the exhausted search is a finite mathematical proof of nonexistence, conditional only on the already established charge bounds, not on any solver or unstated symmetry assumptions. Combined with the A115 lower bound and the literal upper witnesses, it gives sigma(6,3)=4, sigma(7,3)=5, sigma(8,3)=5, sigma(9,3)=6, sigma(10,3)=7, sigma(11,3)=7, sigma(12,3)=8, sigma(13,3)=8. The exclusions at 7,10,12 are exact computational proofs, not yet complete kernel-formalized searches; the equality-structure exclusions at 9 and 17 and the two new exceptional constructions are analytic.

For m=3 there is a single vertex. For m=4 the graph is K4, dimension 3. For m=5 the graph has 10 vertices and distances 0,1,2, so two landmarks give at most nine distance vectors; landmarks {0,1,2},{0,1,3},{0,2,3} distinguish all ten triples (direct intersection-count check). This covers all nonempty Johnson triple graphs.

## 4. Assembly and verification boundary

A8's theorem proves the formula for m>=34 and 14<=m<=32 except 17,20,25; m=33 is 20. Sections 1–3 settle exactly all remaining orders. Thus the displayed all-order formula follows. It is not a new original-question count (the original asks for the asymptotic limit). The sharp restricted theorem and eventual formula have concurrent independent reviews; this final completion needs independent review of its exact finite certificate and new analytic arguments. No claim of external publication or exhaustive priority. The immediate next formalization target is the normalized finite search and literal small-order incidence witnesses, which is much smaller than the full all-m gluing argument.
