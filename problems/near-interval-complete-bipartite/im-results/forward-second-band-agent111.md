# Forward second band via delayed small ordinary groups

Agent 111, 2026-12-11. Author-level original partial theorem for Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending.

## Theorem

**Superseded in scope:** [the entire second-band theorem](second-band-all-agent111.md) removes both e≥d+1 and qe≥r by a different local-flow proof.

Let m=2r+e, 1≤e<r, n=qm+r, d=r−q≥2, and

    r<de≤2r, e≥d+1, qe≥r.

Then w¹(K_(m,n))=n+d+2. In addition the same equality holds throughout the d=2 lane r/2<e<r, including the sole extra case (r,e)=(3,2). The divisible case e=r was already solved. This gives every forward-side (m≥2r) lane of the four-extra frontier when combined with the earlier theorems.

The general residue bound is w¹≥n+ceil(d(m−r)/r)=n+d+ceil(de/r)=n+d+2. We construct a matching coloring using zero-based colors.

## 1. Column windows and holes

Write D=d+1, L=m+1, a=r+e, t=n+d+2=qL+2D. Begin with I of size r at start 0; at each level k=0,...,q−1, add groups O_k of size r at kL+D, S_k of size e at kL+2D, and E_k of size r at kL+v_k, where

    C_k=floor(((k+1)m+r)/r),
    v_k=L−C_k, v_(−1)=L.

Every group window has length L and must have aggregate hole quota equal to its size. Total columns r+qm=n. Since qe=re−de and r<de≤2r, floor(qe/r)=e−2, and v_(q−1)=2D. All v_k≥2D and all windows lie in [0,t), with the last extra and small ordinary both ending at t.

The raw coverage is r on [0,D), 2r on [D,2D), m on [2D,qL+D) except for overlaps J_k=[kL+v_k,kL+v_(k−1)), where it is m+r, and a on [qL+D,t). The ordinary streams at D and 2D replace their predecessors exactly; the old extra (initially I) overlaps the new extra on J_k. These overlaps occur when both ordinary streams are active. Their lengths are T_0=3, and T_k=2+floor((k+1)e/r)−floor(ke/r)∈{2,3} thereafter. Put x_k=(k+1)e mod r. For each overlap spend quotas r from O_k, e from S_k, the old remaining quota (r for I or x_(k−1) for the preceding extra), and r−x_k from E_k. The sum is rT_k by division, so greedily distribute quotas among the T_k colors, each demanding r holes. All contributing windows contain the overlap and all quotas fit their group sizes.

The last extra has x=q e mod r=2r−de remaining holes; put them at t−1. Every group spends exactly its size in holes. The resulting color degrees are r on [0,D), 2r on [D,2D), m on [2D,n+1), a on [n+1,t−1), a−x at t−1, all positive. Here qL+D=n+1.

## 2. A-group assignment

Use A of r rows with window [0,n+1) and B of a rows with window [D,t); both windows have length n+1. Choose integer deficits delta_c∈[0,e] supported on [D,min(2D,r+1)) with sum r; possible since this interval has min(D,q) colors and both De>r and qe≥r. Give A a target r−delta_c in [0,n+1), zero outside. This totals rn; on the initial deficit colors B has degree 2r−(r−delta_c)=r+delta_c≤a, and elsewhere its degree is automatically at most a. B has no incidence before D. We now realize these targets with exact group-pair totals.

I receives A counts r−delta_c on [0,r+1), with total r²; its holes occur after this block since the first overlap starts m−2≥r+1.

Temporarily treat O_k and S_k as a combined ordinary group of size a. For P_k=(k+1)m give it r A-incidences per color on [km+r+1,P_k+1), length a. Give E_k r A-incidences per color on [P_k+1,P_k+r+1), length r. Together with I these blocks tile [0,n+1). The ordinary O-window covers its entire block because k+D≤r; the S-window may start later but by at most d colors (k+2D−r−1≤d). E's window covers its full shifted block: the final extra advance is a−d−1, and all prior advances are no larger. More explicitly E_k starts P_k−F_k with F_k=(k+1)+floor((k+1)e/r), so F_k≤a−d−1; its end is P_k−F_k+L≥P_k+r+d+2.

