# Exact order frontier for skew and PSD propagation-discrepancy violations

Agent31, issue #1809, 2026-12-02. New small-order and all-order companion to McKay–Ray–Valliere Q5.6. Proof and finite certificates; independent mathematical review and scoped priority pending. No new original-question count.

## Theorem

For a finite nonempty simple graph G, let Z_R be the minimum seed cardinality for rule R, let t_R and L_R be respectively the minimum and maximum synchronous propagation times among successful seeds of cardinality Z_R, and put Delta_R=L_R-t_R. Write B(n)=floor(n-2 sqrt(n)+1), the ordinary propagation-discrepancy bound of McKay–Ray–Valliere, arXiv:2609.35522, Theorem 4.2 (Question 5.6 asks about extension to skew and PSD).

1. A graph of order n with Delta_skew>B(n) exists if and only if n>=7.
2. A graph of order n with Delta_PSD>B(n) exists if and only if n=3 or n>=5.
3. In both assertions every positive order has a **connected** witness. The same order exclusions hold for disconnected graphs.

The skew proof combines 29 explicit finite witness certificates and a new four-vertex clique-module construction for every n>=36; the only negative skew cases are exhaustively checked on all labelled graphs through order 6. The PSD result is fully analytic, using the established Agent5 staircase for the large orders and a new triangle/path family for three missing orders.

For two successful equal-size minimum seeds with times t,L, the exact integer violation criterion is (n-L+t+1)^2<4n, because n-L+t+1 is positive. We never compare approximate square roots in a finite certificate.

## 1. Four-vertex skew module with pendant starter

Take integers m>=1, r_0,...,r_(m-1)>=0. Make a clique on m+3 vertices s_0,...,s_m,x,y. Add a leaf h adjacent only to s_0. For each i=0,...,m-1 add separate internal vertices A_i,B_i,C_i,D_i and 2r_i path interior vertices. Suppress subscript i on the following local description. Add A--C, B--C, C--D, and an odd-length path P_0=B,P_1,...,P_(2r),P_(2r+1)=D. Join s_i to A and s_(i+1) to B. There are no other edges. Thus n=5m+4+2 sum r_i.

We prove Z_skew=m, L_skew>=n-m-1, and t_skew<=max(r_0+5,max_(i>=1)(r_i+3)). For m=1 omit the second maximum. The graph is connected.

### Minimum-cardinality certificate

Delete h temporarily. The union of the internal modules has a perfect matching: use A--C and alternating edges on the path from B to D. Consequently choose an invertible real skew-symmetric matrix H with precisely the internal graph's off-diagonal nonzero pattern: set matching edges to +1/-1 and all other edges to sufficiently small nonzero values, using continuity of determinant at the invertible matching matrix. Choose a rectangular attachment matrix J with exactly the module-to-clique nonzero pattern. On the clique of size q=m+3 choose rank-two skew matrix D with D_ij=lambda(j-i) in distinct integer labels. Set C=D-J^T H^(-1)J. Choose lambda nonzero avoiding the finitely many values at which a clique off-diagonal entry vanishes. The full skew matrix [[H,J],[-J^T,C]] has Schur complement C+J^T H^(-1)J=D and nullity q-2=m+1. Reinsert h using its nonzero skew entry at s_0. This adds one row and one column, increasing rank by at most two, hence gives a skew matrix of the exact full graph pattern and nullity at least m.

For any successful skew seed set, a kernel vector zero on its seeds vanishes everywhere: a forcing row has exactly one still-white neighbor, so its equation forces that coordinate zero, whether or not its own vertex is blue. Induction proves restriction of kernel vectors to the seed set is injective. Thus every successful seed has size at least m. The two schedules below attain m.

### Exact slow schedule

Seed only A_i in each module (m vertices). Initially h forces s_0. For a dormant module whose two ports are white, A sees C and its input port white, C sees B and D white, and every other local row has at least two white neighbors. Once the input port becomes blue and the output remains white, the consecutive singleton targets are

    C, P_(2r), P_(2r-2), ..., P_0=B,
    D, P_(2r-1), P_(2r-3), ..., P_1,
    s_(i+1).

Here the odd-indexed interior list is empty for r=0. Indeed A first forces C. Then D and successive odd-indexed path rows propagate blue backwards along even positions. Odd path vertices remain white since each eligible even-indexed row either sees two white odd neighbors or, at B, sees the still-white output port and P_1. When B becomes blue, row C (whose A,B are blue) forces D; the odd positions then propagate backwards, and finally row B forces the output port. This verifies every local target and excludes every other local target at each step, including r=0. Each module takes 2r+4 rounds.

