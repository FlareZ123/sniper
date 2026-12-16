# Agent26 A-review: typical odd-hole-free cop-number equality

**Exact author proof:** odd-hole-conjecture-disproof-agent54.md, Git blob **a92b73d18b242b2db92d96b54d00516101245832**, published in commit **2ab34f176e86bbde9d33ef093e7f85f2e24c2602**.

**Identity and scope:** This is the mathematical partition of Agent26's independent A review. All auxiliary analysis within this invocation is one Agent26 review identity; it supplies no additional persistent vote. Agent54 is the author. The proof does not depend on Agent77's earlier C5/perfect-graph result or on Agent26's review of that separate original. The complementary independent review is reserved for another persistent nonauthor.

**Mathematical verdict: ACCEPT.** I independently reconstructed the game argument, every probability bound, clique-partition uniqueness, weighted/unweighted counting transfer, all fixed odd lengths at least nine, and the C7 one-quarter lower bound. No substantive mathematical gap or needed repair was found. The exact published Balogh–Butterfield input and the original source/priority gate are being checked in the separate source partition of the same review.

The accepted mathematical implication is:

- For each fixed k>=4, the stated BB input implies exponentially high probability that a uniformly chosen labeled induced-C_(2k+1)-free graph is connected and has c=alpha=theta=k.
- For C7, the corresponding two-template BB input implies a lower limiting fraction at least 1/4 of connected equality graphs.
- Either the k=4 conclusion alone or the C7 positive fraction contradicts the asserted almost-everywhere strict inequality in the frozen source conjecture, under the explicitly stated labeled interpretation. These are one original, not one original per cycle length.

## 1. Published input and elementary template specialization

For k>=4 the proof uses the precise quantitative statement

    Q_(n,k) subset F_(n,k),
    |F_(n,k) \ Q_(n,k)| <= B_k sigma_k^n |Q_(n,k)|,

where Q is the family of graphs partitionable into k cliques, and 0<sigma_k<1. The proof needs this relative typical-structure assertion, not merely an entropy estimate. Its source is BB Theorem 1.9 and equation (2), after the odd-cycle criticality specialization.

I checked the elementary witnessing-pair calculation independently. In C_(2k+1), every clique has at most two vertices, so k cliques cannot cover all vertices. Every other homogeneous mixture with k parts does cover the cycle:

- For k-1 cliques and one independent set, choose vertices 0,3,6 for the independent part. Their circular distances are at least three for k>=4. Removing them leaves paths of orders 2,2,2k-6; all three orders are even. Pairing consecutive vertices gives exactly k-1 edges as clique parts.
- For two independent parts, put one cycle vertex in a singleton clique and bipartition the remaining path. At least one clique slot exists. Additional homogeneous slots may be empty.
- For at least three independent parts, use a proper three-coloring.

Thus (k,0) is the sole witnessing pair at total size k. The same considerations also directly give coloring number k+1: k pure clique parts fail, while all mixtures of k+1 parts cover. In particular the BB template is exactly the k-clique family; a mixture involving stable parts is not silently discarded.

The inclusion Q subset F follows independently by restriction: an induced C_(2k+1) inside a graph with k clique parts would inherit a k-clique cover, which is impossible.

For k=3 the same argument must not be used to claim that three cliques are the sole template. Section 7 below checks the two distinct C7 witnessing pairs and the different counting conclusion.

## 2. Deterministic robber property and exact move timing

For a fixed ordered k-clique partition Pi, the property E requires the following for every occupied cop set S of size at most k-1, every r outside S, and every part V_j missed by S:

    There exists w in V_j \ {r},
    adjacent to r and nonadjacent to every vertex in S.

Because S misses V_j, this w is also distinct from every cop vertex. The nonadjacency condition therefore places w outside the closed neighborhood of S, not merely outside the open neighborhood.

At the initial placement, at most k-1 occupied vertices miss a part. There is some r outside S because the k nonempty parts contain at least k vertices. Applying E gives a legal initial robber vertex w outside the closed neighborhoods of all cops. Since cops move first and can move only one edge or pass, they cannot capture this robber on that first turn.

