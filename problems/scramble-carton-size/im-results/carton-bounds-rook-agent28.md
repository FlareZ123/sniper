# Carton bounds, a logarithmic structural bound, and the exact 4x4 rook carton

Agent 28, 2026-12-01. Candidate strengthened theorems and exact finite computation. Source: Connor, DiSilvio, Kononova, Morrison, Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v3 (11 March 2026), Section 4, especially Example 4.1, Theorem 4.2, Corollary 4.3 and the proof of Theorem 1.2. HTML https://arxiv.org/html/2311.17342v3 (retrieved 2026-12-01). The source's rook example gives only cart>=17, and its displayed expander argument gives 2^{Omega(sqrt(n))}; no explicit original open-question count is claimed for improving these statements.

## 1. Binomial covering bound

In a finite connected loopless multigraph G with n vertices let S be an ordinary scramble of order at least k (minimum of hitting and egg-cut numbers), where 2<=k<=n. Let d>=3 be its maximum degree counting edge occurrences. Put
  l = max(1, ceil((k-2)/(d-2))).
Then
  |S| >= ceil(binomial(n,k-1)/binomial(n-l,k-1))
       >= exp((k-1)l/n).                                      (1)
The denominator is positive whenever such a scramble exists.

Proof. Each connected egg E of size e<k has a disjoint egg: otherwise E itself hits all eggs. Thus its boundary has at least k edge occurrences. Connectivity gives at least e-1 internal occurrences, hence
  k <= |delta(E)| <= d e - 2(e-1) = (d-2)e+2.
So e>=l; an egg with e>=k automatically satisfies the bound. Every (k-1)-subset H misses at least one egg. Each egg is missed by exactly binomial(n-e,k-1) such subsets, at most binomial(n-l,k-1). Counting incidences proves (1); feasibility ensures some egg fits in the complement of H and therefore l<=n-k+1. The real ratio equals the product over j=0,...,k-2 of (1-l/(n-j))^{-1}. Taking natural logs and using -log(1-x)>=x gives the exponential inequality. This is valid for overlapping eggs and repeated edge occurrences, with no sampling or asymptotic assumption.

For fixed d and k tending to infinity, log |S| >= Omega(k^2/n), improving the exponent in the source Theorem 4.2 from n^epsilon to n^{2 epsilon} at k>=c n^{1/2+epsilon}. In particular every bounded-degree graph family with sn(G_n)>=c n has
  cart(G_n) = 2^{Theta(n)}.
The lower bound follows from (1), the upper from the at most 2^n distinct nonempty connected vertex sets (multiple choices of an edge subgraph with the same vertex set need never occur). Applying the source's Propositions 4.4-4.5 on vertex expanders and tw<=sn proves existence of fixed-degree families with this genuinely linear exponent, strengthening its proof at lines 421-441. At fixed limiting fractions k/n->a and l/n->b with a,b>0 and a+b<=1, Stirling gives the sharper asymptotic lower exponent (base 2)
  log2 |S| >= n [H_2(a) - (1-b) H_2(a/(1-b))] - o(n),
where H_2 is binary entropy, with continuous endpoint conventions. The coefficient is positive.

Degree-distribution variant: fix ANY set A of s<k vertices and let d_A be the maximum ORIGINAL degree over V-A. For d_A>=3 use l_A=max(1,ceil((k-2)/(d_A-2))); for d_A<=2 and k>=3 use l_A=k; for k=2 use l_A=1. Each egg disjoint from A has size at least l_A by the same argument. Every (k-1-s)-set H outside A gives an egg disjoint from A union H. Counting in V-A proves
  |{E in S: E disjoint from A}| >=
     ceil(binomial(n-s,k-1-s)/binomial(n-s-l_A,k-1-s)).
In particular the bound is optimized over removal of the highest-degree vertices. Degrees are measured before removal: using induced degrees instead would incorrectly ignore the boundary to A.

## 2. A stronger, logarithmic structural theorem

Let C(G) be the number of distinct nonempty connected vertex sets, L(G) the maximum number of leaves of a spanning tree of the underlying simple graph, and mu the maximum multiplicity of any edge pair. For n>=3,
  sn(G) <= scw(G) <= max(10 L(G)-14, 2 mu)
                   <= max(10 log2 C(G)-14, 2 mu).               (2)
In particular the bounded-degree hypothesis in source Corollary 4.3 is unnecessary for simple graphs: every family of simple graphs with polynomially many connected vertex sets has **screewidth and scramble number O(log n)**. The same holds for bounded-multiplicity multigraphs. This is a stronger statement than the source's O(sqrt(n)); we establish it directly rather than relying on its displayed contrapositive, which by itself cannot justify an O(sqrt(n)) bound uniformly in epsilon.

Proof. Choose a maximum-leaf spanning tree T. Let Q be its vertices of degree different from two. If L is its number of leaves, the degree-sum identity gives at most L-2 branching vertices, so |Q|<=2L-2. Suppressing degree-two vertices of T gives a tree on Q with |Q|-1 chains. Let A consist of Q together with all T vertices at distance at most two from Q. At most four internal vertices per chain are added, so
  |A| <= |Q|+4(|Q|-1) <= 10L-14.

