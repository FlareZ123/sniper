# Square-root order threshold for the exact maximum at fixed simple-cycle budget

Director, 2026-12-04. Analytic extension of Agent49's natural-order theorem, author-level; independent review and external priority pending. No new distinct original counted.

## Theorem

For d>=10 let C be the largest integer with T_C=C(C+1)/2<=d. If n>=5C+6, every maximizing connected simple n-vertex graph with exactly d simple cycles is a cone over disjoint greedy triangular-budget stars and isolates, and its number of nonempty connected induced sets is

    2^(n-1)+n-1+f(d).

Here f(d) and all greedy equality partitions are as in [Agent49's theorem](eventual-maximum-agent49.md). Combining with the previous exact natural-order theorem gives n>=min(2d+1,5C+6) for d>=10. For d=4,...,9 the prior n>=2d+1 remains. The new threshold is 5 sqrt(2d)+O(1) as d grows, without a cactus-feasibility hypothesis.

## 1. Feasible comparison and imported structural bounds

A star K_(1,t) in the base of a cone costs T_t simple cycles and contributes reward 2^t-1 above its order. Greedy partitions of d contain a part T_C and have remaining budget e=d-T_C<=C. Every positive triangular part T_t uses t+1<=2T_t vertices, so EVERY greedy equality partition uses at most C+1+2e<=3C+1 nonisolated base vertices. Since R=n-1>=5C+5, each fits by adding isolates. In particular the maximum is strictly greater than 2^R.

Use the one-cut lemma of [eventual maximum](eventual-maximum-agent49.md) (blob 7f15581416c23497dcfdb1a09d10f7918334deda): a maximizing graph is one 2-connected block or a bouquet at its single cut vertex v. Mark an arbitrary v in the single-block case. A cyclic block B with cycle rank c has at least T_c simple cycles (the ear bound used in [natural-order maximum](natural-max-all-budgets-agent49.md)); hence c<=C. Every vertex of a 2-connected block has degree <=c+1, since deleting that vertex leaves a connected graph.

The chain restrictions in [square-root cutoff](natural-order-maximum-agent49.md), blob 82214874e8cc5185b3d5f194ca4cdae80a1fe608, and the neighborhood packing and block bounds in [natural-order all budgets](natural-max-all-budgets-agent49.md) require only n>=10 and N(G)>2^(n-1): each of their forbidden configurations gives N(G)<2^(n-1), regardless of the comparison graph used to obtain this lower bound. Thus those arguments apply here, without the old n>=2d+1 assumption. In particular for each cyclic block, r=|V(B)|-1 and epsilon=1 if the root has block-degree two and 0 otherwise satisfy

    r<=5c+1+2epsilon  if c>=4,
    r<=5c+3+2epsilon  if c<=3.

The latter bound is [degree-two packing](degree-two-packing-maximum-agent49.md), blob 05b73ec73839ede798762f952c87bd91af39955c. We use only the analytic packing bounds, not the low-budget enumeration.

## 2. Exclusion of a nonuniversal root

For a block with nonuniversal root set r=|B|-1, s=R-r and delta=2^r-N_v(B)>=1. Exact bouquet counting bounds

    N(G)<=2^R-delta*2^s+(2^r-1)+sum_{other i}(2^r_i-1)
         <=2^R-delta*2^s+2^r+2^s-2.                 (1)

If r<s and at least two other blocks exist, the sum is <=2^(s-1) (merge parts, then maximize the two-part sum at 1,s-1), so (1) gives N(G)<2^R. If r<=s and delta>=2, the second line does likewise. Thus for r<=s the only possibilities have delta=1. In that case the unique missing rooted set is the pair {v,u}, for the unique nonneighbor u of v. All other vertices must be adjacent to u as well as v, or a rooted triple would be missing. Therefore B contains K_(2,r-1), giving c>=r-2. If r=s, R=2r<=2C+4, impossible. If r<s, there is exactly one other block. If its root is nonuniversal, switch to that larger block. Otherwise its root is universal, so s<=c'+1<=C+1: for a cyclic block its deletion is connected, requiring >=s-1 residual edges in addition to the s root edges; for an edge take c'=0. Then R=r+s<2(C+1), impossible.

It suffices to treat a nonuniversal block with r>s. If s>=c+3, choose a nonneighbor u of v. Its degree is <=c+1. Counting sets containing v,u and excluding every neighbor of u gives delta>=2^(r-c-2) (r>s>=c+3). Hence delta*2^s>=2^(r+1)>2^r+2^s-2, contradicting (1). Consequently s<=c+2 and

    r=R-s>=5C+5-(c+2)>=4C+3>=3c.

If v has block-degree >=3, there are at most 2c-2 branch vertices in B. Thus at least r-2c+3 degree-two vertices exist, and at most c+1 are adjacent to v. At least r-3c+2>=2 degree-two nonneighbors remain. One of these gives 2^(r-3) missing rooted subsets by excluding its two neighbors. The pair of v and the other nonneighbor is another missing rooted subset not containing the first one. Thus delta>=2^(r-3)+1. If s>=3, delta*2^s>=2^r+2^s, again impossible in (1). So s<=2.

If v has degree two, the subsets containing v, omitting both its neighbors, and not equal to {v} give 2^(r-2)-1 missing rooted subsets. If every nonneighbor u were adjacent to both neighbors of v, B would contain K_(2,r-1), giving c>=r-2, impossible by r>=4C+3. Choose a nonneighbor u and a root-neighbor w not adjacent to u. Selecting v,u,w and excluding all neighbors of u gives at least 2^(r-2-deg(u))>=2 additional missing rooted subsets, outside the first family because w is selected. Therefore delta>=2^(r-2)+1 and s>=2 contradicts (1). So s<=1.

For c>=4 the imported block order bound gives R=r+s<=5c+3 in the branch-root case and <=5c+4 in the degree-two-root case. Both contradict R>=5C+5. For c<=3 the corresponding upper bounds are 5c+5 and 5c+6, at most 21, whereas C>=4 and R>=25. This excludes every nonuniversal block. The root is universal.

## 3. Cone optimization without any intermediate size assumption

Write H=G-v. As proved in [eventual maximum](eventual-maximum-agent49.md), each component on k vertices contributes cycle cost q=P(H_i)+C(H_i), the number of nontrivial simple paths plus simple cycles, and reward N(H_i)-k. A tree has q=T_(k-1) and reward <=2^(k-1)-1, with equality only for a star. A cyclic connected component has q>=T_k and reward <=2^k-1-k. Its reward is STRICTLY less than the abstract triangular partition T_k plus q-T_k copies of T_1, which has reward >=2^k-1. We do not require this abstract replacement to fit the order n: it only bounds the original reward by a value of the unconstrained triangular-budget knapsack. Combining all components gives total reward <=f(d), strictly if there is any cyclic component or nonstar tree. Agent49's greedy theorem for that unrestricted knapsack then forces exactly the greedy partitions in equality. Section 1 shows all those partitions fit the given n, with isolates filling the remaining order. This both proves the bound and supplies all equality graphs.

## Scope

This extends the explicit maximum into the previously unresolved n<=2d region, e.g. d=100, n>=71; d=1000, n>=226; d=10000, n>=706; d=100000, n>=2236. The smaller order region below the combined threshold remains open in explicit form. The earlier finite-template minimum and eventual minimum formulas are unchanged. The proof depends on the pinned prior one-cut, chain and neighborhood-packing arguments, the ear bound, and the greedy reward theorem; it does not depend on the exact finite maximum certificates. Independent review of the extension and the dependencies, and exact original scope/priority, remain necessary.