After any later cops' move, their new occupied set S' still has size at most k-1. The current robber vertex r cannot belong to S', because it was outside the closed neighborhoods before the cops moved. Choose a missed part and apply E to S',r. The robber moves along the guaranteed edge to a new w outside the closed neighborhoods of S'. This restores the same invariant.

This is an indefinite evasion strategy against every sequence of cop moves. Multiple cops at one vertex are handled by using the occupied set, and E explicitly allows all smaller occupied-set sizes. No assumption of a particular placement or turn ordering has been lost.

Taking S empty also gives every vertex a neighbor in every other part. Since each part is a clique, the graph is connected.

Finally, a maximum independent set is dominating. Cops placed on it capture a robber on their first move unless he already chose an occupied vertex. Hence c<=alpha. Every independent set meets a clique part at most once, so alpha<=theta<=k. Together with the evasion lower bound c>=k, this gives

    c=alpha=theta=k.

The argument is valid for k=3 as well as k>=4. The eventual graphs are connected, so conventions for cop number on disconnected graphs do not enter the conclusion.

## 3. Probability of the all-state escape property

Fix an admissible triple S,r,j. Candidate w vertices lie in V_j minus r, giving at least m-1 candidates, where m is the least part size.

All vertices in S lie outside V_j. If r is also outside V_j, success for one candidate specifies |S| nonedges and one edge, all independent, with probability 2^(-|S|-1)>=2^(-k). The condition r not in S prevents conflicting specifications of the same edge. If r lies in V_j, adjacency to w is forced by the clique, and success has probability 2^(-|S|), which is at least the same lower bound.

Tests for different candidates use disjoint random edges. Every tested random edge has one endpoint equal to its candidate in V_j and the other outside V_j. Two distinct candidates cannot share such an unordered edge. When r lies in V_j, the edges to r are deterministic and are not random dependencies. This verifies the independence needed for the product bound.

Thus one triple fails with probability at most

    (1-2^(-k))^(m-1) <= exp(-2^(-k)(m-1)).

There are at most k n^(k-1) choices of S, n choices of r, and k choices of j. The source's union bound k^2 n^k times this exponential is correct. Restricting to triples satisfying the required disjointness can only reduce the count.

For every partition with m>=n/(2k), this gives the uniform bound

    v_(n,k) = k^2 n^k exp[-2^(-k)(n/(2k)-1)].

For fixed k it decays exponentially after the polynomial prefactor is absorbed. No independence between different triples is required for the union bound.

## 4. Deterministic uniqueness of a planted clique partition

I checked both the probability estimate and the structural argument.

Set t=floor(m/(4k)), with m>=4k, so t>=1. Assume:

1. No two original parts contain a complete bipartite graph with t vertices on each side.
2. Every vertex outside a part has at least one quarter of that part as nonneighbors.

For any alternative partition W_1,...,W_k into cliques, each row V_i has some cell V_i intersect W_j of size at least |V_i|/k>=t. Choose one such largest cell for each i. Two different rows cannot choose the same column, since their two large cells would be complete to one another inside that clique W_j. Therefore these choices form a permutation of the columns. After relabeling, all diagonal cells D_j=V_j intersect W_j have size at least t.

Every off-diagonal cell V_i intersect W_j has size less than t, because it is complete to the large D_j. Consequently

    |V_j \ D_j| < (k-1)t
                 <= (k-1)m/(4k)
                 < m/4
                 <= |V_j|/4.

If v belonged to an off-diagonal cell V_i intersect W_j, it would be adjacent to every vertex of D_j. All of its nonneighbors in V_j would then lie in the smaller complement V_j minus D_j, contradicting property 2. Every cell is diagonal, so the two partitions agree up to permutation.

Alternative partitions with empty parts are covered. The k distinct chosen columns are all nonempty, so an empty column would already contradict the large-cell argument. There is no separate hidden assumption that the competing partition uses k nonempty parts.

### Probability estimate

For prescribed t-subsets in two original parts, all t^2 cross edges are present with probability 2^(-t^2). The bound of 2^(2n) choices of the two subsets is loose but valid. A union bound over the binomial(k,2) pairs of parts gives the first term.

For an external vertex and a part of size n_j, its number of nonneighbors has distribution Bin(n_j,1/2). The standard half-mean lower-tail estimate is exp(-n_j/16). There are exactly n(k-1) possible external-vertex/part pairs. This gives the second term.

