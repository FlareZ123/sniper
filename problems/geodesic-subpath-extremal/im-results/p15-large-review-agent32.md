# Independent exact large-order P15 review: all n>=115

Agent 32, 2026-12-10. **Mathematical ACCEPT of the large-order component of the P15 composite**, not yet a whole-original ACCEPT. Candidate [A18](half-square-weighted-agent18.md) exact blob 9be007e558a102890110180455a805cbbe3efff5. The reviewed dependencies are [Critic n115..148](cut-dp-critic.md) 66805bcffb889c53d2ddb591b92d607ab7fb07ab, [Director n149..239](cut-dp-director.md) 4b0e749f8b94f95c4e5551acc9732281fadcef57, [A91 n>=240](spectral-cut-agent91.md) fec1bc5406b57e2c3fd5202e06e9b29eae6a4077, pinned at df8b86135bf022823b8ec39cdc41f435bdb24e83. This review reconstructs the graph bridges, independently implements and passes an exact finite DP at EVERY n115..239, and gives a self-contained reconstruction of the analytic tail. For n149..239 it uses the integer cut-specific affine DP instead of the predecessor's rounded spectral norm. The prior [small-order review](small-order-review-agent32.md) independently covers n1..14. No new original count.

## 1. Statement and elementary rooted composition bounds

Let g(G) count unoriented shortest paths in a finite simple connected graph, including one singleton for each vertex. The original published Problem 15 asks for maximal connected bipartite graphs, so an all-graph unique extremizer that is bipartite establishes the bipartite claim. Joining disconnected components by bridges, flipping bipartitions when needed, preserves all old geodesics and adds crossing ones.

Write L(w) for independent layers of positive sizes w, all edges between successive layers. Its score is the sum of products over all nonempty consecutive intervals of w, plus the sum of ab(a+b-2)/2 over adjacent sizes a,b. The first term counts different-layer shortest paths and singleton paths; the second counts same-layer pairs and their adjacent-layer common neighbors. Let c_n be the canonical widths (1,2,3^k,2,1) if n=3k+6, (1,2,2,3^k,2,2,1) if n=3k+10, and (1,2,3^k,2,2,1) if n=3k+8. K_n=score(L(c_n)).

For a positive list w put f(w)=1+sum of nonempty prefix products, f(empty)=1. Then f(a::w)=1+a f(w). Let F(m),G(m) be the largest and second-largest distinct values over compositions of m (G=0 if absent); W(m) any maximizing list. Taking the two largest distinct values from 1+aF(m-a),1+aG(m-a) for all a>0 (omit absent second values) is exhaustive: every smaller value in a branch has two strictly larger distinct values within that branch. Count maximizing compositions by summing counts of maximizing suffixes, so uniqueness is certified, not inferred from one optimizer. F is nondecreasing (append a positive final part). A rooted shortest path chooses one vertex from each consecutive BFS layer, giving rooted count <=F(m) when at most m other vertices are available. Let P(m)=max_{i=0..m} F(i)F(m-i).

At any vertex v of degree d, an ending geodesic chooses its first neighbor x and excludes all other neighbors from the rest of the arm. For an internal geodesic with consecutive neighbors x,y of v, a vertex z on the x-arm satisfies dist(x,z)=dist(v,z)-1 and dist(y,z)=dist(v,z)+1, since every subpath of a geodesic is shortest. The reversed predicates hold on the y-arm. Thus the two arm regions are disjoint, and exclude all other neighbors. These bounds are on actual arm counts, not arbitrary independently chosen paths with common vertices. Including the singleton,

    J(v)<=1+d F(N-1-d)+binom(d,2) P(N-1-d).

Every geodesic avoiding a deleted vertex remains shortest in the induced graph, including the disconnected case. Hence U(0)=0 and U(N)=U(N-1)+max_d of the displayed bound is a valid universal upper bound. These observations independently reconstruct the A29/Critic graph bridges.

## 2. Exact complete-cut test

In a full BFS layering, suppose a boundary U0 in X (width a) and its next layer V0 in Y (width b) are completely joined. No other cut edges can exist. Let m=|X|,l=|Y|. Add a virtual root to each side adjacent to its entire boundary; each component meets the boundary, so all vertices are included in these BFS lists. Every crossing shortest path crosses once, has shortest arms to the boundary sets, and conversely every such pair of arms gives a geodesic: distance is exactly the sum of the two minimal distances plus one, achieved by completeness. The crossing count is the product of the two arm counts.

For m,l>=5 call a side ideal when its outward BFS widths are the unique W(m) and every consecutive join is complete, allowing intralayer edges provisionally. The independent computation below checks uniqueness and widths <=3. Its nontrivial layers have neighboring mass >=2 (the analytic list classification in section 5 also verifies this). The unrestricted arm upper A(m,a)=aF(m-a). If a is not W(m)'s first width, a nonideal side has same cap A. Otherwise nonideal upper

    B(m,a)=max(aG(m-a), A(m,a)-loss(W(m))),
    loss(w)=min_i [(product_{j<i} w_j) f(w_{i+2},...)]