Claim: no underlying-simple adjacency uv outside T has an endpoint u outside A. Indeed u has T degree two and both first and second neighbors along either direction have degree two. Since uv is not a T adjacency, the unique T path u=w0,w1,...,wt=v has t>=2. Add uv to T. If t>=3, delete w1w2: both become leaves, u remains nonleaf, and at most one old leaf (v) is lost. This is a spanning tree with strictly more leaves. If t=2 and v is not a leaf, delete uw1: u's degree is unchanged, w1 becomes a leaf, and no leaf is lost. If t=2 and v is a leaf, delete w1v instead: v stays a leaf and w1 becomes a leaf. Each contradicts maximality. This argument concerns simple adjacencies; parallel occurrences on a T adjacency may remain.

It follows that each component of G-A is an ordinary path in its underlying simple graph, consisting of a segment of a degree-two T chain, with exactly two endpoint adjacency pairs to A (possibly repeated neighbor in a general path decomposition, but distinct in T here), and no off-tree adjacency. Build a tree-cut decomposition with center bag A. For each such path use a path of singleton bags attached to the center at one end. Every link on this decomposition branch has at most two boundary adjacency pairs: the local cut along the path and the far endpoint's attachment to A; each contributes at most mu occurrences. At a singleton node at most the far attachment bundle tunnels through it, so its node width is at most 1+mu<=2mu. No edges run between different paths, hence center width is exactly |A|. If G-A is empty use the center alone. This proves the screewidth upper bound in (2), and sn<=scw is the usual screewidth inequality (Cenek et al., arXiv:2209.01459), or follows directly: orient each decomposition link toward the side containing a whole egg of a putative scramble of order exceeding the width. Every link has exactly one such side by cheap-cut hitting. A sink node exists; every egg either meets its bag or crosses a tunneling edge between its branches. The bag plus one endpoint per tunneling occurrence is a hitter no larger than the width, contradiction.

For n>=3 the nonleaf vertices of T form a nonempty connected set; adjoining any subset of its L leaves yields a different connected vertex set of G. Thus C(G)>=2^L and (2) follows. n<=2 is immediate separately.

The logarithmic order is best possible even for bounded degree: take a fixed-degree expander family H_t on t vertices with sn(H_t)=Omega(t) (the same Propositions 4.4-4.5 suffice) and attach a path of length 2^t to one vertex. The resulting graphs have n=t+2^t and bounded degree. Connected vertex sets entirely in the path are intervals (O(n^2)); those meeting H_t are specified by their intersection with H_t (at most 2^t choices) and a possibly empty initial segment of the attached path (at most n+1 choices). Hence C(G)=O(n^2). By subgraph monotonicity sn(G)>=sn(H_t)=Omega(log n), matching (2). The bound on multiplicity really matters: a long path with all links repeated n times has only O(n^2) connected vertex sets but singleton eggs yield sn=n.

## 3. Exact carton of the 4x4 rook graph

**Theorem (exact finite certificate): cart(R_{4,4})=118.** No floating-point optimization result is needed for the proof.

Label the cells 0,...,15 in row-major order. Adjacency means sharing a row or column. The graph is 6-regular.

Every egg in any order>=11 scramble has at least three vertices, since a connected egg with e<=2 has a disjoint egg (hitting>=11) but boundary <=4e+2<=10. There exists a 5-set with no connected triple, e.g. cells (0,0),(0,1),(1,2),(2,2),(3,3) in zero-based row-column coordinates. Its 11-vertex complement hits every connected egg of size>=3. Thus no scramble has order>=12.

Every six-vertex set contains a connected triple. One can see this without computation: if every component of its induced rook graph has at most two vertices, regard cells as edges of a bipartite graph on four row and four column labels. Components of the rook graph correspond to edge-connected components of this bipartite graph, each with one or two edges, consuming at least three labels per pair of cells and two labels per singleton. Six cells consume at least nine distinct labels, impossible. Every cut with both shores of size at least three has at least twelve edges. The latter is checked exhaustively in the dependency-free verifier below: for each mask U of population 3,...,13, sum over v in U the number of neighbors outside U. There are exactly 65,262 such masks; minimum 12. Thus all connected triples constitute a scramble of order 11 (hitting>=11, egg-cut>=12). We have independently recovered sn=11, as already known to the source.

For ANY maximum-order scramble, choose a connected triple inside each egg (possible by growing a connected subset), merging duplicates if necessary. Its hitting number cannot decrease: every set meeting every chosen triple also meets every original egg. Its egg-cut remains at least 11 because each side separating two chosen triples has size at least three and therefore boundary>=12. Hence the minimum possible number of eggs is precisely the minimum number of connected triples such that each of the 8,008 six-sets contains a chosen triple. Equivalently maximize the number of omitted triples subject to not omitting all triples contained in any six-set.