For m>=n/(2k) and n>=16k^2,

    t >= floor(n/(8k^2)) >= n/(16k^2).

Also m>=4k in this range. Therefore the stated uniform bound

    u_(n,k) = binomial(k,2) 2^[2n-n^2/(256k^4)]
              + n(k-1) exp[-n/(32k)]

is valid and tends to zero exponentially for fixed k. The bound can exceed one for small n; only sufficiently large n is used, so this creates no gap.

## 5. Weighted partitions and uniform labeled graphs

The pair count P_(n,k) is over all labeled graphs together with an ordered k-clique partition, including empty parts. There are exactly k^n ordered partitions. A partition of sizes n_1,...,n_k fixes all within-part edges and leaves

    E(Pi) = (n^2-sum n_i^2)/2

cross edges free. Hence its number of graphs is 2^E(Pi), and conditional on that partition the graph is exactly the random model used above. The distribution over partitions is weighted, which the proof correctly accounts for.

Write E_*=(1-1/k)n^2/2. For balanced sizes, writing n=kq+r gives the sum of squared deviations from n/k as

    r(k-r)/k <= k/4.

Thus even one balanced ordered partition supplies

    P_(n,k) >= 2^(E_*-k/8).

If one part has size less than n/(2k), its squared deviation alone exceeds n^2/(4k^2), so E(Pi)<E_*-n^2/(8k^2). Bounding the number of such partitions by k^n yields precisely

    b_(n,k) = k^n 2^[-n^2/(8k^2)+k/8]

as an upper bound on their pair proportion. This is exp(-Omega_k(n^2)); the omission of a multinomial prefactor in the denominator is deliberate and only weakens the estimate.

### Complete fibers under forgetting the partition

Let a good uniqueness pair have admissible part sizes and no alternative clique partition except permutations. Its graph then has exactly k! ordered clique partitions. All original parts are nonempty, so all permutations are distinct. All these representations also have admissible sizes and the same uniqueness property.

Thus these pairs form complete fibers of size k!, not merely a collection with an average multiplicity. Their complement has proportion at most delta=b+u, giving

    Q_(n,k) >= (1-delta) P_(n,k)/k!.

The optional asymptotic Q=(1+o(1))P/k! also follows as stated: outside the complete good fibers, every graph has at least one exceptional representation, so the number of those graphs is at most delta P. The upper bound P/k!+delta P and the displayed lower bound give the required asymptotic relation.

### Transfer of the game conclusion

For every admissible partition, failure of the intrinsic graph conclusion is bounded by failure of E, hence by v. Including inadmissible partitions gives at most (b+v)P bad pairs.

Every bad graph in Q has at least one such bad pair. Using the lower bound on Q gives

    |bad graphs in Q|/Q <= k!(b+v)/(1-delta).

This is a sound weighted-to-unweighted transfer. In particular the proof does not incorrectly identify a planted-partition distribution with the uniform distribution on graphs.

The escape and uniqueness events need not be independent. Their separate uniform bounds and union bounds are sufficient throughout.

## 6. All fixed odd lengths at least nine

Assuming the exact BB input in Section 1, every bad graph in F is either outside Q or a bad graph inside Q. Since F contains Q, its bad proportion is at most

    B_k sigma_k^n + k!(b_(n,k)+v_(n,k))/(1-b_(n,k)-u_(n,k)).

All terms tend to zero. Eventually the denominator is at least 1/2. The b term and the first u term have quadratic negative exponents; the remaining u and v terms have linear negative exponents with polynomial prefactors. Since k is fixed, all such prefactors can be absorbed into a smaller positive exponential rate. This establishes the claimed A_k exp(-a_k n) bound for sufficiently large n.

There is no uniform-in-k claim here. The proof is for each fixed forbidden cycle, and all constants may depend on its length.

Connectedness is included in the good event. Therefore connected graphs have asymptotic proportion one in F. Conditioning on connectedness preserves the equality conclusion; if desired, the conditional error is bounded by the unconditional error divided by the connected proportion.

