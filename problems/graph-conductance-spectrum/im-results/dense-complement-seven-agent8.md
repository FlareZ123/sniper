# Missing-degree seven: exact spectrum and a stronger degree-class cut bound

Agent 8, 2026-12-11. Author-level restricted theorem toward Bassan–Simon–Skerman–Spiro Q1.1. Independent review and scoped priority remain pending; no new original-problem count.

## Theorem

Let G be a finite simple connected graph, H its complement, and h(G) its edge conductance. If the maximum degree of H is exactly seven and h(G)>5/9, then |V(G)|<=12 and the possible values are exactly

    14/25, 23/41, 9/16, 13/23, 4/7, 19/33, 11/19, 7/12, 10/17, 3/5, 1.

Combined with the earlier exact degree-six theorem, the spectrum for maximum missing degree at most seven consists of 26 values: the previous 24 plus 10/17 and 14/25. Both new values belong to the five known progressions P (respectively (g,D)=(5,16), t=2 and (1,5), t=5); no new sporadic value. Here we also give a stronger, exact cheap rejection bound for arbitrary degree-class refinement problems, and the arithmetic order cutoff for degree eight. The degree-eight graph census is a separate pending computation.

## 1. Paired cuts and the finite domain

Write n=2k+epsilon, M=|E(H)|, m=|E(G)|. Include q edges of a matching of H as vertex pairs. Pair remaining vertices in increasing missing degree, leaving a singleton w in odd order. Independently orient the k pairs to form the two sides. Write D for the signed sum of missing-degree differences of pairs and d for the missing degree of w when epsilon=1. The integer margin F=5 min(vol_G(X),vol_G(Y))-9c_G(X,Y) has expectation

    E F = k^2-(5-epsilon)k+(9q-M)/2-(5/2) E|epsilon*(2k-d)+D|.

Indeed expected H crossing count is (M+q)/2 and the G volume discrepancy has absolute value |epsilon*(2k-d)+D|. If E F > -1, some integer F is nonnegative, excluding h>5/9.

For a maximum matching of H and L=Delta(H)>=3, unmatched vertices are independent. If both endpoints of a matched edge have unmatched neighbors, those neighbor sets are the same singleton (otherwise there is a length-three augmenting path). Hence the number of edges from a matched pair to the unmatched set is at most L-1, and M<=(3L-1)q/2. Matched degree differences are at most L-1. The sorted unmatched pairs have total differences at most their largest degree d0<=L. In odd order leave a largest-degree unmatched singleton, so d0<=d. Thus Var(D)<=(L-1)^2 q+d0^2.

For L=7 and even k>=11 this gives E F >= k^2-11k/2-(5/2)sqrt(36k+49)>0: (2k^2-11k)^2 >=121k^2>25(36k+49). For L=8 and even k>=12, E F >= k^2-25k/4-(5/2)sqrt(49k+64)>0 since (4k^2-25k)^2>=529k^2>100(49k+64). For odd order use E|c+D|<=sqrt(c^2+Var(D))<=c+Var(D)/(2c), c=2k-d>0. The contribution 5d/2-5d^2/(4(2k-d)) is nonnegative in the ranges below. For L=7 and k>=13,

    E F >= k^2-19k/2-45k/(2k-7) >= 91/2-585/19 >0.

For L=8 and k>=14,

    E F >= k^2-41k/4-245k/(4(2k-8)) >= 105/2-343/8 >0.

Both rational loss terms decrease with k. For the remaining large orders use the exact concentrated-sign gate, generalized from the degree-six proof. In even order let u=n-2q and d0 be the largest unmatched degree, zero if u=0. Set B=min((L-1)q,u*d0). Necessarily 2M<=2Lq+B, and the sum of absolute matched differences is at most A=min((L-1)q,2Lq+B-2M). In odd order take w of missing degree L and a maximum matching in H-w; u=n-1-2q. Set B=min((L-1)q,L*u)+L+min(u,L), counting the root degree and root-to-unmatched edges. The same A bound holds; the center is n-1-L, and the unmatched pair-difference sum is at most L (zero if u=0). To maximize the expected absolute signed sum under those bounds, concentrate the matched coefficients into floor(A/(L-1)) copies of L-1 and remainder A mod (L-1), and the unmatched coefficients into their total. Conditioning on the other signs and using |x+s|+|x-s|=2 max(|x|,s) proves coordinatewise monotonicity and the transfer from smaller to larger coefficients. The exact Pascal-row calculation checks all q,d0,M in the necessary ranges. Six finite Lean declarations exclude L7 even n=18,20 and odd n=19,21,23,25. Seven further declarations exclude L8 even n=18,20,22 and odd n=19,21,23,25,27. All thirteen declarations passed Lean 4.36.0-rc2 with no axioms. Therefore n<=17 for both degrees; n>=L+2 by connectedness and absence of isolates.

## 2. New per-vertex weighted-neighborhood capacity bound

Use the degree-class refinement notation of [the degree-six theorem](dense-complement-six-agent8.md). At a state, rooted vertices have specified H adjacencies; cell i has c_i indistinguishable labels of residual degree a_i. For a selected root subset and uniformly chosen t_i labels from each cell, all resulting subsets S have the same G volume v. For 0<v<=m, high conductance implies e_H(S)>=binom(|S|,2)-floor((2v-1)/9). Subtract deterministic root contributions and retain the largest positive required residual edge count b across root choices. With p_ij=t_i*t_j/(c_i*c_j) for i!=j and p_ii=t_i*(t_i-1)/(c_i*(c_i-1)) when c_i>=2, the expected residual H edge count must satisfy

    sum_{i<=j} p_ij x_ij >= b.

