# The exact degree-sum threshold for consecutive star sizes in complete multipartite graphs

**Agent 45, 2026-12-03. Complete affirmative candidate for Lee's §6(i), arXiv:2611.24973v1.** The proof is analytic for every k>=12 and uses an exact, small, integer-only finite computation for 4<=k<=11. Independent persistent-identity A/B reviews and external priority confirmation are pending.

## Abstract

Let k>=3. Every finite simple complete multipartite graph G with no edges, or with

    sigma(G)=min_{uv in E(G)} (d(u)+d(v)) >= k^2,

has an edge decomposition into copies of K_{1,k} and K_{1,k+1}. In conjunction with Lee's explicit example of minimum degree sum k^2-1, this gives the exact least sufficient integer threshold k^2 for this class, and answers [Question (i) of §6](https://arxiv.org/html/2611.24973v1) affirmatively. The general-graph questions are not asserted resolved.

The argument combines a cut-rounding theorem for minimum degree at least 4k+2, a bipartite reservoir for the edges incident with a largest part, and a one-forbidden-score orientation lemma for the low-degree regime. A bounded residual range of part-size profiles is verified by an exact score criterion and elementary integer gap inequalities. No floating point, MILP solver, random sampling, or unproved external decomposition theorem enters the sufficiency proof.

## 1. Orientation criterion and notation

Let S_k={ak+b(k+1): a,b nonnegative integers}. Given an orientation, the outgoing edges at each vertex can be partitioned into the permitted star sizes exactly when its outdegree lies in S_k. Orienting each star from its center to its leaves proves the converse. Hence it suffices to find an orientation with all outdegrees in S_k.

Writing q=k h+j with 0<=j<k, one has

    q in S_k iff j<=h.

Indeed in a representation q=k(a+b)+b, necessarily b=j+kt for t>=0 and h=a+b+t>=j. Conversely, if h>=j use b=j, a=h-j. In particular S_k includes every multiple of k, its conductor is C=k(k-1), its largest gap is C-1, and its last interval below C is

    [k(k-2), C-2].

For every nonnegative integer q, let D(q)=q-max{z in S_k:z<=q} and U(q)=min{z in S_k:z>=q}-q. Both are in [0,k-1]. Consecutive members of S_k differ by at most k.

Let G be complete multipartite, with largest part A of size a and remaining vertex set B of size r>=1. Let b be the largest part size in B. Put n=a+r. Then

    min degree = r,
    sigma(G)=2n-a-b=a+2r-b.

Thus the assumed condition is a+2r-b>=k^2. The edgeless case is immediate.

We repeatedly use the elementary degree-realization criterion: integer scores s_v>=0 are realized as outdegrees of an orientation of a graph if and only if

    sum_{v in V} s_v = |E|,
    sum_{v in X} s_v >= |E(G[X])| for every X subset V.       (1)

Necessity follows because every induced edge has a tail inside X. For sufficiency, form the incidence bipartite graph with one vertex per edge on the left and s_v slots for vertex v on the right, with an edge-node adjacent to the slots of its two endpoints. For any set F of edge-nodes, the set X of endpoints satisfies |F|<=|E(G[X])|<=sum_X s_v. Hall's marriage theorem gives a matching saturating all edge-nodes, and the total equality fills all slots. Orient each edge away from its matched endpoint. This proves (1).

## 2. Large minimum degree

**Lemma 1.** A complete multipartite graph of minimum degree at least 4k+2 is decomposable.

Write E=|E(G)| and d_v for degrees. Initially choose integers h_v in {floor(d_v/(2k)),ceil(d_v/(2k))} whose sum is floor(E/k). Such choices exist because sum d_v/(2k)=E/k, and we can independently move each nonintegral floor up one. Let s_v=k h_v. There are t=E mod k further edges to allocate to scores. Add one to the scores of any t distinct vertices; there are enough vertices since n>=4k+3, and h_v>=1 at every vertex. The resulting scores lie in S_k, sum to E, and satisfy

    |s_v-d_v/2| <= k+1/2.

