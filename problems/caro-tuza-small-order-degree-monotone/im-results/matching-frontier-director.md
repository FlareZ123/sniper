# Exact largest exception for equal-degree-edge-free matching deletions

**Director, 2026-12-13. Author-level theorem and construction; independent reviews and scoped priority pending.** The original universal yes/no answer is already verified; this is a new companion and an improved unconditional lower bound on the largest exception, not another original count.

## Theorem

Let r>=6, T_r=r(r+1)/2, and let H_r be the class of graphs obtained from a complete multipartite graph with at most r nonempty parts by deleting a matching, with no equal-degree edge (R=0). Then the largest n>=T_r for which some H in H_r satisfies e(H)>f(n,r+1) is exactly

    L_r=(3r^2-9r)/2-2.

There is an explicit witness at L_r with mp(H)<=r and e(H)=f(L_r,r+1)+1. Thus the unrestricted largest exception E_r>=L_r, strengthening the A141 lower bound by one. The upper bound here is ONLY for H_r, not the unrestricted problem. At r=6 the new witness has 25 vertices and 248 edges, versus f(25,7)=247.

## 1. Benchmark and deletion accounting

For p>=1 and N>=T_p let F_p(N) be the minimum squared sum of p distinct positive integers totaling N. Write N=T_p+pq+t, 0<=t<p. As in A141/A145, the unique sorted minimizer is c_i=q+i+[i>p-t]. Indeed if the nondecreasing sequence b_i-i has a spread of at least two, increase its last minimum and decrease its first maximum, preserving strict order and positivity. The modified sizes differ by at least three, so the squared sum drops by at least four. Thus
    f(N,p+1)=(N^2-F_p(N))/2,
    F_p(N)=N^2/p+p(p^2-1)/12+(p+1)t(p-t)/p.
For p=1 the formula holds trivially. Here and below deficiency means n-degree, not n-1-degree.

Consider nonempty multipartite parts of sizes a_i with at most one deleted incident cross edge per vertex. A part is full if every vertex loses one edge, and partial if some but not all lose one. Put b_i=a_i+1 for full parts, b_i=a_i otherwise; b_i is the minimum deficiency of that part. If two b_i coincide, choose minimum-deficiency vertices from both. If either is incident to no deleted edge, they are adjacent, violating R=0. Thus both parts must be full; all their cross edges would need to be deleted by a matching, possible only for two singletons joined by their deleted edge. Merge that pair into an independent part of size two, absorbing the deleted edge. At most two parts can share this b=2, so the resulting representation has pairwise distinct b_i. The graph and R=0 are unchanged; write p<=r for the resulting number of parts.

For a partial part b_i, no other part may have b_j=b_i+1. If another part is not full, its minimum-deficiency vertex loses no edge, so it is adjacent to a covered vertex of the partial part of the same degree. If full and of size >=2, at least one of its vertices is adjacent to that covered vertex. If full singleton, b_j=2 implies b_i=1, impossible for a partial part. Thus every deficiency interval is disjoint from all other parts' intervals. In particular any degree-monotone path visits at most one vertex in each part (a repeated visit would have to pass through a different interval and then return, contradicting monotonicity). So mp<=p for all graphs in this class.

Sort the distinct b_i. Let S be the set of full parts, s=|S|, and let P count deleted-edge incidences in partial parts. Then sum b_i=N+s and the total of vertex deficiencies is
    C=N^2-2e(H)=sum_i a_i b_i+P=sum_i b_i^2-sum_{i in S}b_i+P. (1)
Here P>=0. For s=1, every vertex in the unique full part must be matched to a vertex outside it, so P>=b_i-1 and C>=F_p(N+1)-1>F_p(N). For s=0 immediately C>=F_p(N). For s=2, with selected b-values u<v, at least v-u vertices of the larger full part cannot be matched to the smaller one, so P>=v-u. In particular
    C>=sum b_i^2-2u >= sum b_i^2-2b_(p-1). (2)
If p=2, s=2 is impossible: distinct sizes cannot both be covered by a bipartite matching without outside endpoints.

## 2. Optimal distinct labels, and exact residue cost

For 1<=s<=p and fixed total N+s, the minimum of sum b_i^2 minus the sum of the s largest b_i is attained at the canonical tuple c(N+s). To see this, the same compression step above reduces the squared sum by >=4 and changes the top-s sum by at most one. Repeated compression terminates at the canonical tuple and reduces the objective. Similarly, sum b_i^2-2b_(p-1) has its minimum there, and every noncanonical tuple costs at least two more than that minimum (a step changes the chosen coordinate by at most one). These are lower bounds over all distinct label tuples; no graph realizability of intermediate tuples is needed.

Define
    Delta_s(N)=F_p(N+s)-F_p(N)-sum of the s largest entries of c(N+s).
At fixed q, the minimum over t is at t=p-s:
    D_s=s(q-p+(3s+1)/2). (3)
More explicitly, for t<=p-s,
    Delta_s=D_s+2s(p-s-t).
For t>p-s, put w=t+s-p, so 1<=w<s; then
    Delta_s=D_s+w(2(p+1-s)-1). (4)
