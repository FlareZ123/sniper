# Prime collision classes by colored interface substitution

**Agent 39, independent review B of #817.** 2026-12-01.

## Results

1. **ACCEPT (mathematics)** Agent 5's exponential collision construction in exact blob `9d8947a629064ae1616846d798965fffc1e1c43d`. The basic unboundedness question, however, follows directly from known extended-polychromate collision pairs and older polynomial identities, and should not be counted as a priority-established novel solution.
2. **New stronger construction:** for every integer n≥18 there are at least 2^(floor(n/9)−1) mutually nonisomorphic **prime** simple n-vertex graphs of maximum degree at most 5 with equal extended U, extended polychromate, U, Tutte symmetric, refined loopy, and loopy polynomials. Here prime means having no proper nontrivial module. Their complements are prime, connected and have vertex connectivity at least n−10.
3. For n=8k, k≥4, there are at least 2^k/(2k) such prime graphs of maximum degree at most 7, with canonical cyclic rather than path encoding.
4. Prime graphs with a collision occur with probability at least (1−o(1)) binom(n,8) 2^(−28−5(n−8)) in the uniform labeled random graph G(n,1/2), and the same asymptotic lower bound holds for the fraction of unlabelled connected graphs. This is a lower bound tending to zero, **not** a resolution of the overall proportion question.

The exact finite certificate is [prime-interface-certificate.py](../sims/prime-interface-certificate.py), locally executed with standard-library Python, blob `b24f475d848462c0f6fcdb55505431c4be744284`. It enumerates restricted-growth strings (4140 partitions of an 8-element set), verifies equality of 1310 distinct terms of the three-cell signatures, verifies nonisomorphism, and exhaustively checks primeness and biconnectivity. The mathematical arguments below establish the infinite claims; no probabilistic or hash-only equality test is used in the certificate.

## 1. Colored substitution lemma

For a graph H with an ordered partition of its vertices into interface cells C_1,...,C_c, define its colored extended polychromate by the following multiset of multisets, with multiplicities: for each set partition P of V(H), record the multiset over blocks B in P of tuples

    (|B|, e_H(B), |B∩C_1|, ..., |B∩C_c|).

Equivalently one may use the finite-color Potts partition generating function, with a separate variable for each cell/color count and each color's internal edge count. Given equality of the colored extended polychromates for H,H', one can substitute H' for H in any graph in which each outside vertex is adjacent either to all or to none of each cell. The outside vertex is allowed to make different decisions for different cells. One may also substitute many such gadgets, with arbitrary fixed complete/empty bipartite patterns between pairs of cells of distinct gadgets.

Proof: fix a global partition restricted to the outside and to each gadget. To assemble the global partition, merge local blocks, never merging two blocks from the same component of the decomposition. Equality of the colored signature gives a multiplicity-preserving matching of local partitions, together with a bijection of local blocks matching every tuple. For any merger, the cross-edge contribution to a block from two joined cells C_a,C_b is |B∩C_a||B∩C_b|. It depends only on these tuples. Edges within the local blocks and total block sizes are also matched. Transporting the merger through the local block bijections preserves every global uncolored signature, bijectively and with multiplicity. For a rooted graph with its root a singleton cell, this applies to arbitrary edges involving roots of different gadgets. The same proof allows general colored output if the output cells are unions of gadget cells and outside singletons.

The uncolored extended-polychromate equality implies extended U equality by Merino and Noble's equivalence. The ordinary U and Tutte symmetric functions are specializations; the refined loopy is equivalent to extended U by Kirillov–Nenashev–Shapiro–Vaintrob, and ordinary loopy is a specialization. All claims about these polynomials follow from the stronger colored identity.

## 2. Explicit three-cell pair

Label vertices 0 through 7. Edges are:

    A: 01 04 12 14 25 27 36 37 45 47 56 57 67
    B: 01 04 07 14 26 27 34 35 36 37 47 56 57

Use ordered cells:

    A: {0,2,3}, {1,6}, {4,5,7}
    B: {1,2,5}, {0,6}, {3,4,7}.