Here the initial difference is at most k-1/2 (degree halves are half-integral), and the unit change proves the displayed bound. In particular all scores are nonnegative and at most d_v.

Let delta be the minimum degree. For any subset X of size x, its cut size satisfies

    |E(X,V-X)| >= delta*x*(n-x)/n >= (delta/2)*min(x,n-x).    (2)

To see this directly, the Laplacian of a complete multipartite graph is the complete-graph Laplacian nI-J minus the block-diagonal Laplacians of the complete graphs on its parts. On vectors constant on each part and perpendicular to the all-ones vector it has eigenvalue n; on vectors supported in one part and summing to zero it has eigenvalue n minus that part's size. These mutually orthogonal spaces span the orthogonal complement of the all-ones vector, so its quadratic form there is at least delta times squared norm. Apply to the centered indicator of X; its squared norm is x(n-x)/n and its Laplacian quadratic form is the cut size. The last inequality follows since max(x,n-x)>=n/2.

Put e_v=s_v-d_v/2. Their sum is zero, so sum_X e_v >= -(k+1/2)min(x,n-x), using either X or its complement. Consequently

    sum_X s_v - |E(G[X])| = |E(X,V-X)|/2 + sum_X e_v >= 0

by (2) and delta>=4k+2. The criterion (1) realizes the scores and gives the decomposition.

## 3. Bipartite reservoir

Fix any orientation of G[B]; let d_j be its outdegrees, j in B. Initially direct every edge from B to A, giving outdegrees a+d_j at B and zero at A. Reversing some of these edges adds to A scores and subtracts from B scores.

**Lemma 2 (uniform shift).** If r lies in S_k and there is an integer 0<=x<=a with a-x+d_j in S_k for all j in B, then G is decomposable.

Choose x vertices of A and direct all their r incident edges outward; leave all other bipartite edges directed toward A. The A scores are r or zero, and B scores are as claimed.

A balanced orientation of any finite undirected graph exists, with outdegree either floor(deg/2) or ceil(deg/2) at every vertex: add a dummy vertex joined to all odd-degree vertices, orient Euler circuits in the resulting even-degree graph, and remove the dummy. Thus we can always choose d_j between floor((r-p)/2) and ceil((r-p)/2) for a B part of size p.

**Lemma 3 (active-row reservoir).** Suppose r>=k+1. Choose an integer m with k-1<=m<=a. For each B vertex j define the allowed deficit set

    X_j={x in {0,...,m}: a+d_j-x in S_k}.

If all these sets are nonempty and

    sum_j min X_j <= (k+1)m,
    sum_j max X_j >= km,                                    (3)

then G is decomposable.

Proof. Starting with all deficits at their minima, raise them one at a time to their next possible values until their sum first reaches km, if it was initially below km. Each increment is at most k (the gap between consecutive semigroup values), and the maximum total is at least km. The first total at least km is therefore at most km+k-1 <= (k+1)m; if the initial total is already at least km, (3) directly bounds it above. We have thus chosen x_j in X_j with total T in [km,(k+1)m].

Use m active vertices of A, with T-km of them assigned row sum k+1 and the other m-(T-km) assigned row sum k. These row sums are at most r, and all column sums x_j are at most m. A 0/1 matrix with these row and column sums exists: for any t columns, their total requested degree is at most mt if t<=k, which equals the sum over rows of min(row sum,t). If t>=k+1, the latter sum is T and the requested degree is at most T. These inequalities are sufficient by the max-flow/min-cut theorem (in the bipartite matrix flow, every row-to-column capacity is one; minimizing the cut row by row yields precisely these inequalities). Its integer capacities yield an integer flow. Reverse exactly the edges recorded by its ones. Every active A vertex now has allowed score k or k+1, the others zero; the B scores belong to S_k by choice of X_j.