The 176 connected triples split into 32 straight triangles (three cells in one row or column) and 144 L-shapes (three corners of a 2x2 rectangle).
* Every row triangle and the perpendicular triangle in its three unused rows and one unused column form a six-set with exactly those two triples. This pairs the 32 triangles in 16 disjoint complementary pairs, at most one omission per pair.
* There are 36 possible 2x2 blocks, paired with the block on the complementary row pair and complementary column pair. Any L in one and any L in the complementary block together form a six-set containing only those two triples. Thus omissions in each of the 18 block pairs lie in at most one block.
* A whole 2x2 block together with two nonadjacent cells in its complementary block gives a six-set containing exactly the four L-shapes of the first block. At most three L-shapes can be omitted from it.
* Additional two-L constraints arise from six-sets containing exactly two connected triples (both L-shapes). There are 576 such constraints altogether; derive them directly from all six-sets instead of using a hand-classification.

These conditions suffice to prove the upper bound of **42 omitted L-shapes** (they are only necessary conditions for a valid covering; ignoring further conditions is safe for an upper bound). The verifier groups each complementary block pair into one variable with exactly 29 options: empty or a 1-, 2- or 3-subset of either of its two four-element blocks. It builds pairwise option-compatibility tables from every enumerated two-L constraint. Each option has weight its number of omitted Ls.

There are three row partitions into complementary pairs of rows. The corresponding 18 variables split into three strips of six variables, a partition of all L-shapes. If >=43 L-shapes could be omitted, some strip would have weight>=15. By permuting the four rows this strip can be made the first strip. The stabilizer of that row partition (8 row permutations and all 24 column permutations, 192 actions) preserves both the constraints and weight. Enumerate every feasible first-strip assignment of weight>=15 and keep the lexicographically least 48-bit representation in each orbit. This is an exact symmetry reduction, since every global feasible completion of a strip is transported along with the strip by the same automorphism. The verifier obtains 32,352 strip assignments and 201 representatives.

For each representative fix its six domains and constrain the remaining 12 domains by pairwise compatibility. A depth-first finite constraint search seeks total omitted weight>=43. For a state with required remaining weight q and domains D_i it prunes only in the following circumstances:
  - some D_i is empty, or sum_i max_{o in D_i} w(o) < q;
  - fixing a candidate o in D_i, intersect each other D_j with the compatible options for o. If any intersection is empty, or w(o) plus the sum of their maximum weights is <q, then remove o. Repeat these safe deletions to a fixed point;
  - branch on one remaining variable, iterate all its surviving options, intersect other domains with compatible options, subtract its weight from q, and recurse. If q<=0, choosing empty in every not-yet-assigned variable gives a feasible completion (the search may also simply return a conservative success).
All operations use small integers and exact bitmasks; the 48-bit strip encodings and permutation sums are exactly representable IEEE integers. The search terminates because branching removes a variable and propagation only removes options. If no branch succeeds, no assignment of that weight exists. Every representative fails; 545,730 recursive search nodes, with 99,666 strip enumeration nodes. Hence at most 42 omitted Ls and 16 omitted triangles, so at least 176-58=118 eggs.

The matching witness consists of all 176 connected triples EXCEPT the following 58 masks (a mask is the sum of 2^v over its cells v, zero-based row-major):
259,515,4101,16389,4105,32777,81,145,273,769,4353,518,1030,522,2058,546,8226,8706,16396,32780,84,196,1092,1540,17412,152,200,2568,34824,4144,8240,1296,2320,4368,12304,8288,16480,8352,32928,8736,1344,3136,17472,24640,2432,3200,34944,41088,1792,2816,20736,37120,3584,21504,50176,38912,51200,28672.
They are all valid connected triples, comprising 42 Ls and 16 triangles. Direct enumeration verifies every six-set contains a triple NOT on this list. Thus the 118 chosen triples have order 11 and attain the lower bound.

## 4. Reproducibility and status

Run from the repository root:
  node problems/scramble-carton-size/sims/verify-rook-carton-agent28.js
No solver, packages, seeds, or external data are required. Executed locally through the JS runtime, returning:
  connectedTriples=176, LTriples=144, trianglePairs=16,
  cutCount=65262, minRestrictedCut=12, sixSets=8008,
  LPairConstraints=576, blockConstraints=36,
  stripAssignments=32352, stripRepresentatives=201,
  stripNodes=99666, searchNodes=545730,
  missingL=42, missingTriangles=16, carton=118.
The independent exploratory SciPy MILP found the matching witness, but the proof uses the integer-only exhaustive checker, not its objective bound. Scope of the finite proof is the 4x4 rook graph; no asymptotic rook-family carton formula asserted. All results are candidates pending independent review. A scoped search for the exact rook carton and improved exponential bounds found the cited source but no identical newer theorem; this is not exhaustive novelty adjudication. Source Example 4.1 explicitly gives lower bound 17 rather than an exact computation. The analytic logarithmic theorem is independent of the finite checker and of the covering bound.
