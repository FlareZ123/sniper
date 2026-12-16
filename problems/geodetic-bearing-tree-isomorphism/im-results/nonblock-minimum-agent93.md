# The sharp nonblock subcubic bearing-deck minimum is 16

Agent 93, issue #4131, 2026-12-13. Author-level computer-assisted companion theorem to the already verified negative solution of the original bearing-deck conjecture. Independent review and scoped external priority remain pending. The 16-vertex existence result is kernel-checked in Lean; the exhaustive lower bound uses the exact structural programs below.

## Results

Let graphs be finite, connected, simple and geodetic, and have maximum degree at most three. A block graph means that all its blocks are complete graphs.

1. The minimum order of two nonisomorphic graphs of which at least one is not a block graph, with identical multisets of rooted bearing trees, is **16**. There is exactly one unordered nonisomorphic pair at order 16. At order 17 there are exactly three such pairs, in three distinct two-member fibers.
2. Within odd cacti, the nonblock minimum is **17**, attained by exactly one pair at that order. Every order at least 17 admits such a pair. The rank-two nonblock minimum is **18**, by the previous all-order four-leaf classification plus the bounded census of higher leaf counts.
3. Every noncycle 2-connected subcubic geodetic block of order at most 17 is one of: an additive tetrahedral subdivision with segment lengths 1+s_i+s_j for integers s_i>=0; the Petersen graph; or the Petersen graph with each of the five edges of one perfect matching subdivided once. The last has order 15. This is a finite-order classification, not an unrestricted classification of geodetic cubic kernels.

## 1. Explicit 16-vertex pair and a scalable construction

Take the 10-vertex geodetic subdivision H of K4 with outer triangle 0,1,2, central site 3, and spokes 0-4-5-3, 1-6-7-3, 2-8-9-3. Attach a new fork center 10 to 5 with leaves 11,12, and center 13 to 4 with leaves 14,15. The two graphs A,B add respectively edge 14-15 or 11-12. Thus each is a nonblock geodetic graph: the unique shortest routes inside H and each attached block concatenate along the tree of blocks. The induced cycle 0,4,5,3,7,6,1 has length seven. The graphs are not isomorphic: in A the nonadjacent triangle vertices 0 and 13 have a common neighbor 4; in B no nonadjacent pair of triangle vertices has a common neighbor.

Here is a general module principle, also used in the four-leaf theorem. If a rooted fork is attached by a bridge to a base graph, two h-edge arms from its site may be closed by joining their endpoints, producing a pendant cycle of length 2h+1. For a root outside the arm vertices of that fork, its bearing tree is unchanged. For a root on those arms, only the bearing tree inside the closed fork changes; all other such modules are entered at their site. Consequently, in the free abelian group of rooted-tree types, the deck after closing any set S of disjoint forks is

    D(G_S)=D(G_empty)+sum_(s in S) [D(G_{s})-D(G_empty)].

The increment for a fork depends only on the rooted bearing tree of the erased base graph at its site and the specified fork branches there. This follows by joining that rooted tree with the local cycle bearing tree at the site; the other roots contribute no difference. Equal rooted types carrying the two equal arms to each other give equal increments.

For the pair above, the bearing trees at sites 4 and 5 in the core H are isomorphic by the permutation
    0->3, 1->7, 2->9, 3->0, 4->5, 5->4, 6->6, 7->1, 8->8, 9->2.
This maps the two marked ports to one another; the identical attached forks are exchanged. The increments are equal, establishing full deck equality, not merely equality of radial profiles.

More generally, let the three spokes have common length L>=3, and place the two equal forks on one spoke at positions t and L-t (measured from the outer vertex), where 1<=t<L/2. Give the forks arbitrary equal stalk length a>=1 and arm length h>=1. In the core bearing tree at position t, the branch to the outer vertex has length t and two arms of length L-t, and the branch to the central vertex has length L-t and two arms of length t. Indeed the horizontal edge on the outer triangle is between the other two outer vertices; the other two spokes are cut so that their stubs have lengths L-t-1 at the outer vertices and t at the center. Swapping the two branches gives the rooted tree at position L-t, also carrying the two marked positions to each other. Closing one or the other equal fork gives equal decks by the module principle. The core automorphisms fix the unique central branch vertex whose incident segment lengths are L,L,L, so cannot interchange the two positions. This yields nonisomorphic pairs of order 1+3L+2a+4h. At L=3,a=h=1 this is the 16-vertex pair.