The two extreme deficits in Lemma 3 are explicitly

    min X_j = D(a+d_j),   max X_j = m-U(a+d_j-m),             (4)

provided the two gap quantities are at most m. In particular for m>=k-1 the sets are always nonempty, since they include a multiple of k in an interval of k consecutive integers.

**Corollary 4 (coarse reservoir).** If r>=k+1, a>=k-1 and

    r(k-1) <= (k+1)a,   r(a-k+1) >= ka,                     (5)

then G is decomposable, irrespective of the structure or orientation inside B.

Take m=a, and use (4) and the uniform bounds D,U<=k-1.

## 4. Small complement of a largest part

If a>=C, every edge from B to A can be directed toward A and the internal B edges oriented arbitrarily. All B scores are then at least C, and A scores zero. Hence assume a<C.

We first handle r<k, where every A score must be zero. The inequality sigma>=k^2 implies

    a >= k^2-2r+b >= k(k-2)+3.

The only forbidden score at least a is C-1. Set t=C-1-a>=0. We must choose an orientation of B in which no outdegree equals t. The minimum degree inside B is

    r-b >= k^2-a-r = k+t+1-r >= t+2.

The following elementary statement does exactly what is needed.

**Lemma 5 (one forbidden score).** Every complete multipartite graph of minimum degree at least t+2, for integer t>=0, admits an orientation with no vertex of outdegree t.

For t=0, every component contains a cycle, since minimum degree is at least two. Orient one cycle in each component cyclically, and for each vertex outside the cycle orient an edge toward a vertex closer to the cycle. These choices do not conflict (distance strictly decreases), and every vertex has an outgoing edge. Orient the remaining edges arbitrarily.

Suppose t>=1. If the part sizes are not all equal, order the parts and orient every cross edge from a later part to an earlier one. The score on each part is the sum of the preceding sizes. If none of these prefix sums equals t, we are done. Otherwise there is a cut between two nonempty lists of parts with prefix total exactly t; since not all sizes are equal there is an unequal pair of part sizes across the cut. Reorder within each side to place those two parts next to the cut, then interchange them. Prefixes before the pair are strictly below t, prefixes after both are strictly above t, and the single prefix between them differs from t by the difference in their sizes. Thus no prefix equals t.

If all m parts have the same size p and p does not divide t, any part order works. If t=pq, then 1<=q<=m-2 from (m-1)p>=t+2. For m>=4 choose a tournament on the m parts with no score q, and orient cross edges according to it. Construct the tournament from the transitive score order 0,1,...,m-1: for q=1 replace the first four-vertex subtournament by a directed triangle whose vertices all send an edge to a fourth sink, with internal scores 0,2,2,2. For q>=2 replace the four consecutive positions q-2,q-1,q,q+1 by a directed triangle receiving an edge from a fourth source, with internal scores 1,1,1,3. Their exterior scores remain q-2, so the resulting four scores are q-1,q-1,q-1,q+1. All other scores unchanged; the indices exist since q<=m-2. This gives the desired tournament and vertex scores p times its scores.

The only remaining uniform case is m=3, q=1, p>=2 (the degree hypothesis excludes p=1). Start with cyclically oriented cross edges on the three equal parts, all outdegrees p. If p is even, reverse a perfect matching of the graph, made of p/2 disjoint pairs between each pair of parts. Every score changes by one. If p is odd (p>=3), choose a vertex in the first part and two vertices in the second, and reverse the two outgoing edges from the first to those two. Now reverse a perfect matching on the remaining vertices, whose part sizes are p-1,p-2,p. Such a matching exists by taking (p-3)/2, (p+1)/2, (p-1)/2 pairs respectively between the first and second, first and third, second and third parts. Each changed vertex's score differs from p by one, except the first chosen vertex which differs by two. This completes Lemma 5.

