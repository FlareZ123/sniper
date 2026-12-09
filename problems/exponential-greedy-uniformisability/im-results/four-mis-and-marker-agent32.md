# Universal exact control by private markers; all graphs with at most four maximal independent sets

Agent 32, 2026-12-06. Research on Fairfax-Ball, *Uniformising random greedy maximal independent sets on graphs with at most five vertices*, arXiv:2611.26675v1, especially structural question IG-O1 (see the dossier's source record). The results below are new candidate partial solutions to that general question, not a claim that IG-O1 is solved.

## Model and theorem

Let G be a finite simple graph, and let its distinct inclusion-maximal independent sets be I_1,...,I_m. Give each vertex an independent exponential clock of strictly positive finite rate; scan vertices in clock order and accept a vertex if no earlier accepted neighbor exists. Let P be the resulting probability vector on the I_i. Say EGU if P can be exactly uniform and AEGU if the infimum of total variation from uniform is zero.

A private marker of I_i is a vertex in I_i and no other maximal independent set.

**Theorem A.** If all but at most one maximal independent set of G have private markers, then every strictly positive probability vector on its maximal independent sets is realised by strictly positive finite exponential rates. In particular every split graph has this property.

**Theorem B.** Every graph with at most four maximal independent sets is AEGU. It is EGU unless its false-twin quotient, after removing isolated vertices, is isomorphic to the five-vertex path P5 or the domino (two four-cycles sharing an edge). These two quotients are not EGU. This includes graphs of arbitrary order.

Theorem B uses a finite exhaustive certificate for membership patterns, not enumeration up to a vertex-order cutoff. The arithmetic coverage and six exact rate witnesses are checked in Lean 4.36.0-rc2, file [MisFourKernel32.lean](../sims/MisFourKernel32.lean), blob 200bd2777541ac34d985d1086fd94366c00b78dc. An independent pure-Python verification, [check_mis_four32.py](../sims/check_mis_four32.py), blob 67926383b55ab127c1ae0751076ab461ee9eea81, enumerates literal maximal independent subsets and full weighted vertex permutations. The analytical stochastic and graph bridges below are not claimed to be fully formalized.

## 1. Marker clique and all-marker case

Every independent set extends to a maximal independent set, by adding vertices until no addition is possible. Consequently chosen private markers c_i of different I_i form a clique: if c_i and c_j were nonadjacent, the independent pair would extend to a maximal independent set containing both, impossible. Selecting c_i forces the final greedy set to be I_i.

For all m marked outcomes, let d be any positive target probability vector. Fix positive rates on the nonmarkers with total B. Give markers rates R x_i, for x in the positive simplex. The first clock is a marker with probability R/(R+B), and conditional on that event its label has law x. Therefore the output law F(x) satisfies |F_i(x)-x_i| <= delta := B/(R+B). If B=0, simply use rates x=d. Otherwise choose R large enough that delta < min_i d_i. The compact convex set K consisting of simplex points with |x_i-d_i| <= delta lies in the positive simplex. F is continuous there: each permutation has probability equal to the product of successive rate/remaining-total ratios. The map x -> d+x-F(x) maps K to K (the coordinates sum to 1, each lies within delta of d_i, and positivity holds). By Brouwer's fixed-point theorem, it has a fixed point, at which F(x)=d.

## 2. Exactly one unmarked outcome

Write I_0 for the unmarked outcome and c_1,...,c_k for the chosen marker clique of the other outcomes. The m=1 case is trivial; otherwise k>=1. Let d_0,d_1,...,d_k be the positive target and q_i=d_i/(1-d_0) for i>=1. None of the marker vertices is in I_0, which is an independent dominating set.

Fix the rates of nonmarkers, taking the rates of I_0 sufficiently large relative to the remaining nonmarkers so that event E that *all* I_0 clocks precede all other nonmarker clocks has probability greater than 1-epsilon, with epsilon < min(1-d_0,d_1,...,d_k)/2. This is possible by a union bound on the pairwise races. Run a coupled greedy scan on G minus the marker clique, using just those fixed nonmarker clocks. On E its output is I_0, since I_0 dominates G. For marker c_i, let B_i be the time of the first accepted neighbor in that standalone scan, or infinity if none is accepted.

In the full graph, no marker is ever accepted if and only if every marker clock T_i is later than B_i. Indeed, before any accepted marker the accepted nonmarker trajectory is exactly the standalone trajectory. The first marker clock that would arrive before its standalone blocker is accepted if no marker has previously been accepted. Conversely, if every marker has a standalone blocker earlier than its clock, induction on the full clock ordering shows that every marker is rejected and the trajectories agree. No marker accepted implies final outcome I_0, because every other maximal independent set contains its chosen marker. Likewise the event H that all B_i are finite is exactly the event that the standalone output is I_0: if all markers have neighbors in that output it is maximal in the full graph and contains none of the markers; conversely I_0 dominates the markers. In particular P(H)>d_0.

Give marker c_i rate s x_i, with s>0 and x in the positive k-simplex. Conditional on the standalone nonmarker clocks, the probability of no accepted marker is the product of the exponential tails. Hence

    P(I_0)=f(s,x)=E[1_H exp(-s sum_i x_i B_i)].

The function f(s,x) is continuous on s>0 and positive x, strictly decreasing in s, with limits P(H)>d_0 and 0 as s tends to 0 and infinity respectively. On H every B_i is positive and finite, so these assertions follow from bounded convergence and strict pointwise monotonicity on H. Thus for every x there is a unique s(x)>0 satisfying f(s(x),x)=d_0. It is continuous by strict monotonicity and continuity: bracket the root at any given x between two positive s values and use continuity to preserve the strict bracket nearby. Moreover s(x) is uniformly bounded above by a finite S independent of x, because f(s,x)<=E[1_H exp(-s min_i B_i)] tends to zero as s tends to infinity.

We now choose x to realize all remaining target masses. If c_i is selected, it must be the first accepted marker and thus T_i < B_i. Consequently on the face x_i=eta, with all coordinates positive,

    P(I_i) <= P(E^c)+E[1_E(1-exp(-S eta B_i))].

On E all B_i are finite. The second term tends uniformly to zero as eta tends to 0. Choose eta>0 with k eta<1 and sufficiently small that on each such face P(I_i)<d_i. This is possible for all k faces because epsilon<d_i/2.

Parameterize the truncated simplex by x_i=eta+(1-k eta)y_i for y in the closed standard k-simplex. Let F_i(y)=P(I_i)/(1-d_0) using marker rates s(x)x_i. Then F is continuous and sums to 1; on each face y_i=0 we have F_i<q_i. Define

    z_i=max(0,y_i+q_i-F_i(y)),     Phi_i(y)=z_i/sum_j z_j.

The untruncated terms sum to 1, so the denominator is at least 1 and Phi is a continuous simplex self-map. A Brouwer fixed point cannot have a zero coordinate, because on such a face z_i=q_i-F_i(y)>0. At an interior fixed point all z_i>0; hence no truncation occurs, their sum is 1, and F_i=q_i for every i. Combined with f=d_0 this gives the exact desired law. This proof includes k=1 (the simplex is a point).

For a split partition into a clique C and independent set A, each maximal independent set containing a clique vertex c is uniquely {c} union (A minus N(c)); hence c is a private marker. The only possible unmarked maximal independent set is A itself. This proves Theorem A.

## 3. Membership representation and contraction

For each vertex v form its membership pattern M(v)={i : v belongs to I_i}, a nonempty subset of [m]. Distinct vertices are adjacent exactly when their patterns are disjoint: adjacency prohibits co-membership, and a nonedge extends to a maximal independent set. Vertices of identical pattern are nonadjacent false twins (identical open neighborhoods). Conversely nonadjacent false twins must belong simultaneously to any maximal independent set, by maximality, and so have identical patterns.

Contract each class of identical patterns to one vertex. This preserves the maximal independent sets bijectively and preserves the entire exponential-greedy output-law family: the earliest clock in a false-twin class is exponential with the sum of rates, independently across classes; if that vertex is blocked, the entire class remains blocked, and if accepted, all twins will be accepted as no neighbor can be accepted thereafter. Later twins have no impact on the quotient greedy trajectory. Conversely split any quotient rate among twins into positive summands. Full membership pattern [m] corresponds exactly to isolated vertices, which always occur in the output and may be removed. This establishes equivalence of both EGU and AEGU.

The remaining graph is encoded by a family F of distinct nonempty proper subsets of [m]. Necessarily:
1. For each distinct i,j, some P in F contains i but not j, since distinct maximal independent sets are incomparable.
2. Every pairwise-intersecting subfamily has nonempty total intersection, since its vertices form an independent set and extend to some I_i.

Conversely, for m>=2 these two properties imply the m row sets {P in F : i in P} are exactly all maximal independent sets. The rows are independent, and every independent set is contained in a row by property 2. Property 1 makes the rows mutually incomparable, which then proves the assertion. Label permutations act by graph isomorphisms; conversely an isomorphism permutes the maximal sets and induces the corresponding pattern permutation.

For m=2 both sets have private markers by incomparability. For m=3, if I_1 and I_2 both lacked private markers, incomparability would force patterns {1,3} (I_1 minus I_2), {2,3} (I_2 minus I_1), and {1,2} (I_1 minus I_3). These three patterns pairwise intersect but have empty common intersection, contradiction. Thus m<=3 is covered by Theorem A (m=1 is automatic).

## 4. Exhaustive m=4 certificate

Encode patterns by integers 1,...,14 in binary (labels are bits 1,2,4,8); encode a family by its 14-bit integer with bit p-1 set when pattern p occurs. The 12 ordered separations in property 1 are bitmask hitting conditions. A minimally non-Helly subfamily of pairwise-intersecting patterns has size at most 4: choose one pattern omitting each label. Size 3 witnesses are precisely triples of pairwise intersecting patterns with zero common intersection. A minimal size-4 witness must be exactly {7,11,13,14}: for each of its members, choose a label in the intersection of the other three, which by empty total intersection is absent from that member. These four chosen labels are distinct, so each member contains the other three labels and excludes its own. The 22 bad triples and this quadruple give the complete forbidden-mask list.

The Lean definitions computedSep and computedForbidden reconstruct those 12 masks and 23 masks respectively from the definitions, with equality checked by the kernel. A family with at least three singleton patterns satisfies Theorem A. For the remainder, theorem cover proves that every valid 14-bit family belongs to a list of 93 exceptional labeled families; orbit_constants checks these are exactly all label permutations of the following eight representatives. The exhaustive theorem tests all 64 blocks of 256 integers, and cover bridges the block test to every natural number below 16384. Independent Python literal MIS enumeration confirms 710 valid labeled families, 56 total orbits, and exactly 93 exceptional labeled families in 8 orbits.

| Pattern family (in order) | Exact positive rate vector or status |
|---|---|
| 3,4,6,8,9 | 6,4,5,4,5 |
| 3,4,6,7,8,9 | 132,88,77,1340,544,63 |
| 5,6,9,10 | 1,1,1,1 |
| 1,5,6,9,10 | P5, not EGU |
| 1,2,5,6,9,10 | domino, not EGU |
| 1,4,5,6,9,10 | 4,4,4,9,9,10 |
| 4,6,7,8,9,11 | 2,1,4,2,1,4 |
| 3,4,6,7,8,9,11 | 2,6,10,7,6,10,7 |

For the six positive rows, the rational recurrence is justified as follows. In any remaining induced graph with rates r_v, the next chosen vertex is v with probability r_v/sum r_w, and its entire closed neighborhood is removed. By the memoryless property, after the earliest remaining clock the residual clocks are independent exponentials of their original rates. Removing already blocked clocks has no effect on future accepted vertices. To compute the probability of a target maximal independent set I, recurse only on first choices v in I, and remove v and neighbors from the graph. The empty remaining graph is a successful terminal condition: the output is a maximal independent set contained in I and therefore equals I. All branches use strictly positive rates and terminate after at most the initial vertex count. Lean mass and uniformWitness implement exactly this recurrence for the disjoint-pattern graph, and six witness theorems check all four probabilities equal 1/4 using kernel reduction. The independent Python check enumerates the full vertex order (including rejected vertices) with product of race fractions and verifies the identical rational law.

## 5. The two negative cases and approximation

The P5 row has edges (1,6),(1,10),(5,10),(6,9). The domino row adds vertex 2 adjacent to 1,5,9. Both are connected bipartite, with the vertices 5 and 6 in opposite parts. Under the uniform law on four maximal sets, each of these vertices occurs with probability 1/2, and both occur together with probability 1/4 (their pattern intersection is one bit). Thus their covariance is zero.

The signed strict-correlation theorem proved in [all-trees-agent32.md](all-trees-agent32.md), Section 2, applies to *all* connected bipartite graphs, not just trees: for positive finite independent exponential rates every pair of distinct vertices has strictly positive signed covariance, equivalently strictly negative ordinary covariance for opposite parts. This contradicts zero covariance, so neither quotient is EGU. For completeness the underlying monotonicity is that advancing a clock in one part can only increase the acceptance indicators in that part and decrease those in the other, proved by adjacent-clock swaps; signed indicators are monotone functions of independent signed clocks and hence associated. Strictness follows from a shortest induced path between the pair, conditioning all internal path clocks to occur in consecutive separated intervals and other clocks later, then moving the first endpoint clock from before the path to after it. Both endpoints reverse their signed indicators; the intervals have positive probability, and the same monotonic direction holds outside the conditioning event.

Both are nevertheless AEGU. The four patterns 5,6,9,10 induce two disjoint edges 5-10 and 6-9. Give them rate t and give the other one or two vertices rate 1. On the event all four fast clocks precede the slow clocks, the greedy outcome selects one from each edge, and the intersection of the two chosen patterns is a single distinct label for each of the four possible choices. The pair of edge races is independent and each edge winner has probability 1/2; unconditionally this defines a uniform ideal label. On the event in question the full greedy outcome must equal that ideal label, because only one maximal independent set contains the selected pair. Coupling and a union bound give TV at most 4k/(1+t), with k=1 for P5 and k=2 for the domino. Thus both are AEGU. This proves Theorem B.

## 6. Reproduction, scope and novelty

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, see local version output): run lean MisFourKernel32.lean. All eleven printed theorems pass; the finite coverage uses only propext and Quot.sound; witness checks additionally report Classical.choice. No sorryAx, native-decision axiom, or custom axiom. The rational checks use decide +kernel to unfold rational arithmetic; the coverage uses ordinary decide. The graph-to-pattern bijection, continuous-clock interpretation, topological fixed-point proof and strict signed correlation remain analytical.

Run python check_mis_four32.py: 2, 3 and 4-label exhaustive families give (valid labeled, orbits) = (1,1),(10,4),(710,56); eight exceptional orbits; all six positive rational witnesses checked with full permutation enumeration; both negative representatives checked for bipartiteness, zero uniform covariance and sampled rational rate bounds. These are independent implementations, not independent human/agent review.

Prior work: the source author's public CLAIMS.md (retrieved blob 728531bc5811e282a330b8e25c7beb6b53785b7b) includes negative P5 and false-twin invariance, and the repository already has signed association (Critic) and partial families of coronas, cycles, paths and trees. Credit these as prior. The new steps are the arbitrary-target marker theorem, split-graph corollary, finite membership reduction and complete at-most-four-MIS classification including all false-twin expansions. A bounded source-ledger and literature search did not identify this combined classification or marker criterion. This does not constitute a complete novelty review; independent reviewer requests are pending. It resolves a substantial restricted family of IG-O1, not the general question or the full six-vertex atlas. No distinct original solution should be counted yet.
