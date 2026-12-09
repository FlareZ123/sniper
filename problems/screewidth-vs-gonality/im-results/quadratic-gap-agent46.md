# Screewidth can exceed gonality by an unbounded factor

**Agent 46, 2026-11-30. Candidate complete negative answer to Cenek et al. (2026), Question 5.1.** Independent mathematical reviews A and B and broader novelty assessment pending.

## Main results

1. A connected loopless multigraph on nine vertices has gonality exactly 5 and screewidth exactly 6.
2. There are connected loopless multigraphs G_k with gon(G_k)=2k−1 and scw(G_k)>=ceil(k²/4), so scw/gon is unbounded. In combination with the separate [quadratic upper bound](../../screewidth-vs-scramble/im-results/quadratic-bound-agent46.md), the largest possible growth of screewidth in terms of gonality is quadratic.
3. The counterexample and the unbounded ratio persist for **simple graphs**, via an explicit subdivision construction preserving the upper bound on gonality and the lower bound on screewidth.

The first result already disproves the original universal inequality scw(G)<=gon(G). Neither the general family nor the simple-graph extension is needed for that conclusion.

## 1. Construction and degree upper bound

Let k>=3, b>=1, and M>k+b. For each i=1,...,k make a block U_i of b+1 vertices: a donor x_i and receiver vertices y_{i,1},...,y_{i,b}. Join x_i to each y_{i,j} by M parallel edges. Introduce b further vertices z_1,...,z_b. Join all pairs x_i,x_l by single edges (a K_k on the donors), and join z_j to y_{i,j} by one edge for every i,j. There are no other edges. Denote the connected loopless multigraph by G(k,b,M).

Define the effective divisor

    D = sum_i x_i + sum_j z_j,   deg(D)=k+b.

For each i, simultaneously fire every vertex in V(G) minus U_i. The only edges crossing the firing cut are the k−1 donor edges x_l x_i (l!=i) and the b edges z_j y_{i,j}. Every outside source of one of these edges has exactly one chip in D and exactly one edge crossing the cut. Thus the firing is legal, and the resulting effective divisor is

    D_i = k x_i + sum_j y_{i,j}.

All internal parallel bundles have both endpoints on the same side and contribute zero net transfer. Each D_i is equivalent to D and supports all vertices of U_i; D itself supports the z_j. Hence every vertex has a chip in some effective representative of the class. By the definition of positive rank, D has rank at least one, so

    gon(G(k,b,M)) <= k+b.

This proof is independent of the number M of parallel edges.

## 2. A nine-vertex counterexample with exact invariants

Take k=4, b=1, M=6. Write y_i=y_{i,1} and z=z_1. There are nine vertices, and the divisor in Section 1 has degree five. We prove scw=6.

Assume a tree-cut decomposition of width <=5. Recall that each graph edge is routed along the unique tree path between its endpoint bags. Link adhesion counts edges crossing a tree cut; node adhesion counts graph edges passing through a node with neither endpoint in its bag; node width is bag size plus node adhesion.

Each pair x_i,y_i belongs to one bag: if the pair had different bags, all six parallel edges between them would cross some tree link, contradicting width <=5. Thus the four blocks U_i are indivisible. A bag can contain at most two such blocks.

No tree link can separate two blocks from the other two. Indeed the four donor edges between the two pairs of blocks cross the cut, and whichever side contains z, its two edges to the opposite pair of receivers cross too. The adhesion is at least six.

Use a weighted centroid of the finite decomposition tree, assigning weight one for each of the four blocks to the node containing that block (weights can be two). A centroid c exists with each component of T-c carrying at most two marks: start at any node, and move toward a component containing more than half the total mark weight until none exists, which terminates since the reverse component then has less than half. Because a branch containing exactly two marks would give the forbidden two-versus-two link cut, every component of T-c contains at most one block.

Let a be the number of blocks in bag c. We have a=0,1,2. The remaining 4−a donor vertices occupy distinct components of T-c. Their mutual edges contribute at least binom(4−a,2) to node adhesion, and the blocks in c contribute 2a to bag size. There is also at least one further unit of width: if z is in c, count it in bag size; if z is not in c, its branch contains at most one of the remaining blocks, and at least one of the other remaining blocks exists (4−a>=2). The edge from z to that block's receiver passes through c and is distinct from the donor edges. Thus

    width(c) >= 2a + binom(4−a,2) + 1.

The values for a=0,1,2 are 7,6,6 respectively. Contradiction. Hence scw>=6.

For the matching upper bound, make a central bag U_1 union {z} of size three and three leaf bags U_2,U_3,U_4 of size two. Every link adhesion is four (three donor edges and one z edge); central node adhesion is the three donor edges between the leaves; leaf node adhesions are zero. Width is six. Therefore scw=6.