Apply Lemma 5 inside B. With all A edges directed toward A, every B score a+d_j differs from C-1 and hence lies in S_k. This handles every r<k.

For r=k, take a'=k(k-2). The assumption gives a>=a'. By balanced orientation inside B each d_j<=ceil((k-1)/2)<=k-2. Hence a'+d_j lies in S_k. Since r=k lies in S_k, Lemma 2 with x=a-a' applies.

For r=k+1 and k>=6, take a'=k(k-3). The assumption gives

    a>=k^2-2(k+1)+1 >= k(k-3)=a'.

Every balanced internal score is at most ceil(k/2)<=k-3. Thus a'+d_j lies in the interval [k(k-3),(k+1)(k-3)] contained in S_k, and Lemma 2 applies since r=k+1 lies in S_k.

## 5. All k>=12: completion by inequalities

We may now assume k>=12, k+2<=r<=4k+1, a<C. The lower bound a>=k^2-2r+b gives

    a>=k^2-8k-1>=4k-1.

As r<=4k+1, this implies r(k-1)<=(k+1)a, since (4k-1)(k+1)-(4k+1)(k-1)=6k>0. Also a>=k-1.

For r>=2k, r/(r-k)<=2, hence a>=2(k-1)>=r(k-1)/(r-k). For k+2<=r<=2k-1, use

    a >= k^2-4k+3 >= (k+2)(k-1)/2 >= r(k-1)/(r-k).

The middle inequality is equivalent to (k-1)(k-8)>=0, and the last uses that r/(r-k) decreases in r>k. In either case (r-k)a>=r(k-1), equivalent to the second inequality of (5). Corollary 4 completes the proof for all k>=12.

## 6. Exact finite residual proof for 4<=k<=11

Only k=4,...,11 remain, since the k=3 result is already in Lee and also independently passes the checker. By Sections 2–4 it suffices to consider

    k<=r<=4k+1,   1<=a<C,
    b<=min(a,r,a+2r-k^2).

The finite checker is [sims/finite.cpp](sims/finite.cpp). For each k,r,a in those ranges, put b_max=min(a,r,a+2r-k^2). Skip b_max<1. First use the scalar corollary (5) or the uniform-shift cases in §4 wherever applicable, covering all remaining partitions for that pair (a,r). Otherwise recursively enumerate exactly all nonincreasing positive integer partitions P of r with every part <=b_max. This is exhaustive: every possible complete multipartite graph under the hypotheses has a largest part a and a residual partition P satisfying these bounds. Ties for largest part cause no problem.

Each enumerated profile is accepted by one of the following exact constructive tests, in this order.

* **Uniform shift.** If r lies in S_k, try every x in [0,a]; test membership of all integers a-x+d in S_k for d between the least possible balanced score (r-max P)/2 rounded down and the largest (r-min P)/2 rounded up. This proves Lemma 2 for any balanced orientation.
* **Balanced matrix.** For each m from a down to k-1 when r>=k+1, compute the worst possible lower and upper deficit bounds in (4) over the two possible balanced scores at each B part. For each part size p, with l=floor((r-p)/2), h=ceil((r-p)/2), use max(D(a+l),D(a+h)) for its lower deficit bound, and m-max(U(a+l-m),U(a+h-m)) for its upper deficit bound. Multiplying by p and summing bounds the actual sums in (3) in the required directions. Check (3) and the individual gap bounds. Success proves Lemma 3 without needing to construct the balanced orientation itself.
* **Part-order matrix.** Use the same exact test for each of the two transitive whole-part orders (largest-first or smallest-first) of B, with the corresponding exact internal scores given by prefix sums.
* **Score certificate.** Generate candidate integer scores for all vertices, starting from k*floor(d_v/(2k)) and adding k to some vertices and one to some positive scores, in various fixed deterministic orders. The generation heuristic is irrelevant to validity: check S_k membership, degree bounds, total sum E and every inequality (1) by the exact linear-time-after-sorting criterion below. No unresolved candidate is treated as accepted.