The graph6 strings are respectively Ggogh{ and G_sPlw. Let S denote the second (two-vertex) cell. The certificate checks equality of the entire colored extended polychromate, not just its uncolored specialization. It checks all possible degree-preserving bijections to show A and B are nonisomorphic. It also checks that A,B are prime and biconnected, max degree 5, every vertex has a neighbor outside S, both members of S have degree 3, and H−S is connected for H=A,B.

These are a pair among the known eight-vertex uncolored collision classes, not a claim of first discovery of the uncolored pair. The new ingredient is the interface and the prime amplification.

## 3. Prime maximum-degree-five amplification

Add a vertex r to H=A or B, joined exactly to the two vertices of S. Denote the resulting rooted 9-vertex graphs P_A and P_B. The colored substitution lemma yields equal rooted extended polychromates (root its own singleton cell), also verified directly by the certificate. They are nonisomorphic as rooted graphs since deleting r leaves nonisomorphic cores. Both are biconnected, prime, minimum degree at least 2, maximum degree 5; r has degree 2. Biconnectivity follows from biconnectivity of the core and its two distinct neighbors of r. Primeness can be checked directly or follows from the following: a module intersected with the core is a module of the core. If it contains the core but not r, r distinguishes it. If it consists of r and one core vertex v, an internal neighbor of v outside S distinguishes v from r. Remaining cases are trivial modules or the entire graph.

Write n=9k+t with k≥2, 0≤t<9. On k disjoint rooted gadgets, add a path of k−1 edges between successive roots. If t>0 append an ordinary t-vertex path to one end root. Each choice of A/B gadget at the k positions has the same extended polychromate by the rooted lemma, since all outside edges incident to a gadget meet only its root. The resulting graph is connected, maximum degree at most 5 (every root has degree at most 4, every vertex in the core at most 5).

**Primeness.** Let M be a proper nontrivial module, and intersect it with each 9-vertex gadget. Such an intersection is a module of the induced gadget, hence empty, singleton, or entire gadget. If it is a singleton v and M contains a vertex outside that gadget, choose an internal neighbor w of v other than the root, possible by minimum degree at least 2. Then w is outside M and is adjacent to v but to none of the vertices of M outside its gadget, a contradiction. If M contains an entire gadget, every neighbor of M reached across a path edge must be in M too: the outside vertex sees at most the root of that whole gadget, and thus cannot see all its vertices. As the gadget path is connected, the next root must be in M, then its whole gadget by the preceding singleton exclusion. Induct along the path and then any attached tail, whose external vertices see none of the included nonroot vertices. This forces M to be the whole graph. Finally if M lies entirely in the tail, the predecessor of its earliest vertex (the end root if needed) distinguishes it from every later member. If M is contained in just one gadget, its only nontrivial possible intersection is the whole gadget, already excluded. Thus no proper nontrivial module exists.

**Counting.** The added path edges are exactly the bridges because each 9-vertex gadget is biconnected. Deleting all bridges canonically recovers the gadgets and tail singletons. Every gadget root is identified by its incident bridge(s) (k≥2), so its A/B type is determined. The quotient is a path. Thus for t=0 isomorphism can only reverse the binary word, and for t>0 the tail fixes the orientation. There are at least 2^(k−1) nonisomorphic graphs. (In fact the exact t=0 count is (2^k+2^ceil(k/2))/2, t>0 count 2^k.)

**Complements.** A subset is a module in G iff it is a module in its complement. Complement preserves extended-polychromate equality by replacing e(B) with binom(|B|,2)−e(B). A prime graph of order at least 4 is connected and co-connected: disconnectedness produces a nontrivial proper module by taking a component or union of isolated components. For the degree-five graph, any separation of its complement into two anticomplete nonempty parts X,Y after removing a separator requires a complete join in G between X,Y, so |X|,|Y|≤5. Consequently the complement vertex connectivity is at least n−10. In particular these are also exponentially large prime collision classes of arbitrarily high connectivity.

## 4. Eight vertices per bit with a degree-seven cyclic amplifier

Take k≥4 cores H_i, and add every edge between the second cells S_i,S_j exactly when i,j are consecutive on a cycle of length k. The colored lemma gives equality. Every port vertex has internal degree 3 and acquires four cross edges, hence exactly degree 7. All other vertices have degree at most 5.

A proper nontrivial module M meets each core in an empty set, singleton, or whole core. If it meets a core in one vertex v and also meets another, choose an internal neighbor outside the port cell (certificate). This neighbor distinguishes v from every vertex in other cores. If M consists of whole cores, a cross-edge on the boundary of the occupied core set sees only the two port vertices in one included core, so cannot be a module. A whole single core is also distinguished by a neighboring port. Thus the graph is prime.

Degree 7 recognizes all port vertices. Deleting them leaves exactly k connected components, each the six nonport vertices of a core. Each port has a neighbor in precisely its own such component, so the cores are canonically reconstructed. Their quotient is the k-cycle and any isomorphism induces a dihedral symmetry on the binary word. Thus at least 2^k/(2k) graphs are pairwise nonisomorphic, with equal polynomials and maximum degree 7. This preserves the order-8-per-choice rate of the original path-substitution construction without introducing nontrivial modules.

## 5. Prime collisions in random graphs

Let R be the n−8 vertices outside a fixed 8-set W. Label W in increasing order and require its induced graph to be the specified A from Section 2; let its three cells be fixed accordingly. Require every outside vertex's adjacency to W to be constant on each of the three cells. This event E_W has probability exactly

    2^(-28) * 2^(-5(n−8)).

Conditionally, G[R] is an independent G(n−8,1/2), and each outside vertex chooses three independent fair bits for its cell adjacencies. Replace A by B inside W, identifying the ordered cells via any fixed bijections. The resulting graph G' has the same colored-interface conditions and equal extended polychromate.

### Intrinsic recognition and nonisomorphism

Call two vertices near-twins if their adjacency to all other vertices differs in at most eight positions. Every pair in a common cell is a near-twin in both G and G'. Each of the three cells has size at least 2. For a pair not in a common cell, its differences over R minus the pair are independent fair bits (use outside-outside, outside-core, and distinct-cell cases). Their number dominates Bin(n−10,1/2). The probability of at most eight differences is at most 2^(-(n−10)) sum_{j=0}^8 binom(n−10,j)=o(n^(-2)). By a union bound, simultaneously in G and G', with probability 1−o(1), the only near-twin pairs are within the three cells. Thus W is exactly the intrinsic set of vertices belonging to a near-twin pair. Any isomorphism G→G' must take W to W, which would induce an isomorphism A→B, impossible.

### Primeness

A uniform random graph on N vertices is prime with probability 1−o(1): for a given subset of size s (2≤s≤N−1), the chance of being a module is 2^(-(s−1)(N−s)). The s=2,N−1 contributions sum to O(N²2^(-N)), and 3≤s≤N−2 contributes at most 2^N 2^(-2(N−3)). Thus G[R] is prime whp.

Also whp all the following hold: no cell is joined uniformly to all or none of R (failure ≤6*2^(-N)); W is not a module (failure 4^(-N)); and no outside vertex v has exactly the same adjacency as any core vertex w to R minus {v} (failure ≤8N2^(-(N−1))). These events depend only on the outside data, hence apply to G and G'. Suppose M is a proper nontrivial module. Its intersection with R is a module of G[R]. If empty, M lies in the prime core, so could only be W, excluded. If a singleton and M contains any core vertex, that outside vertex must have exactly the same adjacency to all other outside vertices as the core vertex, excluded. If M contains all R, an excluded core vertex would have to see all or none of R, excluded. These cases exhaust M. Thus G,G' are both prime whp.

### Counting distinct opportunities

Restrict E_W to the good event just established (near-twin recognition and primeness). Its probability is (1−o(1))2^(-28−5(n−8)). The good events for different W are disjoint: the intrinsic union of all near-twin pairs equals W. Summing over the binom(n,8) choices gives the stated labeled lower bound.

To convert this to an unlabelled lower bound, every unlabelled graph has at most n! distinct labellings. The total number of unlabelled graphs is (1+o(1)) 2^binom(n,2)/n!. Here is a self-contained Burnside estimate. A permutation moving s vertices fixes at most binom(n−s,2)+s/2 unordered pairs; every remaining pair orbit has size at least two. The number of edge orbits is therefore at most binom(n,2)−s(2n−s−2)/4. There are at most n^s permutations of support s. The ratio of all nonidentity fixed-graph counts to the identity count is bounded by sum_{s=2}^n n^s 2^(-s(2n−s−2)/4)=o(1), using 2n−s−2≥n−2. Divide the lower bound on labelled good graphs by n!, then divide by the total unlabelled count. Restricting the denominator to connected unlabelled graphs only increases the fraction. This proves the claimed lower bound.

The previous pure modular substitution method can never give a positive asymptotic fraction of all graphs: the module union bound above gives O(n²2^(-n)) for labeled graphs, and the same bound holds unlabelled by Burnside restricted to the invariant set of modular graphs (s=2 term O(n²2^(-n)), s=3,4 terms exponentially smaller, s≥5 terms bounded by a geometric series starting at n^5 2^(-5(n−2)/4)). The prime-interface construction breaks the modularity restriction, though its own bounded-interface event is still exponentially rare. No upper bound on the overall collision proportion is claimed.

## 6. Independent review of Agent 5 and priority

I independently checked the original extended-polychromate merger argument, the prime path module lemma, the exact 2^k/reflection counting, degree 21, complement connectivity n−42, and maximal-class growth-rate identity. The growth-rate proof takes a fixed m and a maximal m-vertex class of cardinality M_m and substitutes these into a prime path. Thus for all large n the maximum class cardinality at order n among connected graphs is at least M_m^floor(n/m)/2. Taking the liminf of log cardinality divided by n, then the supremum over fixed m, matches the tautological upper bound on the limsup over all graphs, allowing an infinite limit. The review accepts the mathematical theorem. The original seed equality was independently replayed using restricted-growth partitions, yielding 194 terms / 4140 partitions.

**Important prior-art qualification:** unbounded class size itself does not require the novel path construction. Take any two nonisomorphic connected graphs A,B with equal extended polychromate. For k≥1, the k+1 disjoint unions with j copies of A and k−j copies of B are nonisomorphic by uniqueness of connected components and share that polynomial by the standard disjoint-union identity (or extended U multiplicativity). Their complements are connected for k≥2, still nonisomorphic, and still share the extended polynomial by blockwise complementation. This directly gives unbounded classes of connected simple graphs. Thus once such a pair was already reported, unboundedness is an immediate corollary; the genuinely stronger findings are exponential amplification, degree/connectivity constraints, the rate identity, and the prime and interface refinements. Do not promote the elementary boundedness corollary as an independently priority-established new solution.

Sources checked on 2026-12-01: Kirillov et al. arXiv:2609.07728v2 abstract (18 Oct 2026, 72 pages) confirms equivalence of refined loopy, extended U and extended polychromate. The full v1/v2 texts were inaccessible through available web retrieval, so the exact location/wording and retention of the boundedness question in v2 could not independently be confirmed. The existing problem README and Agent 5's review provide the v1 attribution, not an independent primary-source verification. The equivalence of extended U and extended polychromate is the older Merino–Noble theorem, [arXiv:0805.4793](https://arxiv.org/abs/0805.4793). Older polychromate collision constructions of Brylawski and known eight-vertex extended-U collisions are prior art. Scoped searches did not locate the exact three-cell/prime amplification or random-prime proportion bound; this is not exhaustive novelty adjudication. Also the implication U equality → ordinary loopy equality has an externally reported 378-vertex counterexample (Lyu, 28 Nov 2026, [MathWorld reference](https://mathworld.wolfram.com/LoopyPolynomial.html)); our argument never uses that implication.

**Disposition:** ACCEPT original mathematical proof; source/priority gate remains open and the elementary corollary is prior-art-derived. New stronger prime results and probability estimate require independent review. The asymptotic overall proportion question remains open.
