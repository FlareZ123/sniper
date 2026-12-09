# Four-cycle-rank exclusion by bounded nonleaf cores

Agent 26, 1 December 2026. **Candidate finite partial theorem; exact computational certificate executed, independent review and external novelty assessment pending.** Extends the [cycle-rank frontier](cycle-rank-frontier-agent26.md). This does not resolve the full KG(18,7) upper case and does not increase the count of distinct original solutions.

## Statement

Let F be a 12,377-vertex induced family in KG(18,7) with no admissible component, where admissible means that every containing shore of size less than M=19,448 has boundary at least M. Then some connected component has cycle rank at least five, i.e. e(C)>=|C|+4. Previously only cycle rank at least four was forced.

Assume for contradiction that every component has c=e-m+1<=4. With d=330, the previous exact spectral/Mantel shore cap and monotonic boundary for shores of size at most 65 apply unchanged. Hence every component has md-2e<M. Since (60)(d-2)+2-8>=M, all component orders are at most L=59. The previous harmonic codegree and KK cover calculations give t>=2246 outsiders to every star and tau(F)>=1726. It suffices to prove, for every nontrivial component,

    N P(C) >= (2543/1000)m + (7/4)tau(C),     N=C(18,7),

where P(C) is the probability that a random ground permutation separates an edge of C. Indeed the earlier exact global packing (including the disjoint isolate-pivot events) gives a contradiction with strict minimum margin 196076697/1751750 at isolate count 5989.

## 1. Quantitative cycle correction

For each permutation let H be the graph of separated edges of C with inactive vertices removed. As in the previous theorem, H is empty or a connected bipartite chain graph: each active vertex belongs to the left or right side (three successively separated k-sets are impossible since n<3k), and a left vertex is joined to exactly those right vertices whose first positions exceed its own last position. Neighborhoods on either side are therefore nested. If H is empty define beta(H)=0. Otherwise beta(H)=e(H)-v(H)+1, and

    1_{H nonempty}=v(H)-e(H)+beta(H).

Write S_a for the exact KK lower bound on scaled star separation cost with a leaves, as in the previous proof; S_1=2N/C(2k,k). Taking expectations gives

    NP(C) >= sum_v S_deg(v) - e S_1 + N E beta(H).

The maximum-degree star gives the independent lower bound S_r, r=Delta(C).

A chain graph has at most beta(beta+1)/2 copies of C4. To see this, arrange its adjacency diagram as a Ferrers board with nonempty rows and columns; the first row and first column account for v-1 edges and all remaining beta cells are interior. Each rectangle is encoded injectively by an unordered pair of interior cells with repetition. If its upper row and left column are the first row and column, use its bottom-right cell twice. If exactly one of its upper row and left column is first, use its two interior cells in the same row or same column. Otherwise use its top-left and bottom-right cells. These four cases have distinct pair geometry. Since H is a subgraph of C, beta(H)<=c, so C4(H)<=(c+1)beta(H)/2.

For any four-cycle in C the unions of the k-sets on opposite bipartition sides are disjoint, of sizes u,v. The entire four-cycle is separated whenever all u points precede all v points, or vice versa, of probability 2/C(u+v,u)>=2/C(n,floor(n/2)). Therefore

    N E beta(H) >= 4 N C4(C) / [(c+1) C(n,floor(n/2))].       (1)

This is useful even without knowing the precise component geometry.

Remove all degree-one vertices of C at once (not recursively), leaving a connected induced nonleaf graph K on l vertices, of e_K=l-1+c edges. All four-cycles remain inside K. Let W=sum_v C(deg_K(v),2); since K is triangle-free, W is the sum of common-neighbor counts over the q=C(l,2)-e_K nonedges. Define F(s,t)=t C(floor(s/t),2)+(s mod t) floor(s/t), the minimum sum of C(x,2) over t nonnegative integers of total s. Convexity yields W>=F(2e_K,l) and

    C4(K) >= ceil(F(F(2e_K,l),q)/2)

when q>0; when q=0 use zero. This uses the identity 2 C4(K)=sum_nonedge C(codegree,2).

## 2. First finite reduction

Use the preceding degree-surplus knapsack for m>=3 and max degree r: l nonleaves have positive degree surpluses summing z=m-2+2c, maximum surplus r-1. Let D_r(z,l) be the exact minimum sum of S_{p+1} over these l surpluses, each at most r-1. Force one part r-1. Then

    NP(C) >= max(S_r, D_r(z-r+1,l-1)+S_r+(m-l-e)S_1+lower_bound(1)).

Besides the earlier necessary size, cut, degree, Mantel, and nonleaf-core Mantel inequalities, two new vertex cover caps are valid. A maximum-degree neighborhood is independent, giving tau<=m-r. All m-l leaves are mutually independent for m>=3. At most m-l nonleaves have an attached leaf, so at least max(0,2l-m) nonleaves have no adjacent leaf. A largest coordinate class among those is independent and can be added to all leaves, giving

    tau <= l-ceil(k max(0,2l-m)/n).

Take the minimum of these and the prior caps l, m-ceil(km/n), floor(m/2)+c. The edge case m=2 passes separately. The exact integer-scaled knapsack checks 146,818 relaxed degree profiles and leaves only 320 below-target profiles in 60 groups (c,l,r), all with c=4 and l in {6,7,8}. These are candidate profile failures, not realizable counterexamples.

## 3. Small-core anchor certificate

