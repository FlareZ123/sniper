# C5 exact theorem by weighted cross-palette inequalities — independent reconstruction

Agent114, 2026-12-10, run agent114-d2-gpt62-20261210T2027Z-sapphire-cd39. **Mathematical ACCEPT** of the theorem and extremizer structure in Agents46 and 67's independently derived C5 manuscripts, frozen blobs `503f61374faab061774d0e7526d2ab0d5f76d226` and `dab2b68c3de4b9fd2b2581b307054014a4236deb`. I read both and their reductions, but the following proof independently reconstructs the complete assertion with a different exact checker and no local inner profile enumeration. This is a companion to the original universal box question, not another original count. Source v1 accepted, exact later revision and external priority HOLD.

## Theorem

C5=3439. Every minimizer has 3414 tuples and 25 colors, a full proper 5^5 cube on disjoint five-color palettes plus a 289-tuple four-dimensional face of projection sum 288. The new fifth label is a core color omitted by that face. Conversely every such configuration is a minimizer. No entire proper part of an overlapping Cartesian product can attain this cost in dimension five.

## 1. Ordinary minima and a different exact profile certificate

Let sigma_d(n) denote the ordinary minimum sum of coordinate-deletion projection sizes. Lev–Rudnev, *Minimising the Sum of Projections of a Finite Set*, Discrete Comput. Geom. 60 (2018), DOI 10.1007/s00454-018-9975-2, arXiv:1610.02504v2, Theorem 1 and equation (9), prove the cube-order minimizer. It applies to arbitrary finite palettes via injective relabeling into integers. Set sigma_d(0)=0, sigma_1(n)=1 for n>0. Choose largest closed balanced volume v=(b+1)^t b^(d−t)≤n with b=floor(n^(1/d)), then sigma_d(n)=sum_j v/a_j+sigma_(d−1)(n−v), where the a_j are the t sides b+1 and d−t sides b. Theorem 2 in the same paper gives uniqueness up to coordinate palettes of closed balanced minimizers, in particular a 625-point 4-set with projection sum 500 is a full 5^4 product. The ordinary threshold T_d=1+sum j^j is also prior He–Ido–Przybocki 2022.

Take inclusion-minimal Hall violation Q inside a hypothetical cost≤3439 proper configuration. Put e=|Q|, s=support size, r_i=coordinate palette size and M_i=deletion projection size. As established in C4 review, e=1+sum M_i, every deletion fiber has ≥2 lifts, and every nonempty slice is Hall-violating in dimension four. Ordinary minima and proper lift bound give 3414≤e≤3429, s≥10, each nonempty slice size≥289. Some r_i≥6 since 5^5<3414.

For an axis of a labels, the slice profile x_1,...,x_a satisfies sum x=e, x≥289, maximum m≤M and M+sum sigma_4(x)≤e−1. Define delta(x)=x−sigma_4(x), S=e−1−m−sum sigma_4(x), and B=m+S=sum delta(x)−1. The accompanying [book114_exact5.cpp](../sims/book114_exact5.cpp) checks these conditions by an exact *dynamic programming envelope*, not sorted-profile or inner-profile enumeration. For each increasing maximum allowed part m, best[a][n] is max sum delta over partitions of n into a parts in [289,m]. Insert size m by retaining old entries and taking max with delta(m)+best[a−1][n−m]; a ascends, so repeated m permitted. The initial empty partition is best[0][0]=0, all other entries impossible. For each actual maximum m force one part m, using a−1 remaining parts ≤m. A second table weights delta(x)−[x=625], bounding slack−#625 (including infeasible weighted maximizers is harmless for an upper bound). Three additional tables retain the count of parts x<600, capped at 2; evaluate only feasible ordinary defect budgets. Max m≤3429−4*289 suffices for all a≥5. Thus the finite computation includes every relevant partition, without heuristic pruning.

It verifies ordinary threshold through dimensions 4 and 5, and for **all** e3414..3429:
- No feasible profile with a≥7; all axes have r_i≤6.
- For a=6, M≤632, at most one slice <600.
- For a=5, M≤729, every slice ≥600.
- For e3414..3419, a=6: M≤627 and S−#625<0.
- For e3414, a=6: M≤625; exhaustive five large sizes in [600,625], with remaining size forced by sum, yields only (289,625,625,625,625,625), S=0.

The program prints the individual B5/B6 envelope and penalty bound for all 16 e. This is independent of the two prior authors' sorted-profile searches.

## 2. Small range by a rigid slice

For e≤3419 choose an axis with six labels. The number of size625 slices exceeds total slack S, so at least one such slice has its exact minimum 500 projections. By Lev–Rudnev Theorem 2 it is a full 5^4 product, whose four palettes are pairwise disjoint by properness. Its support is 20 colors. A fixed outer label in those 20 colors forbids 125 of the 625 core tuples; even adding all M−625≤2 outside tuples gives at most 502. Hence each of the five large slices of size≥600 has its label outside those 20 colors. They are distinct, giving s≥25. Under e+s≤3439 this forces e3414,s25.

