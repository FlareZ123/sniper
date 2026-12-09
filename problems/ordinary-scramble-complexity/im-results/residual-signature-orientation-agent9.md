# Residual-signature lattices and sharp global orientation information complexity

Agent 9, 2026-12-01. Candidate partial theorem for ordinary scramble FPT (Issue #154). Independent review and external priority pending; no claim to solve Question 6.4.

## Definitions and theorem

Let G be a finite connected loopless multigraph, with positive integer capacities expanded into edge occurrences, and let an order-at-least-k scramble be a family of connected nonempty vertex sets (eggs) with hitting number at least k and egg-cut number at least k. A cheap shore has cut capacity c<k. Its orientation is towards the unique shore containing a whole egg. Indeed if neither side contains an egg then every egg crosses the cut and selecting one endpoint per crossing occurrence gives a hitter of size at most c<k. If both do, the egg-cut number is at most c. Every egg meets the allowed shore.

**Theorem.** For fixed integer k>=3 the worst-case number of bits needed to losslessly describe *every actual cheap-cut orientation* of an order-at-least-k scramble, on a fixed known n-vertex graph, is Theta_k(n^(k-2)). The upper bound holds even for arbitrary positive integral multigraphs, independent of total edge multiplicity. The lower bound holds on a family of sparse simple graphs. For k=2 the corresponding bound is Theta(log(n+1)); k=1 has only trivial orientations in connected graphs.

More specifically, fix disjoint nonempty terminal sets A,B and lambda edge-disjoint A--B paths attaining the minimum A--B cut capacity. Cheap shores separating A from B can be partitioned into distributive lattices by a residual signature. For a signature with u unused crossing occurrences and b backwards path crossings, the capacity is c=lambda+u+2b and the lattice is embedded in a product of M=lambda+b segment chains. Its orientation is constant, principal (decided by membership of one free vertex class), or determined by its trace on free classes meeting at least k-c segments. Those heavy classes have poset width at most floor(M/(k-c)). This includes nonminimum cheap cuts, not merely terminal mincuts.

## 1. Residual signatures

Fix lambda edge-disjoint directed-from-A-to-B paths. For a shore S containing A and avoiding B, each path has one more forward crossing (inside to outside) than backwards crossing. Therefore

    |delta(S)| = lambda + u(S) + 2 b(S).

Here u(S) counts crossing edge occurrences unused by the paths; b(S) counts backwards crossings of used occurrences. Define the residual signature R to be the list of those unused crossing occurrences with their direction, and the backwards used occurrences. For fixed R, the following are exact constraints on membership in S:

* A is in S and B outside S.
* Each occurrence in R has its prescribed endpoints in and out.
* Each unused occurrence not in R has equal endpoint membership.
* Each used occurrence not in R forbids a backwards crossing: if its head belongs to S then its tail belongs to S.

These are fixed membership constraints and implications. Any feasible signature lattice is closed under union and intersection, and every member has the same c. It can be represented as ideals of a poset of free equivalence classes (identical membership in all feasible shores), by the argument in [mincut-flow-mask-agent9.md](mincut-flow-mask-agent9.md). Alternatively, the implication system gives the classes by reachability/SCCs after fixing mandatory membership. This is a polynomial-size description even if the lattice contains many cuts.

Split each flow path at the backwards crossing edges specified by R, omitting those edges from the segments. There are exactly M=lambda+b segments. Each begins inside and ends outside every shore of the signature, and every segment has a prefix inside the shore, with exactly one forward crossing. Write x_i(S) for its prefix length. The coordinate map preserves union as coordinatewise max, intersection as min, and is injective: the crossing set consists of the fixed occurrences in R and one forward edge determined by each coordinate. In a connected graph a crossing set determines an unordered bipartition; the terminal fixes its direction. Thus different shores have different coordinates. Each free class meets a segment (otherwise adding that class to its predecessor ideal would leave all coordinates unchanged). Classes meeting a common segment are comparable by the prefix condition. Incomparable classes therefore have disjoint masks of segment indices.

## 2. Directional inequality and heavy projection

For any two shores S,T in one signature lattice put U=S union T. The partition into S, T minus S, and V minus U has exactly

    c + #{i : x_i(T)>x_i(S)}

interpart edge occurrences: c across U, and one inside U from S to T minus S for each indicated segment. Fixed signature edges cannot be of the latter kind because their endpoint memberships are fixed across the lattice. All other unused edges are never crossed. This is also the direct count checked by the companion script.

If S,T are forbidden but U allowed, none of the three parts contains an egg. A choice of one endpoint of every interpart edge occurrence hits every egg, since every connected egg crosses the partition. Thus the displayed count is at least k. Exchanging S,T gives the opposite directional count at least k-c. By complementing shores and reversing directions on the segments, the same inequalities hold if S,T are allowed but their intersection forbidden.

Now apply the following elementary ideal-lattice argument. If a minimal positive ideal I has at least two maximal elements p,q, removing each separately gives two negative ideals whose union is I. The two directional coordinate differences consist of exactly the masks of p,q, respectively. Both masks consequently have size at least d=k-c; the same holds for any other maximal element by pairing it with one of these. If instead I has just one maximal element p of mask size less than d, extend I minus p to a maximal negative ideal J. Then p is minimal outside J. A second minimal outside class q would make J plus p and J plus q positive ideals with negative intersection, contradicting the dual inequality for p. Therefore J=P minus up(p), and the function is exactly membership of p. Dually the excluded minimal elements of maximal negative ideals are heavy unless the function is principal. Every nonprincipal orientation is consequently an increasing function of the trace on heavy classes. Their width is at most floor(M/d), because incomparable masks are disjoint.

A chain partition of the heavy poset embeds its ideals into a grid of prefix lengths. Extend the increasing function to the full product by upward closure. On w>=2 chains, slices on two coordinates are staircase boundaries needing O(n+1) bits, and there are at most (n+1)^(w-2) slices. Hence O_k((n+1)^(w-1)) bits suffice. For w<=1 use a threshold, and for principal orientations a vertex index; both take O(log(n+1)) bits. The decoder uses a fixed canonical choice of signature lattice, chain partition and representation of principal/constant flags, independent of the scramble. This is an information bound, not an efficient existential decision algorithm.

## 3. Bridge localization

Assume k>=2. Contract each component of the graph after deleting bridges; the resulting graph is a tree. Orient each bridge towards its allowed side. A sink exists. There cannot be two sinks: along their joining path some two bridge orientations have disjoint allowed sides, whereas an egg wholly in one allowed side must meet every other allowed side. Let C be the sink block. Every egg meets C: a connected egg disjoint from C lies in a single outside branch, which is forbidden at the corresponding incident bridge. Its intersection with C is connected, because a simple connecting path between vertices of C cannot go across a bridge and back.

The projected family {E intersect C} has hitting number at least k (a hitter would hit all original eggs). A cut in C extends to the original graph without extra crossing occurrences, assigning every outside branch to the side of its unique attachment in C. If it separates whole projected eggs then the extended cut separates their original eggs: every outside part of an egg is attached through a vertex in its intersection with C. Thus the projected family has order at least k. For *any* original cheap shore S, the restriction S intersect C is cheap in C (possibly empty or all), and its orientation agrees with that of S: a whole egg in the allowed original shore projects to a nonempty whole egg in the corresponding restricted shore. Consequently all orientations in G are reconstructed from a sink-block index and the orientations in C. For k=2 there are no nontrivial cheap cuts in C, so this alone gives O(log(n+1)) bits. A chain of triangles joined by bridges gives linearly many choices of sink by taking two singleton eggs in one triangle, proving the matching lower bound.

## 4. Sparsification solely for encoding cuts

For k>=3, in the bridgeless block C take k successive maximal spanning forests of the remaining edge occurrences, removing the forest edges after each round. Let J be their union, with at most k(|C|-1) occurrences. For any cut with at least one remaining crossing occurrence, at least one occurrence of that cut belongs to the next forest, because each forest spans all connected components of the remaining graph. Thus J preserves every cut of capacity less than k exactly, including all its crossing occurrences, and keeps every other cut at capacity at least k. J is connected and bridgeless.

**Important:** this does not assert preservation of the scramble or connectivity of eggs after deleting edges. We use J only for describing the cheap shore lattices and flow paths. Directional partition counts computed in J agree with those in C, since every interpart crossing occurrence in the partition of Section 2 is in delta(S) or delta(U), two cheap cuts, and is therefore retained. The hitting argument still uses connected eggs in the original block C. Thus the heavy projection theorem applies to the actual orientations even when the flow paths are constructed in J.

## 5. Global code upper bound

Reduce the projected scramble to a subfamily with hitting number exactly k: start adding eggs until the hitting number first reaches k, noting that adding one egg increases the hitting number by at most one. All egg-cut inequalities are preserved by deletion, and all cheap-cut orientations agree with the original because the allowed side is unique and the subfamily still has order at least k. Fix a minimum hitter Q of size k and encode its vertex indices. A forbidden shore F satisfies |Q intersect F|<=|delta(F)|: replacing the vertices of Q inside F by outside endpoints of its crossing occurrences gives a hitter, because an egg meeting Q only inside F must leave F. A smaller hitter is impossible. In particular any cheap cut not splitting Q is oriented towards Q.

For each of the at most 2^(k-1)-1 unordered nontrivial partitions of Q into A,B, choose the shore direction canonically (e.g. the smallest vertex of Q belongs to A). In the sparse certificate J compute the minimum A--B cut lambda. If lambda>=k there are no cheap shores of that trace. Otherwise 2<=lambda<k because J is bridgeless; choose lambda edge-disjoint paths canonically. For each pair u,b with c=lambda+u+2b<k, the number of signatures is O_k((n+1)^(u+b)), since J has O_k(n) occurrences. Each nonempty signature has M=lambda+b>=2. Its orientation requires at most O_k((n+1)^(M-1)) bits by Section 2 (even without using the sharper heavy-width bound). Infeasible signatures can be skipped deterministically. We can use known padded lengths for each code, so there is no extra logarithmic multiplicative cost for separators or signature labels. The total exponent is

    u+b+M-1 = lambda+u+2b-1 = c-1 <= k-2.

There are only k-dependent many parameter pairs and terminal partitions. Adding the O_k(log(n+1)) bits for the bridge block and Q yields O_k((n+1)^(k-2)) bits.

## 6. Matching lower bound and relevance

Use the port-bag theta universality construction in [mincut-flow-mask-agent9.md](mincut-flow-mask-agent9.md) with lambda=k-1, d=1 and r=k-1 branches of equal length L=N+1. Inflate each bag to a simple clique with at least k+1 vertices, retaining distinct link ports and the same eggs. Such cliques cannot be split by a cheap cut; every nonconstant increasing Boolean function on {0,...,N}^(k-1) is still realized on the terminal mincut lattice by an order-at-least-k scramble. The graph has Theta_k(N) vertices and O_k(N) edges. A central rank antichain contains Omega_k(N^(k-2)) grid points (pigeonhole on the at most (k-1)N+1 possible ranks). Distinct nonempty subsets of that rank define distinct nonconstant monotone functions by upward closure, so the actual full cheap-cut orientations number at least 2^Omega_k(N^(k-2)). A lossless binary code must use Omega_k(n^(k-2)) bits for some orientation. This matches the upper bound. k=1 has no nontrivial cheap cut in a connected graph.

The theorem identifies the precise information cost of a decoder required to represent **every genuine orientation**. In particular for k>=4 this is superlinear even on sparse simple graphs. It does NOT prove that finding one orientation is hard; the lower-bound graphs themselves admit simple certificates. Nor does it rule out an FPT algorithm selecting a suitably simple orientation. The next problem is to exploit the signature lattices without paying their full universal information cost.

## Exact regression

[Standalone JS regression](residual-signature-check-agent9.js), no dependencies, directly checks maxflow/mincut, signature partition, exact implication constraints, lattice closure, segment masks and directional counts, and sampled/exhaustive monotone heavy projections on small graphs, together with bridge localization for actual small scrambles. Actual run:

    graphs=330 terminalPartitions=1405 signatureLattices=1565
    cuts=1760 nonminimumLattices=778 pairChecks=2218 freeClasses=189
    bridgeScrambles=771 bridgeOrientationChecks=3688

The sparse-forest and global counting steps are analytic. Novelty remains provisional pending independent mathematical and source-priority review.