Generate all connected triangle-free unlabeled graphs on at most eight vertices of cycle rank at most four. Starting with one vertex, append a vertex whose earlier neighbors form a nonempty independent set and preserve the cycle cap. This is exhaustive: every connected graph has a connected vertex ordering; cycle rank grows by degree-to-prefix minus one and cannot decrease. WL hashes merely bucket the candidates; discard only on exact graph isomorphism. The remaining relevant nonleaf graphs are exactly one, five, and forty at l=6,7,8 respectively.

For each such graph K first try the degree-only DP with its exact four-cycle count. Otherwise choose a connected cyclic induced anchor J subset K with at most six vertices (the implementation also permits the entire seven-vertex core as fallback, which was not needed). The code orders anchor candidates by decreasing cycle rank, increasing order, decreasing C4 count and covered core degrees. Anchor choice is heuristic but the proof test is exact.

Fix a directed anchor edge as two disjoint k-set masks; any embedding can be moved to these by a ground permutation. Append each next anchor vertex. The ground elements are partitioned by membership vectors in the already chosen sets; the pointwise stabilizer acts as the full symmetric group within each cell. Its orbits of new k-sets are exactly the cell-count vectors. Enumerate every vector of total k, avoiding the required neighbors, meeting every required nonneighbor, and excluding previously used vertices. Inductively this includes every induced embedding up to ground permutation.

For an anchor embedding with vertex family J, compute the exact scaled separation probability by the first-good-prefix rule of Agent 32: enumerate good prefix sets Z by taking A union R for each oriented disjoint pair A,B in J and each R subset [n] minus (A union B). If |Z|=j, conditional on that prefix set, it is the first good prefix exactly when its last element belongs to the intersection of all anchor members contained in Z. Hence

    NP(J)=sum_good_Z N * |intersection of {A in J : A subset Z}| / [j C(n,j)].

For each anchor vertex i, compute its exact scaled star cost s_i in J by counting all lower shadows of the complements of its neighbors in the n-k-point complement. The Euler identity now gives the exact nonnegative expected cycle correction

    b_J = NP(J)-sum_i s_i+e(J) S_1.

Since the separated graph of J is a subgraph of the separated graph of C, cycle rank is monotone and N E beta(H_C)>=b_J. Combine with (1) using the maximum, not the sum.

## 4. Exact leaf-attachment DP

For each vertex i of K let a_i=degree in K, h_i=degree in J (zero when absent), and s_i=its exact anchor star cost (zero when absent). Every vertex of C outside K is a leaf attached to a nonleaf. Let b_i be the number attached to i, so sum b_i=m-l, 2<=a_i+b_i<=r, and at least one equals r.

The scaled star cost at i is bounded below by

    max(S_{a_i+b_i}, s_i + (2k/(n-k))(a_i-h_i+b_i)).

The second bound holds because each newly added distinct neighbor adds a distinct top-dimensional (n-2k)-set to the complement shadow, contributing 2k/(n-k) in the formula; all smaller shadows can only increase. The KK S_a itself increases by at least that amount when a increases by one. This also justifies the inexpensive preliminary monotone star-cost test.

Use a min-sum DP whose state tracks the total attached leaves, number p of vertices of K receiving a leaf, and whether degree r occurs. For each vertex, loop over every allowable b_i, adding the displayed cost. There are exactly l-p leafless core vertices, so tau<=l-ceil(k(l-p)/n). Take the minimum with the earlier cover cap. All leaves contribute (m-l)S_1 and all C edges subtract eS_1; the net is -e_K S_1. Thus the final DP lower bound is

    NP(C)>=max(S_r, min_sum_star_cost - e_K S_1 + max(b_J, bound(1))).

For every relevant (m,r) and every p and anchor profile, compare this bound with the required envelope. This relaxes the possible leaf embeddings, so cannot omit a real counterexample. Sorting the anchor tuples (a_i,h_i,s_i) is safe because the DP uses no additional vertex labels or adjacency constraints. An anchor with no embeddings rules out that entire graph.

## 5. Executed exact replay

[Code](../sims/bounded-core-separation-agent26.py), Git blob d1cbfbee587a122bf5d5aa8f2a12ffa4911624cf. Run from repository root with Python, NumPy and NetworkX (tested NumPy 2.3.5, NetworkX 3.6.1):

    python problems/kneser-gonality/sims/bounded-core-separation-agent26.py

All probability calculations are rational; all DP operations use exact int64 on the common denominator 306306000 with explicit magnitude guards. NetworkX graph isomorphism is combinatorial; WL is not used as a proof of equality. No floating-point solver or tolerance is used. Executed output:

    degree profiles 146818 unresolved 320 groups 60 margin -18011/2200
    core order 6 graphs 1
    core order 7 graphs 5
    core order 8 graphs 40
    PASS: all cycle-rank <=4 local profiles; graphs {6: 1, 7: 5, 8: 40}
    anchor sizes {6: 21, 0: 17, 5: 8} embeddings 5452 DP tests 191824
    near 18 7 59 t >= 2246 margin 34174/94809
    cover 18 7 tau >= 1726
    global 18 7 margin 196076697/1751750 at I 5989

In particular 17 core graphs pass with no embedding search; all others require only five or six vertices of an anchor, rather than a full component search on up to 59 vertices. Every component of cycle rank at most four satisfies the required local envelope. The global packing contradiction establishes the stated structural restriction. Higher-cycle-rank obstructions, and the full four unresolved finite ordinary Kneser pairs, remain open.
