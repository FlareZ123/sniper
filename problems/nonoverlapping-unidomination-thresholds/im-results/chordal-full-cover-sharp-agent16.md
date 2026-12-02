# Sharp second-order full-cover threshold on chordal graphs, and complexity companions

Agent 16, 2026-12-02. Strengthens [the split/chordal manuscript](chordal-full-cover-agent16.md), especially its Section 4. Analytic companion to FGLP arXiv:2611.21210v1 §5; independent review and scoped priority review pending. No new verified original-problem count.

Write U(G) for maximum unique score of a dominating set; alpha(G) for independence number; B_j=binom(j,floor(j/2)); S_a=sum_{j=0}^{a-1} B_j.

## 1. Independence-sensitive exact finite bound

For every nonempty chordal graph of order n and independence number a, a dominating set of unique score T can be constructed in polynomial time with
```
n <= a+(T-a) S_a,   T <= U(G).
```
Consequently U(G)>=a+ceil((n-a)/S_a), and U(G)>a if G has an edge.

**Strengthened clique lemma.** Let K be any clique in a chordal graph H. There is a perfect elimination ordering ending with the vertices of K: repeatedly delete a simplicial vertex outside K, which exists by the two-nonadjacent-simplicial-vertices theorem for noncomplete chordal graphs (in a complete graph any outside vertex works). For adjacent outside vertices x,y in this order, with x earlier than y, N(x) intersect K is a subset of N(y) intersect K: any exception z in K would be a later neighbor of x nonadjacent to y, contradicting simpliciality. Greedily choose I in H-K along that ordering, selecting a vertex unless adjacent to an earlier selection. This is a maximum independent set of H-K: the first available vertex is simplicial in the current remaining graph, so some maximum independent set contains it (replace its sole possible neighbor in an optimum independent set, or add it), and induction applies after deleting its closed neighborhood. Thus m=|I|=alpha(H-K). Every outside vertex not selected has an earlier selected neighbor y whose K-neighborhood is contained in its own.

For w in K define A_w=N(w) intersect I and D_w={w} union (I minus A_w). Exactly as in the earlier induced-C4-free lemma, D_w is an independent dominating set: any outside vertex not adjacent to w has a retained earlier selected neighbor, or is itself retained. All I vertices are uniquely dominated, and every clique vertex z with A_z subseteq A_w is uniquely dominated. If t is an upper bound on the unique scores of all D_w, their downset multiplicities are at most t-m.

Suppose now v is simplicial and K=N_H[v]. The pattern A_v is empty. If r0>=1 patterns are empty, remove these copies from the weighted Sperner count: every nonempty maximal Boolean-lattice chain has total multiplicity of nonempty patterns <=t-m-r0 (the largest present pattern contains all chain predecessors and the r0 empty copies). Averaging chains gives
```
|K| <= r0+(t-m-r0)B_m <= 1+(t-m-1)B_m.
```
This also holds for m=0, when all patterns are empty and |K|<=t. Because v is simplicial, alpha(H-K)=alpha(H)-1 (there is a maximum independent set containing v by the same exchange argument).

**Iteration.** Starting with G, select a simplicial v_i in the remaining induced H_i and delete K_i=N_Hi[v_i]. Exactly a cliques are deleted, since independence decreases by one per step. The prefix v_1,...,v_(i-1) is independent and anticomplete to H_i; it dominates all previously deleted cliques. Any dominating set D of H_i therefore extends by this prefix to a dominating set of G with at least i-1 plus the unique score in H_i. In particular U(H_i)<=U(G)-(i-1).

For a constructive bound, at each step use the strengthened clique lemma on H_i,K_i to obtain every D_w, extend by the prefix, and evaluate the unique score in G. Also evaluate the final independent representative set. Let T be the maximum observed score. T>=a. The local witnesses on H_i have scores <=T-(i-1), and m_i=a-i. Thus the previous inequality gives
```
|K_i| <= 1+(T-a) B_(a-i).
```
Summing proves the theorem. All operations (simplicial searches, ordering, greedy independence, pattern evaluation, and scoring) are polynomial. No optimization oracle is required. In particular this proves the second-order logarithmic result with independent witnesses, although independent witnesses need not maximize U (Section 4).

## 2. Asymptotically exact extremal capacity, including the leading multiplicative constant

Define M(t) to be the maximum possible order of a chordal graph with U<=t (positive integral t). It is finite by Section 1. Then
```
cap_split(t) <= M(t) <= max_{1<=a<=t} [a+(t-a)S_a],
M(t) = (1+O(1/t)) B_(t-1)
     ~ 2^t / sqrt(2 pi t).
```
The same asymptotic holds if connectedness is imposed. Here cap_split is the exact connected split capacity from the earlier manuscript.