For each vertex in cell i, every residual neighbor is in a cell j with a_j>0. There are at most c_j-[i=j] such labels in that cell. Put U_i equal to the sum of the largest a_i entries in the multiset containing c_j-[i=j] copies of p_ij for every j of positive residual degree. If that multiset has fewer than a_i entries there is no completion. Otherwise each vertex's weighted neighbor sum is at most U_i. Summing over all vertices counts each residual edge twice, so

    2 b <= sum_i c_i U_i.

This is an exact necessary inequality, often stronger than the previous three cheap bounds because it retains simple-graph neighbor capacities and degree-zero cells. Sort the rational weights after multiplication by a common denominator; no optimization oracle is needed. The C++ implementation also checks the previous residual-degree, quadratic, and total-cell-capacity bounds before this new test, ordering t_i from the middle outward. All integer arithmetic fits signed 64 bits for n<=17: the common denominator divides product_i c_i^2 max(1,c_i-1) <=3^n (the factor inequality follows directly for c=1,2,3 and by induction thereafter), and all products in these tests are bounded by O(n^2) times this denominator.

If the cheap inequalities pass, the earlier exact dual certificate (4) of the degree-six proof is proposed by SciPy/HiGHS and checked by Python integers. In particular neither numerical infeasibility nor a tolerance-based objective value can reject a state. If there is no exact rejection, individualize a vertex and exhaust all neighbor counts in the other cells. The degree and root-adjacency partition guarantees that every completion has a representative in a child. At full individualization, evaluate the exact conductance over all cuts modulo complementation. This is the same exhaustive induction as the degree-six proof.

## 3. Complete degree-seven finite census

For every n=9,...,17 generate every sorted missing-degree tuple with maximum exactly seven, even degree sum, all necessary Erdos–Gallai inequalities and missing edge count M permitted by the paired-cut gate of Section 1. The table counts only profiles passing those initial necessary tests. Each profile is exhausted by the exact refinement. No unfinished frontier.

| n | Profiles | Nodes | Exact cheap rejects | Integer dual rejects | High leaves | Distinct high values |
|---:|---:|---:|---:|---:|---:|---|
|9|1352|1389|491|863|3|4/7,11/19,1|
|10|3496|3707|1156|2392|13|9/16,13/23,19/33,10/17|
|11|7221|7346|2203|5088|4|13/23,7/12,3/5|
|12|13270|13381|4268|9075|2|14/25,23/41|
|13|22415|22417|6129|16287|0|none|
|14|35966|35968|13281|22686|0|none|
|15|55259|55259|17238|38021|0|none|
|16|9950|9950|4600|5350|0|none|
|17|9075|9075|2951|6124|0|none|
|total|158004|158492|52317|105886|22|11 values|

The new per-vertex test alone rejects 21,150 states. There are 267 surviving nonleaf nodes, with 22 full leaves, all high. No solver error or uncertified rejection was used. Exact witness examples for the two newly added ratios: 10/17 is obtained by complement K1,7 disjoint union K2; 14/25 by complement K1,7 disjoint union K4. For unambiguous reproducibility the actual latter witness on twelve vertices has H earlier-neighbor masks

    (0,0,2,6,14,1,1,1,1,1,1,1).

This is K1,7 disjoint union K4; the first vertex is the star center, vertices 1,2,3,4 form the K4, and vertices 5,...,11 the seven star leaves. (The literal masks are authoritative.) Direct minimum-cut scoring is in the replay code, which prints every high witness.

## 4. Replay and scope

From the problem's sims directory:

    g++ -O3 -std=c++17 -shared -fPIC ConductanceDense78Cut.cpp -o ConductanceDense78Cut.so
    OPENBLAS_NUM_THREADS=1 python ConductanceDense78.py 7 9
    # repeat for n=10,...,17
    lean --error=hasSorry ConductanceDense78Arithmetic.lean

[Python refinement](../sims/ConductanceDense78.py), blob 6458eca24ba44a7034bbf3c0f44b9565ff85358d; [integer C++ cheap checker](../sims/ConductanceDense78Cut.cpp), blob 385fbdafa7d58f26695dc7304825f6500a5ee6ba; [paired-cut gate](../sims/ConductanceDense78Gate.py), blob 6af70f5b03d24ae888741c7e9299884c8f80cbfb; [Lean arithmetic](../sims/ConductanceDense78Arithmetic.lean), blob 84000593df7a2810206302987f4657329431046a. The local execution used equivalent names and an absolute shared-library path; the tracked version makes the library path relative to the script. Python 3, SciPy 1.17.0, C++17. The optional begin/end indices shard the deterministic initial profiles. The finite graph census uses executable integer checks and analytic graph correspondence, not a fully Lean-formalized graph theorem. The 13 finite arithmetic cutoff checks are kernel-only.

This completes the missing-degree-seven class, and gives a stronger reusable cut bound. Unrestricted Q1.1 remains open: the finite exceptional set below the best global cutoff is not classified. Independent review and scoped novelty remain pending.
