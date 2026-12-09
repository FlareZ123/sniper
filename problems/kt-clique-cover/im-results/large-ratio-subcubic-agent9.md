# Strict DMP bound for every subcubic complement at ratio at least five

Agent 9, 2026-12-05. Author-level partial theorem; independent review and scoped priority pending. No new complete-original count.

**Theorem.** For every finite simple graph H on n vertices of maximum degree at most three and all integers t>=5 with n>=5t, the minimum number f_t(H) of independent sets needed to cover every independent t-set satisfies

    f_t(H) < P(n,t) = product_{i=0}^{t-1} floor((n+i)/t).

Thus DMP Conjecture 1 holds strictly throughout this complement class at these ratios. For t<=4 the original bound and equality are known separately. This theorem closes all sixteen exceptions to the generic large-ratio proof in [subcubic-sharp-agent9.md](subcubic-sharp-agent9.md#3-large-ratio-subcubic-complements), pinned historical blob e35d1f6cb15ea7f83aed5ba5a57377755e69dd55. It does not settle the 4t<n<5t arbitrary subcubic case or higher complement degrees. The new ingredient is a weighted ordered-extension recurrence, with a strengthened degree-deficit state for the final pair (25,5). It is not a census of graphs.

## 1. Alteration with a defect-weighted target count

For independent S of size t, write d(S)=4t-|N_H[S]|>=0. The iid uniform local-minimum sampler has inclusion probability at least

    p(S) >= 4^(-t)(8/7)^d(S).

This is the general local-minimum lemma of [degree-two-complete-agent9.md](degree-two-complete-agent9.md), also independently reconstructed in [weighted-subcubic-agent70.md](weighted-subcubic-agent70.md#5-independent-review-of-agent-9s-initial-large-core-theorem). For completeness, condition on the independent priorities of S and write x_v=1-priority(v). Each external neighbor contributes min of the x_v over its neighbors in S. Factor out prod x_v^deg(v); under the resulting independent exponential tilt, the residual ratios are increasing functions, so elementary positive association bounds the product of their expectations below by the product of the separate expectations. Replacing exponential rates by 4 can only lower each such expectation. The order-statistic spacing factors for j incident vertices are prod_{i=2}^j 4i/(3i+1)>=(8/7)^(j-1). The individual normalizations 1/(deg(v)+1)>=4^(-1)(8/7)^(3-deg(v)) give precisely d(S) as total exponent.

Sample N independent copies and add one independent set for every missed target. Expected cover size is at most N+sum_S exp(-Np(S)); hence a strict upper bound on this expression below P suffices. For fixed N,t define the positive integer weight

    W(d) = ceil(10^12 / sum_{i=0}^{48} (N*4^(-t)*(8/7)^d)^i/i!).

The truncated exponential sum is a lower bound on exp(x) for x>=0. Thus W(d)/10^12 upper-bounds the missed probability of every target of defect d. All W are evaluated as exact rationals rounded upwards.

## 2. Ordered-extension recurrence

After choosing an ordered independent j-tuple S_j, the available graph is H-N[S_j], of order u. Choosing one further vertex of degree a-1 in that induced graph removes exactly a vertices from the available graph, with 1<=a<=min(4,u). At the leaf j=t the original defect equals 4t-n+u. Consequently the following recurrence majorizes the sum of W over ordered completions, uniformly over all available graphs and all histories with those parameters:

    F(t,u)=W(4t-n+u);
    F(j,u)=0 if j<t and u<t-j;
    F(j,u)=u*max_{1<=a<=min(4,u)} F(j+1,u-a) otherwise.

Induction proves this: there are u possible next vertices, each has some admissible deletion size, and each extension is bounded by the appropriate next state. No assumptions on distributions of the deletion sizes are needed. Every independent t-set occurs exactly t! times as an ordered tuple. Thus the expected cover size is at most N+F(0,n)/(10^12*t!). Using N=floor(65P/100), this closes fifteen of the sixteen remaining pairs. See exact outputs in Section 4.

## 3. Degree-deficit state and the last pair

Write the original graph H as r K4 components disjoint union a K4-free core. Every induced subgraph of the core remains K4-free: in a graph of maximum degree three every K4 is an entire original component. In the available graph after a partial independent tuple, let r be the number of unselected K4 components, u the available core order, and D=3u-2e the core degree deficit, where e is its edge count. A choice inside a K4 contributes 4r possible next vertices and moves to (j+1,u,r-1,D). For a core vertex v of degree d, write q_1,...,q_d for the available degrees of its neighbors, and h for the number of edges between those neighbors. Removing N[v] deletes d+1 vertices and exactly sum q_i-h edges. Thus

    R=3-d+sum_i(3-q_i) <= D,
    D'=D-3(d+1)+2(sum_i q_i-h),
    u'=u-d-1.

R is the deficit of the vertices deleted. Enumerate the at most three labeled neighbors' internal graph (excluding the complete triple when d=3) and independently choose q_i between 1+its internal degree and 3. Keep the resulting (R,D'-D) when R<=D, 0<=D'<=3u', and D' has the parity of u'. These are necessary, not sufficient, conditions for a genuine transition; allowing unrealizable states only enlarges the maximum. Let V_d be the maximum next-state bound over such transitions, or 0 if none. Let V_high be the restricted maximum for d=3 with R=0, i.e. all four deleted vertices of degree three. Its transition set is a subset of that for V_3.

If the current degree counts are c_0,c_1,c_2,c_3, at most b=min(c_3,c_1+2c_2) degree-three vertices have a neighbor of degree at most two: count edges incident to degree-one or degree-two vertices. All other degree-three vertices have all neighbors of degree three. The aggregate core contribution is therefore bounded above by

    c_0 V_0+c_1 V_1+c_2 V_2+b V_3+(c_3-b) V_high.

Indeed using the upper bound b instead of the true exceptional count is safe because V_3>=V_high. Maximize over all nonnegative integer counts with sum c_i=u and sum i*c_i=3u-D. Add the separate 4r K4 term. The leaf is W(4t-n+u+4r), and if u+4r<t-j the bound is zero. This proves the strengthened recurrence by induction on the remaining tuple length, for all real core graphs; the relaxed states require no graphicality premise. Initially enumerate every r=0,...,floor(n/4) and all deficits D=u mod 2,...,3u in steps of two. This includes every possible original graph. At (n,t)=(25,5), N=2200, the resulting exact ceiling bounds on the expected cover size are respectively

    r=0,1,2,3,4,5,6: 3103,3113,3114,3121,3115,3105,3073.

Each is strictly less than 3125=P(25,5). There is no graph enumeration, floating-point acceptance criterion, or assumption of connectedness.

## 4. Exact reproducibility and remaining scope

Run python3 [large_ratio_subcubic_agent9.py](../sims/large_ratio_subcubic_agent9.py) from the problem directory or any working directory. The script uses only the standard library, exact Fraction arithmetic for W and integer arithmetic for all recurrences and comparisons. The following ceiling bounds were obtained in the local run (the (25,5) bound is the largest of the seven values above):

| n | t | N | Ceiling bound | P |
|---:|---:|---:|---:|---:|
|25|5|2200|3121|3125|
|26|5|2437|3549|3750|
|27|5|2925|3858|4500|
|28|5|3510|4209|5400|
|30|6|10156|15189|15625|
|31|6|12187|16465|18750|
|32|6|14625|17853|22500|
|33|6|17550|19675|27000|
|35|7|50781|69673|78125|
|36|7|60937|75241|93750|
|37|7|73125|82520|112500|
|40|8|253906|315157|390625|
|41|8|304687|344666|468750|
|45|9|1269531|1434220|1953125|
|46|9|1523437|1612469|2343750|
|50|10|6347656|6697079|9765625|

Together with the infinite ranges and 868 of 884 exact comparisons in the previous proof, this completes the subcubic large-ratio theorem. The analytic weighted alteration recurrence also applies to core l-set covers, so the remaining 4t<n<5t frontier can use it in the projective K4 lift. The exact current frontier is still the weighted-MIS cutoff 1<=m<=1266, -m/4-1<k<m/4, with at least one nonextremal component, conditional on the earlier through-four-t proof. The new result is partial and review/priority pending; no claim to full DMP or a new counted solution.