Proof: an increment of N increases the largest as-yet-unincremented coordinate q+i by one, adding 2(q+i)+1 to F_p. If t+s<=p, the indices for s increments are p-t,...,p-t-s+1, and all s largest coordinates in c(N+s) have already received the increment. Their sum is s(q+p+1)-s(s-1)/2. Substitution yields the first formula. At t=p-s the increments are the lowest s indices. For wrap w>0, replace the largest w of those low indices by the top w indices at q+1, increasing the increment cost by 2w(p+1-s); the top-s sum increases by w, giving (4). In particular the wrap slope is positive, including s=p.

By (1), C-F_p(N)>=Delta_s for s>=3, and C-F_p(N)>=Delta_2+1 for s=2. When p>=6, write L_p=T_p+p(p-5)-2=T_p+p(p-6)+(p-2). If N>L_p then q>=p-6, and q=p-6 requires t=p-1. For s>=3:
- q>=p-5 gives D_s>=0.
- q=p-6 and s>=4 gives D_s>=0.
- q=p-6 and s=3 gives D_s=-3, but the wrap in (4) adds at least 2p-5>3.
Thus no strict excess with s>=3. For p<=5 and N>=T_p, q>=0>=p-5, so the same lower bound excludes s>=3.

For s=2, D_2=2q-2p+7. If p>=5 and N>L_p (or p=5 and N>=T_p), the formulas imply Delta_2+1>=0 except q=p-5,t=p-2, where it is -2. For p=3,4 the lower bound is always nonnegative since q>=0>=p-4. At the sole critical residue, c(N+2) is consecutive. A noncanonical b tuple costs at least two more than the canonical minimum of (2), eliminating strict excess. If b is canonical, the top two labels cannot both be full: their distinct sizes force a partial part, but a consecutive tuple permits a partial part only at the largest label, already full. Consequently u<=b_(p-2)=b_(p-1)-1, which raises (2) by at least two, again eliminating strict excess. The p=1,2 cases were addressed above. This establishes C>=F_p(N) for p>=6 and N>L_p, and for p<=5 and N>=T_p.

## 3. Fewer than r parts

If r>=6 and N>L_r, we have N>=T_r and N>L_p for every 6<=p<r. The preceding argument applies to the merged representation. For p<r, let k=r-p and mu=N/r. The explicit benchmark variance gives
    F_p(N)-F_r(N)
      >= N^2(1/p-1/r) - [r(r^2-1)-p(p^2-1)]/12 - r(r+1)/4
      >= k(mu^2-r^2/2).
Indeed r^2+rp+p^2-1<=3r(r-1), and k>=1. Since N>= (3r^2-9r)/2-1, r>=6 implies N>=13r^2/18 (use 9r/2<=3r^2/4 and 1<=r^2/36). As 2*13^2>18^2, mu^2>r^2/2. Hence F_p(N)>F_r(N) and e(H)<=f(N,r+1). This proves the claimed upper bound for at most r parts.

## 4. Sharp witness one order beyond A141's family

Take N=L_r, q=r-6, t=r-2. Let b_i=r-5+i, i=1,...,r, the canonical consecutive tuple summing to N+2. Set a_i=b_i-1 for i=r-2,r-1 and a_i=b_i otherwise. All sizes are >=2. The two selected sizes are 2r-8 and 2r-7, and the final part has size 2r-5. Delete a matching pairing all vertices of the smaller selected part to distinct vertices of the larger selected part, and pair the remaining one vertex of the latter with one vertex of the final part. Thus both selected parts are full, the final part is partial with exactly one covered vertex, and every other part is uncovered. Distinct deficiency intervals are b_i for i<r and {b_r,b_r+1} for the last part. This gives R=0 and mp<=r. Equation (1) is exact with P=1, and
    C-F_r(N)=Delta_2+(b_r-b_(r-2))+1=-5+2+1=-2.
The top two labels have sum b_(r-1)+b_r, while the actual selected labels sum b_(r-2)+b_(r-1); their difference is 2. Hence C-F_r(N)=-5+2+1=-2, so e(H)=f(N,r+1)+1.

For r=6, the sizes are 2,3,4,4,5,7 and the matching has five edges. The benchmark sizes are 1,2,4,5,6,7, so the graph has 300-(1+3+6+6+10+21)-5=248 edges, and f=300-(0+1+6+10+15+21)=247.

## Verification and scope

The eight scalar declarations in [MatchingFrontierDirector.lean](../sims/MatchingFrontierDirector.lean) pass Lean 4.36.0-rc2 with warningAsError and only standard axioms (or none). They check the critical parameter ranges, wrap slope, exceptional two-shift case and witness arithmetic; the compression, exact residue derivation, graph argument and comparison of benchmark variances are analytic, not fully formalized. This is a new author-level restricted exact theorem and an improved lower bound on the unrestricted E_r. Existing A141 construction was the starting point; no external priority claim or extra original count. Next: determine whether equal-degree edges or deletions of maximum degree >=2 permit exceptions above L_r, and independently review this argument.