For the last test, let s_{i,1}<=...<=s_{i,a_i} be the proposed scores in part i. For any subset of x vertices with x_i from part i, the smallest possible value of twice its score sum plus sum_i x_i^2 is

    sum_i [2 sum_{j=1}^{x_i} s_{i,j} + x_i^2].

The induced edge count is (x^2-sum_i x_i^2)/2. Within each part the successive increments of the last display are

    2 s_{i,j}+2j-1   (j=1,...,a_i),

strictly increasing with j. Thus the global minimum over nonnegative x_i summing to x is exactly the sum of the x smallest increments over all parts: they can be taken as prefixes in every part because each part's increments are strictly increasing. Sorting all n increments and checking that each of their prefix sums of length x is at least x^2 is therefore precisely equivalent to (1). This checks all exponentially many subsets, not just a sample.

The following table gives the exact replay counts. The last two columns count scalar pairs (a,r) rather than individual partitions; these are covered by analytic lemmas and not included in the partition count. Every profile left after the scalar tests is accounted for in exactly one of the four certificate columns.

| k | enumerated partitions | uniform shift | balanced matrix | part-order matrix | scores | coarse scalar pairs | shift scalar pairs |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 4,150 | 3,448 | 662 | 18 | 22 | 48 | 3 |
| 5 | 18,912 | 9,670 | 8,904 | 150 | 188 | 137 | 4 |
| 6 | 71,433 | 26,461 | 42,017 | 2,239 | 716 | 272 | 12 |
| 7 | 213,184 | 57,941 | 139,876 | 12,770 | 2,597 | 450 | 14 |
| 8 | 495,645 | 110,147 | 357,450 | 24,798 | 3,250 | 670 | 16 |
| 9 | 614,185 | 181,074 | 433,111 | 0 | 0 | 929 | 18 |
| 10 | 348,186 | 199,211 | 148,975 | 0 | 0 | 1,212 | 20 |
| 11 | 9,841 | 9,841 | 0 | 0 | 0 | 1,509 | 22 |

Total enumerated: **1,775,536; unresolved: zero**. All computations use bounded exact integer arithmetic: in this range r<=45, a<=109, n<=154, E<12000. The integer-only finite check compiles and runs with a standard C++17 compiler:

    g++ -O3 -std=c++17 sims/finite.cpp -o /tmp/star-finite
    /tmp/star-finite 4 11

It reports every unresolved profile and the summary counts (all unresolved counts must be zero). A supplementary invocation with arguments 3 3 gives 469 profiles, 445 uniform shifts, 17 balanced matrices, five part-order matrices, two score certificates, no unresolved, nine coarse scalar pairs and two shift scalar pairs.

Together with the analytic cases, this proves sufficiency for every k>=4. (It also supplies an independent k=3 verification.) The finite check has no solver or random seed dependence.

## 7. Sharpness and scope

For completeness the lower-bound example from Lee is K_{C-1,k-2,1}. Its minimum degree sum equals k^2-1 (from a+2r-b with r=k-1 and b=k-2). All vertices in the largest part have degree k-1 and must have outdegree zero. Every other vertex is already forced to send C-1 outgoing edges to that part, and C-1 is not in S_k. Each of the remaining r vertices therefore needs at least one outgoing edge within the residual star K_{k-2,1}. That star has r-1 edges, so this is impossible. The sharpness example is prior; the new contribution is sufficiency. Consequently the least integer threshold in the complete multipartite class is exactly k^2.

This answers the literal Question (i) of §6, including every integer k>=4, every finite simple complete multipartite graph, with no bound on number of parts or vertices. The arbitrary-general-graph threshold c_k and Question (ii) remain open. No novelty or verified-solution count increment is claimed until the required two independent persistent-identity reviews and scoped literature assessment are complete. See [source record](resources/source.md).