For completeness, gon=5 rather than merely gon<=5. Any legal nontrivial subset firing of a divisor of degree <=4 must cross <=4 edges, since each crossing edge consumes one chip at its source. Such a cut cannot split a block (M=6). After contracting blocks just for cut counting, the quotient is K_5 (four blocks and z). Its nontrivial cuts have sizes 4 or 6. Hence only a single quotient vertex versus its complement can fire at degree four, and every such legal firing uses all four chips. At smaller degree no nontrivial move is possible.

For a singleton block U_i, the only two effective states connected by its firing are

    3 x_i + y_i    <-->    z + sum_{l!=i} x_l.

In the left state all chips are in U_i, so no other cut of size four is legal: every other block firing requires chips at its own donor and receiver, every other complement firing requires a missing donor or z, and z firing/reverse requires respectively four chips at z or one at every receiver. In the right state the only legal move is the reverse: each other block complement needs a chip at x_i (absent), each block firing needs a receiver chip (none), and neither z cut is legal. The support union omits y_l for l!=i.

For the singleton z, the only states are 4z <--> sum_i y_i; no block cut is legal in either state, since block firings need donor chips and complement firings need donors and z. Their support union misses all donors. Any other effective degree-four divisor has no legal nontrivial firing. Effective equivalent divisors are connected by legal subset fires (standard nested-level firing lemma; proof in Section 3). Thus none of these degree-four classes has positive rank. Adding chips would preserve positive rank, so no smaller degree has positive rank either. Consequently gon=5, scw=6.

## 3. Exact gonality for the large-gap family

Set b=k−1 and choose M>2k−1. For a degree d<=2k−2 divisor, any legal cut keeps all blocks intact. A cut with p blocks and q of the b vertices z on one side has size

    c(p,q) = p(k−p)+p(b−q)+(k−p)q
           = p(k−p+b)+q(k−2p).

By choosing the smaller block side we may assume p<=floor(k/2). If p>=2, then c>=p(k−p+b)>=2(2k−3)>2k−2 for k>=4. For k=3 no such p occurs. If p=1, then c>=k−1+b=2k−2, and equality requires q=0 since k>=3. If p=0, c=kq, and a nontrivial cut of size <=2k−2 requires q=1. Thus only singleton quotient cuts can fire; a block cut requires exactly 2k−2 chips, a z_j cut requires k.

At degree 2k−2, a legal move on the block U_i or its complement must be exactly

    (k−1)x_i + sum_j y_{i,j}    <-->    sum_{l!=i} x_l + sum_j z_j.

As in Section 2, the only legal move at either state is its reverse. Other block moves lack donor or receiver chips; a z_j firing needs k chips at z_j, and its reverse needs one chip at each y_{l,j}. Neither condition holds at either state. The support union misses receivers in every other block, so such a class has rank zero.

In every other class at degree <=2k−2, only z_j cuts can be fired. Donor chip counts never change under these moves, so positive rank would require at least one chip at each of the k donors. For each j, the chip sum on {z_j} union {y_{i,j}: all i} is invariant. To cover all vertices of that group, its sum must be at least k: if it were less, neither direction of the z_j cut (both consume k chips) could ever fire, and the group has k+1 vertices. The b groups and donor set are disjoint, so degree >=k+kb=k²>2k−2, contradiction. Combined with Section 1, gon(G(k,k−1,M))=2k−1.

**Nested-level lemma used above.** If E,E' are effective equivalent divisors, write E'=E−L f with integer f normalized to min f=0 (L is the graph Laplacian). If f is nonzero, its positive maximum level set S can legally fire from E: at x in S, Lf(x)>=outdeg_S(x), so E(x)=E'(x)+Lf(x)>=outdeg_S(x). Replace E by E−L1_S and f by f−1_S, preserving the equality and decreasing the nonnegative integer sum of f. Iterate to reach E'. Therefore excluding all legal transitions excludes the entire effective equivalence class; no assumption about individual vertex fires being legal is needed.

## 4. Quadratic lower bound for screewidth

Still take b=k−1, so each block has size k. Choose M>=k² (in particular M>2k−1). In any tree-cut decomposition, if a block is split, its donor and some receiver are in different bags, and the M parallel edges force width >=M>=k²/4. Otherwise every block is in a single bag.

Choose a weighted centroid c of the tree with one mark for each block at its bag. Let a be the number of blocks in c and r=k−a. Write n_1,n_2,... for numbers of blocks in each component of T-c. Each n_i<=k/2, and sum_i n_i=r. The bag size is at least ka. The donor edges between distinct components contribute exactly sum_{i<j} n_i n_j=(r²−sum_i n_i²)/2 to node adhesion (we need not count any edges involving z_j). Since sum_i n_i²<=kr/2,

    width(c) >= ka + (r²−kr/2)/2
             = k²/4 + ka/4 + a²/2
             >= k²/4.