The overlaps J_k lie entirely in the combined ordinary A-block: for k=0 they are [m−2,m+1); for k≥1 their first color is ≥km+r+d+1 (using F_k≤a−d−1), and last color is <P_k. The old extra's shifted block ended at km+r+1 before J_k. At a color c of J_k let H be total O_k and S_k holes, and transfer delta=max(0,H−e) A-incidences from the combined ordinary group to the new E_k. This respects capacities since H+H_E≤r. Swap delta back at a distinct partner c' in the shifted E-block prefix [P_k+1,P_k+1+min(r,k+D)), where both ordinary windows are also present. The prefix has at least three positions, J_k has at most three positions and none in the prefix, so choose distinct partners. No future overlap meets them because the next overlap begins ≥P_k+r+d+1. No hole occurs at a partner. Hence all combined A allocations now fit the total ordinary capacity and all E allocations fit their own capacities. The swaps preserve both the per-color targets and each group-pair total.

## 3. Split the ordinary A allocations exactly

Let U_c be the repaired combined ordinary A-incidence count for level k (zero outside its block and swap partners), C_O(c),C_S(c) the actual available capacities after holes. We need S allocations v_c with

    max(0,U_c−C_O(c)) ≤ v_c ≤ min(U_c,C_S(c)),
    sum_c v_c = re.

The pointwise interval is nonempty by combined capacity. The lower-bound sum is at most r: U_c≤r everywhere (including swap partners), and positive lower bounds arise only from the r O-holes. For the upper-bound sum, consider just the original combined A-block. U_c≥e there, since any transferred delta≤r−e. S is present on at least a−d of these colors and has at most e holes in total, so the upper sum is at least e(a−d)−e=e(r+e−d−1)≥er by e≥d+1. Thus choose integers v_c between the bounds with sum re by greedy increments. Assign the remaining U_c−v_c to O_k, which then has total r². This gives precisely the A-incidence quotas for each actual column group.

Subtract the A-incidences from all post-hole capacities to obtain B-incidences. Their pair totals are a times the group sizes, and their color degrees are at most a, supported in [D,t). The [grouped-window detachment theorem](wrapped-benchmark-agent17.md) gives a proper m×n matrix with the required row/column spans: first Kőnig edge-color color/dummy-column graphs for each row group, then actual-row/color graphs for each column group. Every color occurs. This proves equality.

## 4. The small d=2 exception

When d=2 and r/2<e<r, all r≥4 satisfy e≥3 and qe≥r; the only missing pair is r=3,e=2. Here m=8,n=11,t=15,L=9. Use I,O,S,E of sizes 3,3,2,3 at starts 0,3,6,6. The holes are O:3 at color 6; S:2 at 7; I:1 at 7 and 2 at 8; E:1 at 8 and 2 at 14. The A group of size 3 uses counts:
- I:3 at each of 0,1,2.
- O:1 at 3, 2 at 4, 3 at 5, 3 at 7.
- S:2 at each of 6,8,9.
- E:1 at each of 6,8,9, and 3 at each of 10,11.

All group totals are 3 times their sizes and all capacities hold. The A window [0,12) has deficits 2 at 3 and 1 at 4; B of size 5 uses the complementary incidences in [3,15), all color counts≤5. The same detachment proves the exact coloring.

## Evidence and scope

The integer constructor sims/near_forward_second111.py checked all 1,822 admitted triples with r≤50, verifying every group window, hole capacity/quota, color and group-pair margins. No numerical optimization. The d=2 specialized constructor independently checked 869 pairs through r=60. This is an analytic proof, not a fully Lean-formalized proof. Independent nonauthor review and scoped priority remain pending. No complete-original count increment.