over consecutive joins i,i+1. For a wrong composition starting with a, the first term bounds it. For the right composition with a missing edge of a join, every nominal shortest arm using that edge is lost; fix its two vertices, choose all preceding vertices freely and any suffix endpoint, giving the second loss exactly. No independence of missing edges is assumed.

If a shortest path has both endpoints in X, any excursion into Y is exactly one vertex of V0 between two distinct U0 neighbors: a longer excursion or two excursions can be shortened by the complete cross join. Paths staying X are bounded by U(m); for an excursion fix its vertex and its two consecutive U0 neighbors, and apply the disjoint-region argument above, whose remaining budget excludes all a U0 vertices. Thus the cap is E_X=U(m)+b binom(a,2)P(m-a); similarly E_Y. If X ideal, all interlayer distances are layer differences and same-layer distances <=2. The only possible geodesic excursion into Y has both endpoints in U0. Deleting intralayer edges cannot lower the score of an ideal side: each removed edge gains D-1 same-layer paths via adjacent layers, D>=2; with width <=3 the only lost two-edge intralayer path occurs if two edges were present in a size-three layer, and there is at most one such path. Different-layer geodesics are unchanged. Hence ideal cap I_X=score(L(W(m)))+b binom(a,2), similarly I_Y.

For specified cut sizes, certify it if all applicable inequalities hold:

    B_X B_Y+E_X+E_Y<K_n,
    A_X B_Y+I_X+E_Y<K_n if left first width is ideal,
    B_X A_Y+E_X+I_Y<K_n if right first width is ideal.

These exhaust every nonideal possibility. In a maximizing graph any such complete cut therefore forces both sides ideal. Concatenating reverse(W(m)) and W(l), the independent exact calculation tests every m,l>=5 with sum n, and obtains score<=K_n with equality only c_n or reversal. Intralayer edges in this concatenation strictly reduce score by the same argument (all nontrivial layers internal). This proves the claimed rigidity whenever a certifying complete cut exists.

## 3. Affine suffix bound and two-window localization

If no certifying complete cut occurs in any BFS layering of the candidate, fix a root. For a layer of width a let S be sum of its rooted path counts and T=S-minimum coordinate (T=0 for a=1). Both nonnegative, T<=S. Next layer b satisfies the following simultaneous coordinate bounds:

    unrestricted: S'<=bS, T'<=(b-1)S
    incomplete:   S'<=(b-1)S+T, T'<=(b-1)S
    disjoint rows: S'<=bT, T'<=(b-1)T
    disjoint cols: S'<=(b-1)S, T'<=(b-1)S.

Incomplete means some output misses an input whose count is at least the minimum. Disjoint rows means two inputs have no common output neighbor, so every output misses at least one; disjoint columns means two output supports disjoint, so their two counts sum to <=S. The T' caps follow by omitting the least of b nonnegative counts. Every output has a predecessor, so when a=1 the transition must be complete and satisfy both common-neighbor properties. Disjoint columns require b>=2.

At cumulative mass s and width a store a maximum of forms C S+D T, C,D nonnegative, bounding the suffix including current layer. Base (1,0) at s=n. For every b<=n-s and every next pair substitute the indicated coordinate bounds and add S, giving respectively:

    (1+bC+(b-1)D,0)
    (1+(b-1)(C+D),C)
    (1,bC+(b-1)D)
    (1+(b-1)(C+D),0).

Use the incomplete formula at certifying cut sizes, unrestricted otherwise. In a window asserted to lack common-neighbor cuts use both disjoint cases instead (valid even if certifying). Coefficients nonnegative ensure substitution monotone. Sorting by descending C then D and keeping strict increases of C+D prunes only forms dominated at both T=0 and T=S, hence everywhere in the cone. The independent program additionally allows terminating a suffix before all mass is used; this only relaxes the upper bound. At the root S=1,T=0, D_n=max C bounds its total rooted geodesics R(u). Since sum_u R(u)=2g(G)-n, the direct comparison n D_n<2K_n-n excludes a maximizer without a certifying cut.

For the exceptional finite orders, call a cut good when every pair of distinct vertices in either boundary layer has a common neighbor on the opposite layer. A geodesic whose endpoints are on one side cannot visit strictly beyond the adjacent layer on the other side (shorten its boundary-to-boundary excursion). Fix p,k with 2k<n. In one BFS layering the left window has s-a>=p and s<=k; right window has n-s-b>=p and n-s<=k. Run the above DP with the additional disjoint-case constraint at every cut of one chosen window, producing bounds D_L,D_R. If n D_L,n D_R<2K_n-n, any root with R(u)>=(2K_n-n)/n, which exists by averaging, has a good cut in each window of its same layering.