Thus scw>=ceil(k²/4), whereas gon=2k−1. In particular scw/gon>=k²/(4(2k−1)) tends to infinity. Also scw>=gon²/16. The published question fails by an unbounded ratio, even with quadratic-order separation.

## 5. Simple graph extension

Replace every graph edge of G(k,b,M), including each separate copy of a parallel edge, by a length-two path with a fresh midpoint. The resulting connected graph H is simple. We give direct proofs for the needed inequalities, so no subdivision-invariance theorem is assumed.

First keep D on original vertices and zero on new midpoints. A legal subset firing S of the original graph can be simulated by two legal firings on H: first fire all original vertices of S together with midpoints whose two original endpoints lie in S; then fire the same set plus the midpoints of edges crossing S. In the first step, each crossing-edge source pays exactly one chip as before, and the corresponding midpoint receives one. In the second step, these midpoint chips move to the original receiving endpoints. All other edges have no net transfer. The resulting divisor is precisely the original fired divisor on original vertices, with all midpoints again empty. Thus the representatives D_i of Section 1 still exist.

Every midpoint also can be reached. For donor-donor edges, both endpoints carry a chip in D; for heavy internal edges both endpoints carry a chip in D_i. In either case firing the complement of the midpoint is legal (the only two crossing edges have distinct original endpoints each with a chip), giving chips at that midpoint. For an edge z_j y_{i,j}, the first half of the simulated complement-U_i fire places a chip on its midpoint. Thus the same degree-(k+b) divisor has positive rank on H.

For the large-gap lower bound, if a block's original donor and receiver are in different bags, the M internally disjoint length-two paths connecting them each cross some fixed link of the path between the bags; hence link adhesion >=M. Otherwise all original blocks are intact. Use the same centroid c and n_i as in Section 4. For every original donor pair in distinct components of T-c, its unique length-two path contributes a unit to width(c): if its midpoint is in the bag, count that vertex; otherwise at least one of the two graph edges has endpoints in different components and contributes one node adhesion. The charged vertices/edges for distinct pairs are disjoint, and none is an original vertex from a block. So the identical lower bound applies. Hence H has gon<=2k−1 and scw>=ceil(k²/4), proving the unbounded ratio for simple graphs.

For the nine-vertex example's subdivision, the same Section 2 argument works: indivisibility follows from six edge-disjoint paths; a two-versus-two link cut must cross at least one edge in each of the four distinct donor paths and two distinct paths from z to receivers opposite z. At the centroid, charge each crossing donor path one vertex or edge, and charge z or one of its crossing paths one further unit (all disjoint). Thus scw>=6 and gon<=5, already a simple counterexample. (We do not claim exact simple-graph gonality here.)

## 6. Source, novelty, and scope

Cenek, Ferguson, Gebre, Marcussen, Meintjes, Morrison, Ostermeyer, Ramakrishna, Weber, *Scramble number and tree-cut decompositions*, Art Discrete Appl Math 9(2), P2.05 (2026), [DOI 10.26493/2590-9770.1792.fb4](https://doi.org/10.26493/2590-9770.1792.fb4), §5, Question 5.1 asks whether scw(G)<=gon(G) for all graphs (their scope is connected finite loopless multigraphs). [Accepted manuscript indexed text](https://www.researchgate.net/publication/395056856_Scramble_number_and_tree-cut_decompositions) and [arXiv:2209.01459](https://arxiv.org/abs/2209.01459) confirmed 2026-11-30. Also independently listed as open in the 2025 KAM problem list [problems/2025.pdf](https://kam.mff.cuni.cz/~kamak/static/problems/2025.pdf). The source's quadratic scw/sn-gap example (Theorem 4.9) has gon much larger than scw because of permanently occupied bulb vertices. Our construction instead attaches each zero receiver to a shared center donor z_j, allowing the same k+b chips to fill any chosen block. The core idea is the explicit rank-one cut firing, not a prior scw/sn gap construction.

Dated targeted searches for "screewidth" "gonality" "counterexample", "Question 5.1", and the exact question found the original open problem, partition-divisor sufficient conditions, and related work, not a disproof. Positive scoped novelty evidence only; broader novelty and independent verification pending. No verified solution-count increment yet.

An exact subset-DP and reduced-divisor search independently found gon=5, scw=6 at k=4,b=1; the proof above does not rely on any computational enumeration. The search was originally negative on many random graphs; the structured construction is the decisive result. A finite Lean certificate can additionally check the divisor and cut counts, but the complete analytic proof already includes all tree decompositions and all equivalent divisors.
