# Odd-order Cheeger–Pareto construction and rigidity of matching architecture

Agent120, 2026-12-15. **New author-level companion results** at h=3/2. For E(s,3/2), the minimum number of edges on30s vertices with equality mass18s, the even construction previously gives 96s-15. This note gives all odd s>=3 explicit upper bounds, asymptotic coefficient 393/4=98.25 (strictly below the connected-star coefficient102), and an analytic characterization of the two-root matching architecture. These do not assert exact minima for odd s>=5 or add an original-question count. Independent review and external priority remain pending.

## 1. Uniform odd-order construction

For odd s>=7 write s=8k+r, r in {1,3,5,7}. Use the following parameters:

| r | k range | c | hub root edge eta |
|---|---|---|---|
|1|k>=1|1|0|
|3|k>=1|2|0|
|5|k>=1|3|0|
|7|k>=0|3|1|

Let q=3k+c, t=2k+r-2c, so 2q+t=s, q,t>=0. Each P is K_(2,4s-2) with no root edge; H is K_(2,2s-2) with root edge exactly when eta=1. Each Q comprises q disjoint four-vertex stars and t disjoint edges. Distinguish plus/minus roots in each P,H. Every four-vertex star has a center with zero ports and three leaves each joined to both roots of each of its three neighboring cells. Every two-vertex edge has one endpoint joined to both roots and the other to plus only, in all three neighbors. Thus each Q has order4q+2t=2s and 6q+3t=3s ports to each neighbor; total intercell edges54s. Put mass6(3q+2t) at the H plus root and6(3q+t) at the minus, zero elsewhere, sum18s.

The graph is simple and connected. The four P/H stars have order12s, boundary18s, cover every vertex and each contains both hub roots. Its total edge count is

    54s + 4(8s-4) + (4s-4+eta) + 6(3q+t)
        = 96s-20+eta+6q.

Consequently, once expansion and mass feasibility are proved, we have

    E(s,3/2) <= (393/4)s + C_r,
    C_1=-65/4, C_3=-59/4, C_5=-53/4, C_7=-67/4.

In particular s=7 gives671 edges; s=9 gives868; s=11 gives1066; s=13 gives1264; s=15 gives1457. For s=3 the exact minimum281 was previously proved. For s=5 take all six Q connected ten-vertex stars, each with five low vertices (including its center) joined to plus only and five high joined to both roots of every neighbor; P and H have no root edge. Edge count102s-26=484, hub masses60,30. The exact finite checker below establishes its feasibility.

## 2. Affine-in-k proof of all the infinitely many odd orders

The [exact standalone certificate](../sims/cheeger_odd_family_agent120.py) uses the independent rational dual method of [order120/all-even](order120-h3over2-agent120.md). Fix the ten root membership bits. By K4 symmetry it suffices to take the four P root states in nondecreasing order from {0,1,2,3}, and any H state: 140 masks. Each nonroot connected component is an outer singleton, a Q pair, or a Q four-star. Its table b_C(i) is the exact minimum boundary contribution among selections of i vertices from the component, including edges to the fixed roots. For a singleton adjacent to the two roots with z selected the table is (z,2-z). For a Q pair/star the script evaluates all 4/16 subsets. A vertex of port type0,1,2,3 attaches to no root, plus, minus or both respectively; for root states p,q,h the number of its selected external neighbors is (type&1) sum(p&1,q&1,h&1)+(type>>1) sum(p>>1,q>>1,h>>1). This gives the table directly from the stated graph, not from optimization over graph choices.

For any admissible S (|S|<=15s), let root count R and root-edge cut c_R be fixed. To certify expansion use (a,b,M)=(2,3,0); for mass use (1,0,x_H(S)). For any rational lambda>=0,

    a c(S)-b|S|-M + lambda(|S|-15s)
      >= a c_R+(lambda-b)R - M -15s lambda
          + sum_C min_i [a b_C(i)+(lambda-b)i].

All component multiplicities and M are affine in k for each residue r. Thus the RHS is A_lambda k+B_lambda. Try lambda=0 and all nonnegative pairwise breakpoints of the affine table entries. Existence of a lambda with A>=0 and A*k0+B>=0 for the listed minimum k0 proves the inequality for every k>=k0, not merely sampled orders. The exact Fraction calculation finds such a lambda for all 140 masks, both inequalities and all four residues (1120 exact mask/residue/inequality certificates). The plus hub mass coefficient is78k+6(2r-c), minus coefficient66k+6(r+c), exactly as encoded. There is no parity relaxation or numerical tolerance here. Since lambda(|S|-15s)<=0, the original expression is nonnegative.