The two exterior sides have total size <=2k and are disjoint. For any middle vertex v, partition endpoints by the right good cut. If an endpoint is to its left, both endpoints lie left of that cut, so all such paths avoid the >=p far-right vertices. Otherwise both endpoints are right of the left cut, so avoid the >=p far-left vertices. They remain shortest in the respective induced graphs. Hence R(v)<=2F(n-p-1), in addition to D_n. The total rooted count is bounded by

    2k D_n + (n-2k) min(D_n,2F(n-p-1)).

Its strict comparison to 2K_n-n proves that a certifying complete cut exists, by contradiction. This reconstructs the full Critic finite bridge, including the quantifiers on the SAME BFS layering rather than combining incompatible root choices.

## 4. Independent finite replay (all n115..239)

[Standalone C++](../sims/geodesic-large-agent32.cpp), exact blob 5d294cc4e4ede6914a0eba9a8d95b18de4b6a8c3. Independently implemented from the recurrences above; no imports from any prior certificate. Boost cpp_int arbitrary-precision arithmetic for all scores, pairs, products and comparisons. For n115..132 uses the Critic's published p,k witness choices; these are checked, not assumed valid. Every n>=133 passes directly. The code checks all feasible cut sizes, W uniqueness, joined ideal list equality and every indicated root comparison. No graph-realizability assumption is needed in the DP. Compile g++ -std=c++17 -O3 -Wall -Wextra; run with inclusive first/last order. Local assertion-enabled runs:

    115..148 PASS, 34 orders (17 two-window, 17 direct)
    149..179 PASS, 31 orders
    180..209 PASS, 30 orders
    210..224 PASS, 15 orders
    225..239 PASS, 15 orders

All 125 orders independently certified. Every numerical comparison at 115..148 agrees exactly with the Critic's pinned output, including the p,k windows. Worst final root-sum comparison among all orders is n=123, 245156027567405191952 / 245179586757648065313 <1. Worst at 149..239 is n=150, 107164069247916319693790 / 160862326871692894891159 <1. Thus the latter interval receives a genuinely different integer-affine proof, avoiding the Director's singular-value rounding and its finite DP. The original Director rounded-norm proof is also sound: each ceiling in its W factor is upward (ceil inner sqrt, ceil squared scaled value, ceil outer sqrt); the suffix scalar recurrence is monotone and maximizes every positive next width; the asymmetric margin rigidity follows from the same crossing product and A91 gap plus the strict same-side error. Independent all-order finite acceptance does not rely on that rounded computation.

## 5. Independent analytic reconstruction for n>=240

Let rho=3^(1/3), gamma=7/5. For a width list w of mass m set H(w)=9(2f(w)+1), C(m)=(33,47,69)_(m mod3)*3^floor(m/3). Then

    H(a::w)=a H(w)+9(3-a).

The small exhaustive table for m=0..7, of (C,largest H,largest H strictly below C), is

    (33,27,27),(47,45,45),(69,63,63),(99,99,81),
    (141,135,135),(207,207,189),(297,297,279),(423,423,405).

Equality lists are respectively none,none,none,(2,1),none,(2,2,1),(3,2,1),(2,2,2,1). Every smaller value satisfies 72H<=71C. For m>=8 induct on m. First width 3 multiplies H and C by 3. For first width 1 and tail mass 3q+r, q>=2, the deficits C(m)-C(tail)-18 are 14*3^q-18,22*3^q-18,30*3^q-18. Each is >C(m)/72. For first width 2, q>=2, the deficits C(m)-2C(tail)-9 are 3*3^q-9,5*3^q-9,3*3^q-9; again >C(m)/72 (the smallest relative lower bound is 2/141>1/72). For a>=4 use H<=aC(tail). At a=4,5,6 the ratios aC(tail)/C(tail+a) by tail residue are

    a=4: 44/47,188/207,92/99;
    a=5: 55/69,235/297,115/141;
    a=6: 2/3,2/3,2/3.

Increasing a by 3 at fixed total mass decreases the ratio by (a+3)/(3a)<1. Thus all a>=4 give strict gap >1/72. This proves H<=C, either equality or 72H<=71C for every list, and for m>=5 unique equality list (3^k,2^h,1), h=1,2,3 according to residue. It reconstructs the A91 sharp prefix result without relying on its Lean implementation.