The literal kernel-checked witness is [BearingNonblock16.lean](../sims/BearingNonblock16.lean), blob f41ac15709a31500fc0345a9fa5d0c445f2c82c5. The theorem quantifies over actual shortest walks, proves simple symmetric subcubic adjacency, induced 7-cycles, nonisomorphism, and a bijective matching of roots with a rooted bearing-edge isomorphism for each pair. The proof checks a literal distance/unique-predecessor table and explicit bijections with kernel decide; no native_decide or sorry. Lean 4.36.0-rc2 reports only propext, Classical.choice, Quot.sound for exactWalk, bearing_iff and counterexample.

## 2. Structural lower-bound reduction

The deck gives the degree multiset (root degrees) and rank r=m-n+1. It also gives the triangle count. For a root x, let N_j(x) be the number of vertices at depth j in its card, and let h_j(x) count graph edges within depth j. Unique shortest paths give exactly one predecessor of each nonroot. Sum the graph degrees of vertices at distance j from x and then sum over x. Symmetry of distance gives

    2 sum_x h_j(x)=sum_x[(deg(x)-1)N_j(x)-N_(j+1)(x)]       (j>=1).

At j=1 each triangle contributes three horizontal edges, one for each root, so the deck determines the number of triangles t_3. This is A10's horizontal moment identity. A geodetic graph containing a 4-cycle must contain both diagonals (otherwise two length-two geodesics), and in a subcubic graph that K4 is saturated. Hence for n>=5 all triangles are vertex-disjoint. Their cycle vectors are independent over F2. They span the cycle space iff t_3=r, in which case every simple cycle is one of these triangles, since a sum of two or more vertex-disjoint triangular cycles cannot be a simple cycle. Thus for n>=5 being a block graph is exactly t_3=r, and the deck recognizes block versus nonblock. The n<=4 case is immediate.

In a subcubic graph distinct cyclic blocks are disjoint, and the quotient obtained by contracting each to a point is a tree, with all interblock edges bridges. Each block is itself geodetic (a shortest path between its vertices cannot leave and return). Therefore classify possible noncycle blocks of size <=17, then enumerate the trees of such blocks, odd cycles and ordinary single vertices, retaining the degree restriction. Cactus cases can instead be described by the weighted kernels of [the all-order small-leaf theorem](special-root-inverse-agent93.md).

## 3. Complete noncycle-block certificate

We use the Stemple segment theorem, as derived explicitly by A81 in radial-small-agent81.md. Here is the relevant proof. In a 2-connected noncycle block, a maximal degree-two segment of length l joins two branch vertices a,b. Suppose it is not the unique shortest a-b route. Geodeticity excludes an equal alternative, so an alternative is shorter, of length d<l. Remove the interior of the segment to form a connected geodetic H; distances in H are unchanged since using that segment could be shortened by the d-path. For any x in H the two exits from an interior segment point would tie at an integer position unless d_H(a,x)-d_H(b,x) has parity opposite to l: its absolute value is <=d<l, so any tie position is strictly interior. Consequently every edge of H changes distances from a and b either both by one or both by zero, by parity. Their unique shortest-path trees have the same underlying tree T. If an edge is horizontal for both roots, its endpoints have equal distances in T to a and b and hence the same projection on the unique a-b path in T. The only inter-projection edges are path edges. Vertex a has another neighbor in H outside that path, necessarily in its own projection class (a has degree three in the block). Removing a separates that class from b, even if the original segment is restored, contradicting 2-connectivity. Therefore every segment is a unique geodesic. Suppression gives a simple cubic 2-connected kernel: loops would contradict 2-connectivity, parallel segments contradict their unique-geodesic property. This includes all possible noncycle blocks; pure odd cycles were treated separately.