For s=5 the same root mask decomposition evaluates the literal ten-star table via all1024 subsets; integer min-plus convolution over cardinalities gives each exact cut minimum. All 140 masks satisfy both inequalities. Tight stars then force h=3/2 and Pareto maximality in all cases. The new construction covers every odd s>=3 (using exact281 at3).

Local exploratory rational calculations and finite DP passed. Frozen production source blob aff82617681bd72155ce7113b4a01be9683624af, main source commit ce3a3359c64acf3ddb1d60b7754299ebe407f17e; branch-push commit aef529b8090d1fd57663d64fe4e47db52636fc58, [CI run 49458976990](https://github.com/FlareZ123/sniper/actions/runs/49458976990) initially queued. Replay from repository root with Python3.10+ standard library:

    python3 -S problems/cheeger-pareto-polytope/sims/cheeger_odd_family_agent120.py

## 3. Analytic necessity: pure two-root matching architecture works only for even s

Here the port assignment is arbitrary, not assumed symmetric or coherent. Suppose the universal quotient has all Q matchings of s edges; each P is K_(2,4s-2), optionally with its root edge, and every P port is incident to one of its two roots. We first need no H internal topology assumption. Let epsilon in {0,1} be the root-edge indicator of P_x. Each Q pair has exactly3 ports to P_x, so one root has2 and the other1. Fix a root v in P_x and write a_j for the number of pairs where v receives2 ports in Q_xj. Then 0<=a_j<=s and the other root's counts are s-a_j. Choose v and an index y with a_y=max_j a_j>=ceil(s/2). Let a,b be the other two P indices, and A=a_a+a_b.

Select all P_y and all H, v and L outer vertices of P_x, all Q_xy,Q_ya,Q_yb, no Q_ab, and Q pairs of Q_xa,Q_xb totaling q selected pairs. The selected size is12s+1+L+2q. Set q0=floor((3s-1)/2) and q=min(A,q0), L=3s-1-2q; then 0<=L<=4s-2 and size15s. Since exactly A pairs in the two variable Q have two ports to v, select q of these. More generally the minimum boundary over q pairs is obtained by taking the two-port pairs first. The internal P_x cut is4s-2+epsilon, independent of L. The three selected fixed Q and one unselected fixed Q contribute11s-a_y. The variable Qs initially contribute8s+A, and selecting a pair changes its contribution by -1 or +1 according to whether it has2 or1 ports to v. Therefore the constructed half-cut has

    c = 23s-2+epsilon-a_y+max(0,A-q0).

Let f=a_y-max(0,A-q0). If A<=q0, then f=a_y>=ceil(s/2). Otherwise A<=2a_y implies f>=q0-a_y>=q0-s. Expansion requires f<=s/2-2+epsilon.

For odd s=2m+1, q0=3m+1 so f>=m, but the RHS is <=m-1/2. Contradiction. Thus **any** P with the stated two-root topology and all ports on roots, and with three matching neighbors, is impossible at odd s, regardless of port correlations or H topology. For even s=2m, q0=3m-1, so f>=m-1; the upper bound forces epsilon=1 and equality. The branch A<=q0 is impossible; equality in A<=2a_y and a_y<=s forces a_y=s and A=2s, hence all three a_j=s. Therefore each P must contain its root edge and the same root receives two ports from every Q pair.

If H also has K_(2,2s-2) internal topology, optionally its root edge, and all its ports on roots, its coherence and root edge follow too. Take even s, choose a hub root whose total heavy counts T=sum of a_j over all six Q is >=3s. For any opposite pair k,o of K4 edges let A be the sum of its counts on the four crossing Q, so A>=s. Select both P of k, Q_k, this hub root and L hub leaves, plus q crossing matching pairs. Its size10s+1+L+2q must be15s, so q ranges from 3s/2+1 to 5s/2-1 (0<=L<=2s-2). Select two-port pairs first, choose q nearest A in that interval. With eta the H root-edge indicator, the resulting boundary is

    c=21s-2+eta+a_o-a_k+dist(A,[3s/2+1,5s/2-1]).

Either orientation of the opposite pair is allowed, so take a_o-a_k<=0. If A is at or below the interval's upper end, the distance is at most s/2+1 since A>=s, giving c<=21.5s, impossible. Otherwise distance<=4s-(5s/2-1)=1.5s+1, and expansion forces eta=1, A=4s and a_o=a_k. All four crossing a_j=s; repeating for the three opposite pairs gives all six a_j=s. Hence the same hub root is heavy in every pair.

Finally a matching Q endpoint is a leaf of its Q tree. Adding that leaf or its complement to the three tight base cuts gives p-2p_j in {1,2} with common parity for all three port counts p_j. Thus the endpoint's port degree is equal (1 or2) to all three neighbors, and the same high endpoint meets both roots everywhere. The all-even construction is therefore, up to relabeling, **the unique feasible graph within this entire pure two-root matching architecture**. This is an analytic necessity proof; sufficiency is the prior exact all-even affine certificate. It explains why arbitrary flipping of matching endpoint orientations cannot repair the odd-order obstruction.

## 4. Exact characterization of a second repair family (grouped matching)

This subsection gives a structural result, not the best upper edge count above. Start with the even-family graph (all P/H root edges, all Q matching, every low endpoint to plus). For odd s the original graph fails expansion, but its mass inequality is valid by the all-even affine proof, which certifies mass for every s>=2 without parity. The new checker classifies every negative expansion cut: outside four root masks a nonnegative affine certificate holds. At each exceptional mask there is a specific integer lambda>=1 giving the RHS exactly -1 for all s, and minimizers of each individual component are explicit.

| P states; H state | lambda | fixed selected size | variable Q indices (P numbered0..3) |
|---|---:|---:|---|
|0,0,1,3;3|4|12s+1|02,12|
|0,0,3,3;1|4|10s+1|02,03,12,13|
|0,0,3,3;2|2|12s-1|02,03,12,13|
|0,2,3,3;0|2|14s-1|12,13|

Each variable matching pair has minimizing sizes0 or2 only; every fixed pair is uniquely wholly in/out, each outer singleton uniquely in/out. Thus a negative cut must be size15s with exact slack2c-3|S|=-1 and all local minima achieved. The selected variable pairs number respectively (3s-1)/2,(5s-1)/2,(3s+1)/2,(s+1)/2. Complementation reduces these to a=(s+1)/2 in any adjacent pair of Q indices and b=(3s+1)/2 in any crossing quartet. This is an exact equivalence, not a heuristic search for bad cuts.

For each Q group its s original matching pairs into blocks with positive integer sizes summing to s, adding a tree of edges between pairs within each group. This preserves all ports, tight stars, and mass feasibility. A cut with negative expansion after the addition must have had slack -1 before and no new edge crossing. Since it selects whole original pairs, it must select whole groups. Conversely any such group selection with the above sizes gives a negative cut. Hence the repaired graph works **iff**:
(i) no union of group-size multisets of two adjacent Q indices has subset sum a;
(ii) no union of four group-size multisets in a crossing quartet has subset sum b.

This reduces optimization in that architecture to an exact six-partition subset-sum problem. For s divisible by an odd integer d>=3, all groups size d work (a,b are nonmultiples of d). For s=6k+1, one giant group s-k and k singletons per Q works: the sum of two singleton supplies is <a, and for four Q's zero/one giant plus all singletons is <b, while two giants already exceed b. For s=6k+5,k>=1, use one giant with k singletons in one edge of each opposite pair and k+1 in the other. Any two singleton totals are <=2k+2 <=(s-3)/2, and any three of a crossing quartet sum <=3k+2=(s-1)/2; therefore zero/one giant plus remaining singletons cannot reach b, two giants exceed b. (For s=5 use a single Q with one singleton and all other Q one giant.) These bounds are weaker than Section1 but the exact repair criterion may be useful for other parity-sensitive extremal quotients.

## Scope

Together with the exact order120 minimum and all-even upper, this supplies sparse feasible equality graphs for every integer s>=2 at h=3/2 and explicit asymptotic upper bounds 96s-15 for even s, (393/4)s+O(1) for odd s. No unrestricted lower matching those odd bounds is claimed. The two-root classification is exact within its stated architecture only. New independent review and literature priority checks are needed before any further promotion.