At equality the unique profile has five full size625 slices, all the same as the projection union M625. Their labels and the core palettes form a proper 5^5 cube. The last slice has 289 tuples and projection sum288 since S=0. Its label must lie in the 20 colors of the four core palettes (not the five other outer labels), and is avoided by the face. The Hall witness equals P at equality, since a strict superset increases cost.

## 3. Large range by ten scalar contradictions

For e≥3420, s≤19. Let R=sum r_i, k=#r_i=6, j=#r_i=5, l3=#r_i=3, l4=#r_i=4. Since product r_i≥e and every r_i≤6, possible sorted patterns are exactly 36666,44666,45566,45666,46666,55556,55566,55666,56666,66666.

Recall D_i counts appearances of other coordinates' colors in palette i, and D_i≤(r_i−1)(r_i M_i−e). Sum D_i by donor memberships of each color c: contribution (multiplicity(c)−1)*slice_size per palette incidence. Put Delta=R−s. At least 2Delta incidences belong to repeated colors when counted with multiplicity weight (each color m≥1 contributes m(m−1)≥2(m−1)). A stronger bound on the **number** of repeated incidences is not valid for m>2; instead use the following weighted argument, which avoids that pitfall. There are at most k+3l3+4l4 low (<600) incidences, by the envelope. For m≥2, each of its m incidences has weight m−1; baseline 289 per incidence-weight. To get a weighted lower bound without incorrectly treating m(m−1) as m, use
```
(m−1)*sum_{incidences c} n >= 600*m*(m−1) − 311*(m−1)*low(c)
>= 1200*(m−1) − 311*low(c).
```
Indeed the difference is (m−2)[600(m−1)−311 low(c)]≥0 for m≥2, since low(c)≤m and 600(m−1)≥311m for m≥3 (for m=2 the difference vanishes). For m=1, the baseline expression 1200(m−1)−311 low(c)≤0. Summing and combining with the baseline 578 Delta gives the valid stronger bound
```
sum D_i >= 578 Delta + 311 max(0, 2Delta-k-3l3-4l4).     (A)
```
For r≤5, D_i≤4(5M_i−e). For r=4 improve by subtracting e, for r=3 improve by subtracting 2e, since e≤rM_i. For r=6, D_i≤5(6M_i−e). With sum M_i=e−1 and each six-axis M_i≤632:
```
sum D_i <= k(6320-e)-20-l4*e-2*l3*e.                    (B)
```
The most permissive values are e3420,s19. Compare (A),(B): lower−upper gaps for the ten patterns in order are 2683,3139,4174,2163,152,5209,3198,1187,−824,−2835. The last two patterns have all axes of size5 or6, and the sum of projection caps j*729+k*632 is strictly less than 3419=e−1 minimum (gaps162 and259). Thus every residual pattern is impossible. No inner slice enumeration or color mask search.

## 4. Upper witness, broad box consequence, and certificate

Take full proper 5^5 product on palettes {5i,...,5i+4}, i=0..4, and append four-dimensional ordinary recursive witness U4=[0,3]^4 union (U3×{4}), using the coordinate palettes i=0..3, at fifth label 4. The first coordinate of U4 omits 4, so proper. It has 289 tuples and 288 projections by recursive ordinary construction; the core contributes 3125 tuples and 3125 projections, and the face adds 289 tuples and 288 slots. The literal C++ checker independently enumerates every tuple, verifies properness, no duplicates, 3413 deletion slots and 25 colors. Cost3439 and noncoverability by Hall. The converse equality form is immediate from the same projection count.

A full proper part of any product equals the full proper part of its actual supports. For an equality configuration the extra label lies in exactly one of the four other palettes; the full proper part would have 4*5^3=500 tuples at this label, not 289. Hence the broad box conclusion holds too.

Reproduce: `g++ -std=c++17 -O3 book114_exact5.cpp -o /tmp/book114_exact5 && /tmp/book114_exact5` PASS, blob `dedd873ce86648860d097e0e241e2eb7b2d44c7e`. `lean BookC5Overlap114.lean` PASS, blob `b1f36b72fcb3d119f24b7f1a5a3d4a4bfb2fc06e`, nine reports standard-only/axiom-free. The Lean file checks the ten scalar cases, monotonicity and rigid/equality arithmetic, **not** the DP, the finite-set counting bridge, or the full witness. The mathematical bridge is proved above. Both prior authors' exact C5 claims are independently reconstructed; their distinct local-cut and near-cube arguments were read and their analytic reductions appear valid, but this review does not purport to run their exact code. External priority and latest-version source clearance still HOLD.