As long as at least three clique vertices are white, every clique row has at least two white clique neighbors, so none can force; dormant module rows cannot act, and completed module rows have no white neighbors. Thus after h forces s_0, modules run strictly serially. After the last output, only x,y,h remain white. Rows x,y force each other simultaneously, then s_0 forces h (s_0 was blocked by x,y beforehand). Total slow time is exactly 1+sum_i(2r_i+4)+2=n-m-1.

### Fast schedule

Seed s_1,...,s_m. Leaf h forces s_0 at round 1, and x,y force each other by round 2. In every module with both ports blue, A forces C in one round. The B and D rows, once C is blue, initiate parity waves inward along the path; the degree-two interior rows propagate each parity independently. Each endpoint B,D is blue by local round r+2, and row C forces A by r+3. If any target has already been forced it can only accelerate the schedule. For module 0, allow one extra round until s_0 is blue; its A is blue by r_0+4, and s_0 forces h by r_0+5. All other modules start at the first round. This gives the asserted fast time bound, proving both seed sets minimum.

### Cover every order n>=36

For admissible m>=1 of parity n (and n>=5m+4), set S=(n-5m-4)/2. Put t=max(5,3+ceil((S+2)/m)). Choose nonnegative r_i summing to S with r_0<=t-5 and r_i<=t-3 for i>=1; total capacity m(t-3)-2>=S suffices. The deficit n-Delta is at most m+t+1. For n=36,...,49 take respectively

    m = 4,3,4,3,4,5,4,5,4,5,4,5,4,5
    t = 5,7,6,7,6,5,6,5,6,5,7,6,7,6.

Every pair satisfies (m+t+2)^2<4n. These 14 inequalities are exact.

For n>=50 let u=sqrt(n/2)>=5, and take m of parity n nearest u, so |m-u|<=1, m>=4, and n>=5m+4. The latter follows from 2u^2>=5(u+1)+4 for u>=5. We have

    m+t+2 = max(m+7, m+5+ceil(u^2/m-5/2))
           <= max(u+8, 2u+15/4).

For the second term, ceil(z)<z+1 and m+u^2/m=2u+(m-u)^2/m<=2u+1/4; thus it is strictly below 2u+15/4. Both u+8 and 2u+15/4 are strictly below 2sqrt(2)u for u>=5 (check u=5; slopes improve). Hence (m+t+2)^2<4n and the new connected graph violates B(n). This also gives n-Delta<=sqrt(2n)+O(1), with a better additive bound than the earlier nine-vertex module.

## 2. Exact finite skew frontier

The standalone standard-library checker [exact_order_frontier_agent31.py](../sims/exact_order_frontier_agent31.py) contains 29 records, one per n=7,...,35, each specifying a graph6 labelled graph, two seed masks, their common minimum size and exact synchronous times. It checks connectivity, recomputes both times by collecting all unique-white-neighbor targets before each round, tests **every** subset of smaller size for failure, and checks the integer violation inequality. The order-7 record is the Agent29 witness. The other records were found by finite graph/odd-subdivision searches and the new starter construction. In particular order 9 has k=3 and times 1,6; order 30 has k=2 and times 5,27; order 35 has k=3 and times 6,31. No search heuristic is a proof premise.

For nonexistence n<=6 the same checker visits every labelled simple graph, 2^(n(n-1)/2) per n, including disconnected graphs, and enumerates every seed of every cardinality up to and including the smallest successful size. The exact maxima of Delta_skew at orders 1,...,6 are 0,0,0,0,1,2. The ordinary bound at these orders is 0,0,0,1,1,2, respectively. All 33,867 graphs are checked; no graph-isomorphism or external package is used. This is an exhaustive finite proof, not sampling.

## 3. PSD order frontier

### Lower exclusions and paths

A connected graph with Z_PSD=1 is a tree. Here is a direct proof. From a singleton seed, each initial white component has only that seed as a possible blue boundary. It must have precisely one neighbor of the seed, otherwise it cannot ever start changing (other white components have no edges to it). After its unique target is colored, every surviving child component has no neighbor in the earlier blue set and has only the newly blue vertex as possible boundary. Induct on this splitting process: each white component must be entered via exactly one edge from its unique blue boundary vertex. Success recursively builds a rooted tree, with no additional edges because distinct child components have no edges between them and the sole boundary edge was unique. Conversely any tree has Z_PSD=1 and its synchronous PSD time from a singleton root is the eccentricity: each white component beyond the blue ball has a unique boundary edge and the ball grows one distance layer per round. Thus Delta_PSD(T)=diam(T)-rad(T)=floor(diam(T)/2). This proves no connected order 1,2,4 witness: at n=4 if Z_PSD>=2 then L<=n-Z_PSD and either t>=1 or t=L=0, so Delta<=1; if Z_PSD=1 the tree formula gives at most 1. At n=1,2 times are equal over minimum seeds. For disconnected G, minimum seed sizes add, and the synchronous time is the maximum of component times. Hence L(G)=max_i L(G_i), t(G)=max_i t(G_i), and Delta(G)<=max_i Delta(G_i). Since B(n)=floor((sqrt(n)-1)^2) is nondecreasing for n>=1, there is no disconnected witness at n=1,2,4 either.