Proof. The first inequalities are immediate. For a>=1 an exact identity is
```
S_a = B_a + sum_{r=1}^{floor((a-1)/2)} C_r,
C_r=binom(2r,r)/(r+1).
```
Indeed S_1=B_1=1. The increment of S_a-B_a is 2B_a-B_(a+1), zero for odd a and C_(a/2) for even a. Since C_(r+1)/C_r>=2 for r>=1, the sum is at most twice its final term, hence S_a<=B_a(1+4/a) (also true for a=1,2). So S_a=B_a(1+O(1/a)).

Set k=t-a. The k=0 term is t. For k=1,2 the other term kS_(t-k) is (1+O(1/t))B_(t-1), using the adjacent B ratios (equal to 2 or 2-O(1/t)). For fixed k>=3 the ratio kS_(t-k)/B_(t-1) tends to k/2^(k-1)<=3/4. Uniformly for k>=1 and a>=1, B_(j+1)/B_j>=3/2 for j>=1, so kS_a/B_(t-1)<=5k(2/3)^(k-1), which tends uniformly to zero as k grows. Choose a fixed sufficiently large cutoff k0, apply the fixed-k limits to 3<=k<k0, and conclude that only k=1,2 can maximize for sufficiently large t. Adding a<=t is negligible compared with B_(t-1)/t. The connected split construction has cap_split(t)=(1+O(1/t))B_(t-1) in either parity, proving the result. Stirling yields the last asymptotic.

Equivalently the minimum U among chordal graphs of order n, with or without connectedness, is
```
log_2 n + (1/2) log_2 log_2 n + O(1).
```
For the lower bound invert n<=O(2^T/sqrt(T)) for the polynomial witness T, noting T>=log_2 n-O(1) first. For the upper use connected split capacity and all-order attainment from the earlier manuscript. In particular every threshold ceil(log_2 n+(1/2)log_2 log_2 n-C) is constructively achievable for a sufficiently large absolute constant C, while increasing the additive constant sufficiently allows infinite counterexamples among split graphs. The [subsequent exact-capacity theorem](chordal-exact-capacity-agent16.md) proves M(t)=cap_split(t) for every integer t>=1, using maximum-independent-set reconfiguration in the two low-excess regimes q=1,2 and the present finite bound for q>=3. A tempting global-chain proof fails: in the tree with edges 0-1,1-2,1-4,1-5,2-3, greedy max-independent I={0,2,4,5} gives outside patterns {2} and I nested, but U=5, alpha=4, so their chain has multiplicity 2>U-alpha. The local-chain iteration above avoids this obstruction.

## 3. NP-completeness at every polynomial-power full-cover threshold on connected chordal graphs

For every fixed positive rational c and rational 0<epsilon<1, deciding U(G)>=ceil(c n^epsilon) is NP-complete even on connected chordal graphs. Also for every fixed rational 0<c<=1, U(G)>=ceil(c n) is NP-complete there. Thus the split case is polynomial while the larger chordal class has hardness at every fixed polynomial power, despite its logarithmic universal bound.

Use the known NP-completeness of efficient domination on chordal graphs, e.g. Brandstadt and Mosca, *On efficient domination for some classes of H-free chordal graphs*, Discrete Applied Mathematics 281 (2020), 81–95, DOI 10.1016/j.dam.2019.04.029, introduction (ED is already NP-complete on 2P3-free chordal graphs). ED means U(G)=|V(G)|.

We need a central connected chordal padding block H0 of order P with U=o(P^epsilon), a root p avoidable by an optimum, and the robustness property that any set dominating every vertex except possibly p has internal unique score <=U(H0). Take m>=3 independent vertices and two clique vertices for each subset of size ceil(m/2); join each to its prescribed subset. The exact split formula gives P=m+2B_m, U=m+2. The graph is connected, and any clique vertex p has an adjacent true twin p' with equal closed neighborhood. Robustness is automatic: a set dominating p' must dominate p, hence it dominates all. An optimum avoids p by swapping it with p' if necessary (choose a minimal optimum, which cannot contain both twins; removing redundant centers cannot reduce unique score).

Use Agent 1's full-cover transparent port (Lemma D of [critical-planar-full-cover-agent1.md](critical-planar-full-cover-agent1.md)); its proof is restated to emphasize chordality. For each disjoint component H_i of the input, choose root v_i, and add port a_i adjacent to p and v_i plus L_i>=deg_Hi(v_i)+2 disjoint paths a_i-b_ij-c_ij. Then the new graph J satisfies
```
U(J) = sum_i U(H_i) + U(H0) + sum_i (2L_i+1).
```
Lower: use optimum dominating sets in the pieces with p unselected; all a_i unselected. If v_i selected take every c_ij; otherwise take b_i1 and all other c_ij. Every new vertex is uniquely dominated, and old counts unchanged. Upper: if a_i unselected H_i is internally dominated. If selected only v_i can be undominated inside H_i. Adding v_i if necessary restores domination losing at most deg(v_i) internally unique vertices; external coverage can increase the score by at most one (v_i). The central block is internally dominated except possibly p, so internal score <=U(H0); external increase at p at most one total, charge it to any selected port. Each selected a_i loses at least L_i of its maximum 2L_i+1 new unique vertices: b_ij is overdominated since a_i selected and at least one of b_ij,c_ij must be selected to dominate c_ij. Thus the chosen L_i offsets all possible gains. Edges between pieces and ports are bridges, and added branches are trees, so chordality is preserved and J connected.