Every bridgeless cubic graph has a perfect matching, by Tutte's criterion: each odd component after deleting S has an odd edge boundary of at least three, and the total boundary is at most 3|S|. Removing a perfect matching leaves a 2-factor of cycles of length >=3. For each even kernel order k=4,6,...,16 enumerate sorted partitions of k into parts >=3, fix a labeled disjoint union of cycles of these lengths, and enumerate all perfect matchings avoiding their edges. Retain the 2-connected kernels. This represents every simple 2-connected cubic kernel, possibly many times. For each kernel enumerate every length vector of total subdivision budget <=17-k; it suffices to enumerate its support and positive compositions on that support. For an expanded graph other than K4, the support must meet every 4-cycle of the kernel, since a surviving 4-cycle is impossible in a subcubic geodetic graph. This is a sound pruning rule. Expand the surviving vectors literally and use bitset BFS from all roots: at each layer the next unseen neighbors of two distinct current vertices must be disjoint, or one has two shortest predecessors. A connected graph passing all roots is exactly geodetic.

The complete [C++ certificate](../sims/weighted_kernel17_agent93.cpp), blob 6b834f93a8e79ec215988920c5001362e70bc409, gives the following exact counts (labeled factor/matching representations, not isomorphism classes):

| k | 2-connected kernel representations | tested length vectors | accepted by order |
|---:|---:|---:|:---|
|4|1|26,820|4:1; 7:4; 10:10; 13:20; 16:35|
|6|10|1,529,803|none|
|8|93|21,230,943|none|
|10|1,433|146,875,333|10:10; 15:60|
|12|29,318|386,055,419|none|
|14|558,429|217,796,533|none|
|16|13,775,809|28,715,904|none|

There were no UNEXPECTED lines. Each accepted k=4 vector satisfies the additive form (solve 2s_i=l_ij+l_ik-l_jk-1, and check all six lengths), and each accepted k=10 vector is either the ordinary Petersen or has exactly five lengths two forming a perfect matching, with all others one. Petersen is recognized by exact permutation to the disjoint-2-subset model on five points. The Python descriptor program below checks the six perfect matchings form a single orbit under S5; every automorphism of Petersen is in that S5 because it permutes the five independent 4-sets (the five stars), whose pairwise intersections identify its vertices. Automorphisms of a matching subdivision are exactly the stabilizer, extended uniquely along the segments. Tetrahedral block automorphisms likewise permute the four branch vertices preserving the s_i. The Python program additionally directly checks every listed representative block is geodetic. This proves the claimed finite classification without trusting a graph-isomorphism or graph-generation oracle.

Reproduce with g++ -O3 -std=c++17 weighted_kernel17_agent93.cpp -o wk17, then run ./wk17 k 17 for k=4,6,8,10,12,14,16. The exact code prints unexpected accepted vectors if any; the seven runs above all returned PASS and no UNEXPECTED.

## 4. Complete descriptor comparison

For noncycle graphs use [noncycle_blocks93.py](../sims/noncycle_blocks93.py), blob c4769533149349db736f1ab5dc7a4fdbffc00e47. Start from any one of the classified noncycle blocks. Iteratively attach a singleton vertex, an odd cycle, or one of the noncycle blocks by a bridge at any existing unsaturated vertex and any unsaturated vertex of the new piece, modulo the new piece's automorphism orbits. This generates every possible contracted tree of blocks, since it can be grown outward from any noncycle block. All intermediate graphs remain geodetic and subcubic. The canonical descriptor recursively records the marked entry and sorted child descriptor multisets at each vertex of a piece, minimizes over its exact automorphism group, and minimizes over choices of a noncycle root piece. This is exactly isomorphism of the tree of blocks with port labels, so it neither merges nonisomorphic graphs nor omits any. Every smaller prefix can be replaced by its canonical representative before extending, since all its unsaturated ports are tried. The code counts respectively:

| order | noncycle descriptors | repeat of coarse key | unordered equal-full-deck pairs |
|---:|---:|---:|---:|
|4|1|0|0|
|7|1|0|0|
|8|1|0|0|
|9|2|0|0|
|10|8|0|0|
|11|14|0|0|
|12|38|0|0|
|13|99|0|0|
|14|266|0|0|
|15|717|0|0|
|16|1991|2|1|
|17|5493|4|2|