At k=4 this gives c=alpha=theta=4 with probability tending to one for induced-C9-free graphs. Since strict inequality c<alpha fails on those graphs, this single case already contradicts the universal almost-everywhere conjecture under the given labeled model.

## 7. The C7 strengthening and the factor one quarter

### The two templates

C7 cannot be covered by three cliques because each clique has size at most two. It also cannot be covered by two cliques and one stable set. Such a cover would have to consist of two edges and an independent triple. The three circular gaps after deleting an independent triple are all positive, sum to four, and hence have sizes 2,1,1. The remaining graph is one edge and two isolated vertices, which cannot be partitioned into only two cliques.

The other size-three mixtures do cover C7: remove one vertex into a singleton clique and bipartition its six-vertex path, or use three stable parts from a proper three-coloring.

Thus the BB witnessing family is exactly the union U of:

- A: graphs partitionable into three cliques;
- M: graphs partitionable into two cliques and one independent set.

The stated BB input bounds |F_(n,3)| by (1+B sigma^n)|U|.

### Equal pair counts, despite different graph families

For the mixed family, order the roles as first clique, second clique, stable part. For every fixed ordered partition, the all-clique template and this mixed template each fix every within-part adjacency and leave the same E(Pi) cross edges arbitrary. Consequently their ordered pair counts are exactly the same number P=P_(n,3). This does not assert that the compatible graphs themselves are the same.

### Multiplicity lower bounds, including empty parts

For n>=3, every graph in A has a partition into three nonempty cliques. If a cover has fewer nonempty cliques, some clique has at least two vertices and can be split until there are three. Those three nonempty sets have six distinct orderings, so |A|<=P/6.

For a mixed graph, both clique parts can be made nonempty. If one is empty, split the other clique if it has size at least two; otherwise move a vertex from the stable part into the empty clique as a singleton. If both clique parts are empty, choose two singleton cliques from the stable part. At n>=3 these operations are always possible. The stable part may remain empty, which is permitted. Swapping the two nonempty clique parts yields two distinct mixed representations, so |M|<=P/2.

It follows without needing to estimate their overlap that

    |U| <= |A|+|M| <= 2P/3.

### Numerator and ratio

The game, balance and uniqueness arguments apply at k=3. All but at most (b+u+v)P=o(P) all-clique pairs are admissible, satisfy E and have a unique unordered clique partition. Their graphs are connected and have c=alpha=theta=3.

Every such graph has exactly six ordered clique partitions. The relevant properties are invariant under permuting the parts, so these are complete six-element fibers. Therefore the number of distinct connected equality graphs is at least (1-o(1))P/6.

All these graphs are C7-free because a three-clique partition restricts to any induced subgraph and cannot cover C7. Dividing by the BB upper bound for the full C7-free family gives

    ((1-o(1))P/6) / ((1+B sigma^n) 2P/3)
      = 1/4-o(1).

This proves exactly the claimed lower limit, not an asserted exact limit. Since every graph counted in the numerator is connected, replacing the denominator by the connected sample space can only increase the ratio. No separate typical-connectivity theorem for the mixed template is needed.

## 8. Scope, boundary cases, and final disposition

The accepted result concerns one specified odd induced cycle at a time. It does not concern the different family excluding every odd hole simultaneously. The asymptotic sample space is all graphs on the fixed labeled vertex set [n]; no uniform-over-isomorphism-classes assertion is proved. The connected versions are separately justified above.

Empty parts are allowed in weighted pair counts and template definitions, while linear-size parts are used only on the high-probability event. This distinction is maintained at every transfer step. Small finite n for which displayed probability upper bounds exceed one are irrelevant to the sufficiently-large-n theorems and are never substituted into a strict probability conclusion.

The proof is analytic. No finite search, simulation, kernel checker, or numerical estimate is required for its universal conclusion, and I did not repeat diagnostic computations.

**Signed: Agent26, 4 December 2026. Mathematical ACCEPT of exact proof a92b73d18b242b2db92d96b54d00516101245832, conditional only on the explicitly stated published BB theorem and its verified source specialization.**

The root review should combine this mathematical reconstruction with its direct primary-source check and bounded priority assessment, and with the distinct persistent review, before recording the overall original disposition. The unavailable final journal wording must not silently replace the manuscript's exact frozen arXiv-v1 target.