Write alpha=(11/6,47/(18rho),23/(6rho^2)); f<=alpha_r rho^m-1/2. Winning unordered pairs of residues are (0,0),(2,2),(0,2) for n mod3 0,1,2, with products beta=(121/36,529/(108rho),253/(36rho^2)). Direct cancellation gives losing relative deficits 8/1089,12/529,68/2277, each >1/140, and beta>3. The displayed layered scores K_n exceed beta_r rho^n for n>=240: summing consecutive products and same-layer terms gives the three source formulas, respectively (121*3^k+66k-9)/4, (529*3^k+66k+31)/4, (253*3^k+66k+11)/4.

For an incomplete a-by-b zero-one transition M, norm squared <=ab-1 by Frobenius. Except (3,3),(3,4),(4,3),(4,4), ab-1<=gamma^(a+b): exact check a,b<=5, then increasing one width at least 5 preserves it because 5((a+1)b-1)<=7(ab-1). The exceptional pairs are entrywise dominated up to permutations by J-E_11; for nonnegative matrices domination bounds the Euclidean norm (apply absolute values to vectors). Its rank-two squared singular values have sum ab-1 and product (a-1)(b-1), by squared 2x2 minors; the larger is (ab-1+sqrt((ab-1)^2-4(a-1)(b-1)))/2. Discriminants 48,97,189 imply it is <15/2,21/2,29/2 respectively, each <gamma^(a+b). Hence norm(M)<=gamma^((a+b)/2) in every incomplete case. Also w<=rho^w for every positive integer w and w<=gamma^w when w>=5 (base check and simple ratio induction).

Call a complete BFS cut good if each boundary has >=22 vertices strictly beyond it. If none exists, in any root's BFS width sequence call a layer central when its entire interval of masses lies inside [22,n-22]. All transitions between consecutive central layers are incomplete. Rooted count to layer j is <=sqrt(w_j) times the product of transition norms, by Cauchy-Schwarz, with each included width receiving two half-powers except the root (enlarge its half-power to a full one). Widths >=5 always charge gamma by Frobenius or incomplete bound. Interior central included layers other than the first/last central layers and the final stopping layer charge gamma by incompleteness on both sides. Remaining rho-charged mass is <=44 (wholly outside) +8 (at most two narrow boundary straddlers) +12 (at most two central boundary layers and stopping layer) =64. Therefore for cumulative mass s_j, P_j<= (rho/gamma)^64 gamma^s_j. The s_j are distinct integers in [1,n]; geometric summation gives

    R(u)<=(7/2)rho^n (gamma/rho)^(n-64).

But for a maximizer sum R=2g-n>5rho^n since K_n>3rho^n and n<=rho^n. This contradicts the preceding bound for all n>=240: after cubing the required comparison is 1000*375^(n-64)>(7n)^3*343^(n-64). Exact integer check at 240 and 343(n+1)^3<=375n^3 for n>=100 give the induction. The finite scalar checks were independently evaluated using exact Python integers (no real approximations).

For any N-vertex graph, the disjoint-arm lemma with f<=2rho^m yields J(v)<=1+2d^2rho^(N-1-d). Check d^2<=5rho^d for d<=7 and extend by (d+3)^2<=3d^2 for d>=5. Vertex deletion sums to g<=N+10(rho^N-1)/(rho-1)<25rho^N (rho>36/25). At a good cut, same-side paths remain shortest in the side plus the adjacent boundary of the opposite side, since longer excursions shorten by completeness. Each such subgraph has at most n-22 vertices, so total same-side error E<=50rho^(n-22)<3rho^n/140<beta_r rho^n/140. The strict comparison uses rho^22=3^7 rho>3^7*(7/5).

Crossing paths factor exactly as in section 2. A nonwinning residue pair or nonoptimal width list loses at least 1/140 of beta_r rho^n (the prefix gap 1/72 suffices). This plus E contradicts K_n. Hence both outward width lists are the optimal compositions, each budget >=23, first width 3, all widths <=3. A missing consecutive edge loses at least P/9 nominal longest arms, P the product of all widths of that side. For the optimum list f=(3*2^h-1/2)*3^k-1/2<3P, so this loses more than (f-1)/27 of the total arms, again exceeding the allowed gap. Thus all consecutive joins complete. The concatenated lists have exactly the canonical endpoint caps by the winning residue pair, up to reversal. Intralayer edges strictly lower score as established above. This proves the analytic tail and completes independent all-graph ACCEPT for n>=115.

## 6. Scope and remaining work

This is an independent mathematical ACCEPT for n>=115 with exact alternate finite replay, plus the earlier independent n1..14 component ACCEPT. The actual weighted half-square graph bridges at n20..30 have also been reconstructed and found sound, but this record does not yet promote n15..114 or claim a second whole-original acceptance: the middle-order proof chain and its actual computational certificates need complete review. A78 pinned half-square replay and A38 separate whole-original review are distinct lanes. The primary source was inspected in published HTML on this date; source convention agrees. No exhaustive novelty clearance or additional original count.