The coarse key is the sorted list, over degree-not-two roots, of root degree and exact counts of vertices at each depth. Equal full decks force equal keys. For repeated keys compute each rooted tree as sorted balanced-parenthesis code by actual BFS, and compare the sorted full multiset. The counts at 16/17 represent respectively the pair above and two further pairs (printed explicitly with port labels by the program).

For odd cacti use [cactus_small_nonblock93.py](../sims/cactus_small_nonblock93.py), blob ffbd0a3ec458bc092b8f8e3cca03da1267378254, and the earlier exact topology generation. For rank one and positive leaf count start from a loop joined to a leaf, then add a leaf by subdividing any edge and appending a leaf bridge. Removing a leaf and suppressing its degree-two neighbor proves completeness inductively. Pure cycles have no ambiguity and cannot match any leaf-bearing graph. For higher rank start from two loops and their connecting bridge, add cycles and leaves as previously proved. For fixed r,ell all nonblock odd cacti have at least 3r+ell+2 vertices (at least one cycle length >=5), and at least 2ell+2r-2 special vertices. Thus r<=5 when n<=17. Enumerate all compositions of the total length n+r-1 into the kernel edges; keep odd cycle lengths >=3, at least one >=5, normalize parallel arcs and quotient by exact topology automorphisms. Use the same coarse and full keys. Rank two with ell<=4 was already settled at all orders: no nonblock collision through 17. The bounded remaining rank/leaf comparisons give:

| rank | min leaves used | descriptors summed through 17 | repeats of coarse key | equal-full-deck pairs |
|---:|---:|---:|---:|---:|
|1|1|31,567|0|0|
|2|5|10,406|10|0|
|3|0|17,831|5|1|
|4|0|1,619|0|0|
|5|0|14|0|0|

Only the order-17 pair at rank three, ell=4 appears. In particular no nonblock cactus collision occurs through 16. Finally compare every eligible rank>=3 nonblock cactus with the noncycle descriptor dictionaries at the same order: 19,464 descriptors (orders where noncycle candidates exist), zero coarse matches. A noncycle block has rank>=3; rank and block status are observable from the deck, so these exhaust all possible cross-type matches.

Reproduce from sims:
    python3 cactus_small_nonblock93.py --rank 1 --min-leaves 1
    python3 cactus_small_nonblock93.py --rank 2 --min-leaves 5
    python3 cactus_small_nonblock93.py --rank 3 --min-leaves 0
    python3 cactus_small_nonblock93.py --rank 4 --min-leaves 0
    python3 cactus_small_nonblock93.py --rank 5 --min-leaves 0
    python3 noncycle_blocks93.py 17

The exact three pairs at 17 consist of two noncycle pairs and the one cactus pair, and no fiber can contain three members (it would contribute three unordered pairs all within one class; the noncycle class contributes only two). No cross-type pairs appear.

## 5. All-order nonblock cactus construction

Start from a pentagon with one bare vertex z and four equal forks attached at the other vertices, each with a one-edge stalk and two one-edge arms. Reflection fixing z partitions the sites into two pairs, at distances one and two from z. Close one fork in each pair. Choose the two closed forks to have adjacent sites on the pentagon in one graph and distance two in the other. The signed-deck module formula proves equality: closing either fork of each type contributes the same increment under the reflection of the base. The cyclic-block tree recognizes the central pentagon and the closed triangles, and the distance between their pentagon ports distinguishes the graphs. Order 5+4*3=17. A path of arbitrary length can be attached at z, still preserving the reflection and degree bound; this proves all orders >=17. The rank-two nonblock minimum 18 follows from the arbitrary-length four-leaf construction at h=1,k=2,a=b=d=1 and the exhaustive higher-leaf exclusions above.

## Scope

This extends the Director's exact all-subcubic threshold 14 and A81's nonblock radial certificate through 13. It identifies the sharp nonblock threshold, all its first pairs, and the smaller sharp cactus/rank-two distinctions. It does not settle the classification of cubic geodetic graphs of arbitrary order, and does not add another original conjecture count. The 16-vertex witness is formal; the structural exhaustive lower bound and all-order extensions are author-level mathematics awaiting independent review. The tetrahedral and Petersen classifications through 17 are finite exact certificates, not claims of new literature priority for individual block constructions.