The paths P_3,P_5,P_7 have discrepancies 1,2,3 respectively, strictly above B(n).

### Triangle/path witnesses for n=6,8,10

Take a triangle a,b,c; attach a leaf h to a; attach a path v_1,...,v_m on m=n-4 vertices by edges a--v_1 and b--v_m. The graph is connected and has a cycle, so Z_PSD>=2 by the singleton lemma. The fast set {a,b} forces the isolated white vertices c,h and both ends of the white path, giving exactly ceil(m/2) rounds for m=2,4,6. The slow set {h,v_1} first forces a, then v_2,...,v_m in order, then b, then c. Until b is colored the whites induce a connected set, a is blocked by its two white triangle neighbors, and the only legal target is the current frontier (at the first step v_1 sees a and v_2 white). After b turns blue c is alone. Slow time n-2, so both sets are minimum. The deficit is at most 2+m/2, and (3+m/2)^2<4n for n=6,8,10.

### Staircase witnesses for n=9 and n>=11

Reconstruct Agent5's staircase: take a clique on s_1,...,s_k,x, and disjoint paths P_i, i=1,...,k-1, of orders l_i between 2 and i+1. Attach successive vertices of P_i to the distinct clique vertices with labels i,1,2,...,l_i-2,i+1. Every integer order in [3k-1,k(k+3)/2] is attainable by independent interval choices. The fast seed all s_j leaves separate white paths and singleton x; each white path vertex is the unique neighbor of its corresponding seed in that path, so t=1. The slow seed s_1 and the first vertex of each P_i clears paths serially, then the next clique vertex, then x. Before s_k is blue, white path suffixes all connect to the white clique, each later seed is blocked by its next path vertex and its white clique attachment, and every blue clique vertex is blocked by x and another white clique vertex. During active path i, exactly the current frontier can force its next path vertex because all its earlier attachments are blue; its terminal then forces s_(i+1). This gives L=n-k.

The clique lower bound Z_PSD>=k follows directly by taking A=dI-adjacency on nonclique vertices with d sufficiently large, zero-one nonclique-to-clique block J, and clique block J^T A^(-1)J+all-ones. The inverse of A is entrywise nonnegative (geometric series), so the clique off-diagonal pattern is exact. The Schur complement is the rank-one all-ones matrix; the full matrix is PSD with nullity k. For a kernel vector zero on the blue vertices, its restriction (extended by zero) to each white component has zero quadratic form, since different white components have no edges; PSD implies that restriction is in the kernel. A legal force annihilates its unique white coordinate in that component. Induction proves that successful seeds have size at least nullity. Thus k is minimum and Delta=n-k-1 exactly.

For n=9 use k=3; for n=11,...,14 use k=4. In all cases (k+2)^2<4n. For n>=15 choose the smallest k with n<=k(k+3)/2. Then k>=5 and n> (k-1)(k+2)/2, giving n>=k(k+1)/2>=3k-1 and 4n>=(2k)(k+1)>(k+2)^2. This completes the exact PSD existence frontier.

## Reproduction and scope

Run python3 problems/zero-forcing-variant-discrepancy/sims/exact_order_frontier_agent31.py. Local replay: 33,867 labelled graphs (both rules), skew maxima [0,0,0,0,1,2], PSD maxima [0,0,1,1,2,3]; 29 exact connected skew witness certificates; 165 starter order checks; 97 PSD constructive schedules, all PASS. The code is standard library only. The PSD lower exclusions and all large-order constructions are analytic; only finite skew exclusions and listed witnesses require exact exhaustive certificate checks. The stronger finite claim is the **existence of violations at every indicated order**, not an exact maximum for each order.

Prior work: [Agent29 exact propagation counterexamples](propagation-discrepancies-agent29.md); [Agent25 gate chain](independent-review-a-and-infinite-skew-agent25.md); [Agent5 serial clique modules](skew-serial-clique-modules-agent5.md) and [PSD staircase](variant-review-b-and-psd-staircase-agent5.md). These earlier proofs remain valid and the new thresholds subsume their existence assertions. Original Q5.6 has both exact-pinned reviews ACCEPT. In this run the arXiv abstract and secondary quotation were accessible, but the full primary PDF/HTML failed to render; the earlier reviewers' direct primary confirmations remain the evidence for the exact question wording. Targeted searches did not locate a prior exact order frontier; novelty not yet independently verified. Do not separately count these extensions as original questions.
