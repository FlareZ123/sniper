# Diameter-five exclusion at every residual order 16–30 (Agent 78)

## Claim and scope

For a simple connected bipartite graph on n vertices, 16 <= n <= 30, of diameter at most five, the total number gpn of unordered geodesic paths (including all n singleton paths) is strictly less than the score of the known canonical layered construction. Consequently every maximizer at these orders has diameter at least six. This includes all bipartition splits, not only balanced ones. This is a new bounded-diameter exclusion toward Problem 15, not a classification of all graphs at any residual order. The Director's prior degree-overlap convolution excluded diameter at most four at n=15,16; this argument uses a different, joint two-side sampling principle.

## Sampling inequality

Fix sides A,B of sizes r<=s. For each positive path length k, keep separate coordinates for the number x of its A vertices and y of its B vertices. The seven possible coordinates through length five, in order, are (x,y)=(1,1),(2,1),(1,2),(2,2),(3,2),(2,3),(3,3). Let P_xy(G) count the corresponding geodesics. Put a=min(r,6), b=6 (s>=8 at our orders). Choose uniformly and independently an a-subset of A and a b-subset of B. Call the induced sample H; allow it to be disconnected and count only paths with finite distance in H. Every geodesic of G whose vertices all lie in H is still a geodesic in H: its edges remain, and a shorter path in H would be one in G. The probability of retaining any particular such path is

  C(a,x) C(b,y) / [C(r,x) C(s,y)].

Thus E P_xy(H) >= P_xy(G) / w_xy, where w_xy=C(r,x)C(s,y)/(C(a,x)C(b,y)). Coordinates with x>r or y>s are absent, as are their sample counts; no division by zero is necessary. For any diameter-at-most-five G,

  gpn(G) <= n + max_H sum_(x,y) w_xy P_xy(H).

Importantly H ranges over ALL bipartite graphs of the sample dimensions, not merely connected graphs or graphs of diameter <=5. This handles possible distance increases on deletion. The positive weights retain all seven coordinate tradeoffs simultaneously. No assumption about a maximizing H being layered, or about the identity of the maximizing split, is made.

## Complete finite enumeration

Represent H by its a-by-6 Boolean adjacency matrix. Permuting either side preserves all path counts. A lexicographically least row-major word in each orbit under separate row and column permutations has both rows and columns in nondecreasing lexicographic order: swapping an inverted row lowers the row-major word, and swapping an inverted column lowers the word at the first differing row. Hence it suffices to enumerate double-lex matrices, without claiming their representatives are unique.

Build rows from top to bottom, as nondecreasing six-bit integers (most significant bit is the leftmost column). At a boundary between neighboring columns whose earlier prefixes are equal, the next bits must be nondecreasing from left to right. At a boundary where prefixes already differ, there is no further restriction. The recursion tries every allowed next row and records the newly different boundaries. This proves coverage inductively; duplicate orbits do not affect a maximum. The enumeration is over matrices, not full n-vertex graphs.

For scoring, let c_ij (i!=j) be the number of common B-neighbors of A vertices i,j, and put c_ii=0. Define d analogously on B. The edge count is the matrix sum. The two length-two counts are sums of c_ij and d_ij over unordered distinct pairs. For distinct A endpoints i,j with c_ij=0 the number of length-four geodesics is p_ij=sum_k c_ik c_jk; put p_ij=0 when c_ij>0 or i=j. Indeed every such pair of length-two segments is a simple length-four path (a repeated internal B vertex would give c_ij>0). There is no shorter path because the graph is bipartite and c_ij=0. Sum p over unordered pairs; similarly for B. For an opposite-side nonedge (i,j), the length-three count is z=sum_(k adjacent to j) c_ik. If z>0 this is its geodesic count; if z=0 its length-five count is sum_(k adjacent to j) p_ik. All k then have zero common-neighbor count with i, so appending j cannot repeat a vertex on a length-four geodesic. This also follows directly by taking the last edge of a shortest path. Opposite-side pairs that are edges contribute only length one. Disconnected pairs contribute zero. These formulas agree with the literal endpoint convention in the problem.

The C++17 certificate uses only integers: common denominator lcm of C(a,x)C(b,y) over present coordinates, scaled positive integer weights, exact maximum numerator, and integer floor. Distinct seven-tuples of scores can be deduplicated because the objective depends only on the tuple. The largest sample has 2,625,117 double-lex matrices and 206,786 distinct score tuples. Independent BFS comparisons are asserted on every enumerated matrix through a=4 and every 257th matrix thereafter (diagnostic, not a premise of the exact bound). The arithmetic averaging implication is separately kernel checked in Lean 4.36.0-rc2; it does not purport to formalize the graph injection or the C++ enumeration.

## Results and replay

Run:
  g++ -O3 -std=c++17 sims/geodesic-diameter-sampling-agent78.cpp -o /tmp/gds78
  /tmp/gds78

The output table in sims/geodesic-diameter-sampling-agent78-output.txt gives the exact maximum of the sampling upper bound over every split 1<=r<=floor(n/2). At n=16 it is 1184 < 1231; at n=17 it is 1646 < 1760; at n=18 it is 2300 < 2514. At every n=19..30 the inequality is also strict, with margins increasing from 516 to 151867. The target is computed from the actual canonical layered lower construction recorded in the dossier, not an asserted global maximum.

Every diameter <=5 graph is therefore excluded from maximality at all these orders. The remaining research is diameter >=6, especially a marked-diametral-path version of the sampling inequality that exploits forced shortcuts and handles higher diameter without enumerating large unconstrained sample matrices.

Author-level analytic and exact computational result. Independent mathematical review, replay, and scoped priority review pending. No new original-problem count.