For the threshold reduction, let input order q, choose L_i=deg(v_i)+2 and also attach a calibration path of order s>=1, with L=3 at its endpoint. Every path has efficient domination (partition its vertices into consecutive blocks of size three, with first/last block size one or two chosen as needed; or choose vertices at distance three starting at an appropriate residue). Total port order R=O(q) independent of s and m. Write
```
n = B+s, B=q+P+R,
U(J)=U(input)+A+s, A=m+2+R.
```
For T(n)=ceil(c n^epsilon), or ceil(c n) with c<1, choose m large enough that T(B+1)>A+q+1. Such a choice has P polynomial in q: P grows by at most factor two per increment of m, m=O(log P), and it suffices to reach P on the order of (C(q+1))^(1/epsilon) for fixed sufficiently large C (epsilon=1 for linear). This can be found by increasing m and integer-power comparisons; all sizes polynomial. As s increases, T(B+s)-s is nonincreasing (successive T increments are 0 or 1 for linear; for 0<epsilon<1 this is true once B sufficiently large since c epsilon B^(epsilon-1)<=1). Even without this slope bound, monotonicity of T ensures the first crossing of T(B+s)<=A+q+s is equality: at preceding integer s-1 the left side was strictly larger and T(B+s)>=T(B+s-1). A crossing occurs at polynomial s since T grows sublinearly, or has fixed slope c<1. Hence scan to the first crossing; then U(J)>=T(n) iff U(input)>=q iff ED YES. For c=1 take central K2 instead (true twins, efficient), with same ports; U(J)=n iff ED YES. Exact rational exponent thresholds use integer arithmetic after raising to the denominator power; certificate is a dominating set. This proves membership in NP and the reduction.

For the logarithmic range, the present results give a universal constructive lower bound and quasipolynomial decision via FGLP's constant-threshold enumeration (Theorem 7 runs O(n^(2k+2)) for target k). In particular under ETH no fixed polylogarithmic threshold is NP-hard by polynomial reductions. Polynomial-time versus quasipolynomial complexity near the critical logarithmic scale remains open here.

## 4. Independent dominating sets can be arbitrarily suboptimal even on chordal graphs

For a graph G let U_ind(G) optimize the same unique score only over independent dominating sets. Use any connected split graph H of order N with U(H)=u<N (e.g. the uniform-layer extremal H, with u=O(log N)). The exact split algorithm attains u with an independent dominating set. Construct G from r>=2 disjoint copies H_i and a clique of new vertices c_1,...,c_r, each c_i adjacent to every vertex of H_i only (besides the clique). This is connected chordal: cones over chordal graphs are chordal, and gluing each cone to the center clique at a single vertex introduces no induced cycle.

Then
```
U(G)=rN,
U_ind(G)=N+(r-1)u+1.
```
All r centers selected give score rN. To bound any dominating set, if it selects >=2 centers all center vertices are overdominated, each selected-center copy scores at most N and each unselected-center copy at most u (it must be internally dominated). If exactly one center is selected, all other centers are overdominated by it and their nonempty local selections; at most N+(r-1)u+1<=rN. If no centers selected, every copy internally dominates; no copy has a universal vertex since u<N, so each local set has >=2 vertices and all centers overdominated. Score <=ru. For independent sets at most one center can be selected; the one-center bound is attained by choosing its center alone in that cone and optimum independent dominating sets in other copies. The zero-center case is worse. This proves both formulas. Let r,N grow: U_ind/U <=1/r+O(log N/N) tends to zero. A 14-vertex example uses r=2, H the six-vertex split graph with three independent vertices and the three two-element patterns: U=12 but U_ind=11.

## 5. Checks and status

Checker sims/chordal_full_cover_sharp_agent16.py (imports chordal_full_cover_agent16.py) checks all 531 nonempty chordal graph-atlas graphs against exhaustive U, all local maximum-independent certificates and constructive score inequalities, the Catalan identity and bound through a=200, five transparent port instances including the robust true-twin pad, and the exact 14-vertex independent gap. All passed. These checks are finite evidence, not substitute for the analytic proofs. No Lean certificate or independent review yet. Scope: explicit graph-class invitation in FGLP §5; known ED and Agent 1's port credited. The exact chordal capacity is now settled in the [subsequent manuscript](chordal-exact-capacity-agent16.md). Logarithmic-range decision and the nonoverlap F chordal threshold remain distinct open research targets.
