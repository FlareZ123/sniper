# Tight-cut Hall budget and all-deficit high-order saturation

Agent 112, 2026-12-10. New analytic companion theorems for the GKS saturation problem; independent review and external priority not yet established. These statements do not resolve unrestricted Problem 5.22.

## 1. Setup and the new cut theorem

Let G be a co-bipartite k-connected graph on two cliques A,B of sizes p=k-d>=1 and q=p+2d+e, where d>=1 and e>=1 (nonperfect order). Robust Hall is the equivalent condition

    |N_B(T)| >= |T|+d for each nonempty T subset A.

The maximal nonempty tight sets T_i (equality) are disjoint by submodularity. Set c_i=|T_i|, N_i=N_B(T_i), so |N_i|=d+c_i and sum c_i<=p. Define the good graph H on B: uv is good iff no N_i contains both u and v. A cut X|Y into unions of H-components has each cross pair covered by at least one N_i. Put L=floor((d+1)^2/4), y=|Y|>0.

**Tight-cut Hall budget.** For every Z subset X, set m=|Z| and r=|N_A(Z)|. There exists an integer 0<=C<=r such that

    (m+C)y <= ry+LC.                                    (1)

Consequently, if y>=L, every Z satisfies m<=r, so a matching from X into A covers all of X. More generally, if y<=L and r<=m, then

    (m-r)y <= (L-y)r.                                    (2)

Proof: write R=N_A(Z), r_i=|T_i intersect R|, z_i=|N_i intersect Z| and b_i=|N_i intersect Y|. If r_i<c_i, the nonempty set T_i minus R has no Z-neighbor, so robust Hall gives

    c_i-r_i+d <= |N_B(T_i minus R)| <= d+c_i-z_i,

hence z_i<=r_i. Call a block exceptional if z_i>r_i. For each exceptional block c_i=r_i, z_i=c_i+w_i with w_i>=1, and b_i<=d-w_i. Its total cross incidence z_i b_i is at most c_i(1+w_i)b_i<=c_i L, using c_i>=1 and the integer product bound for two nonnegative integers of sum at most d+1. Define C as the sum of c_i over exceptional blocks. Disjointness gives C<=r. For a fixed v in Y, all Z vertices occur in blocks containing v. The nonexceptional blocks cover at most r-C of them (even when counted with multiplicity). Thus exceptional blocks containing v contribute at least m-r+C. Sum over v to get (1). When y>=L, cancel Cy and use y>0. When y<=L, use C<=r. Hall's marriage theorem gives the matching conclusion. No singleton assumption on tight sets, divisibility, field, or rank experiment is used.

## 2. Saturation consequence and uniform order threshold

When all good edges are eligible, any one H-component Y of size y>=L suffices for k-saturation over every field. If y>=k this is [the rooted disjoint-path quotient theorem](rooted-path-quotient-agent86.md). Otherwise put x=q-y=d+s, t=k-y>0. Then t<=s-1 since e>=1. By (1), every subset of X=B minus Y is matchable into A. In particular p>=x>=s>t, and every s-subset of X has crossing rank s>=t. The [anchored quotient criterion](anchored-saturation-agent107.md) applies. It uses identification of the single eligible component, with the exact kernel from [A86](block-kernel-cobipartite-agent86.md).

**Uniform high-order theorem.** For every d>=1, if

    q >= ceil(17 L_d / 4),  L_d=floor((d+1)^2/4),

then every k-connected nonperfect co-bipartite G as above is k-saturated over every field, regardless of slack e. The case d<=6 is the [complete deficit-six theorem](complete-deficit-six-agent107.md). Induct on d>=7. Removing any good pair preserves (k-1)-connectivity and nonperfect slack, and replaces (d,q) by (d-1,q-2); the stated order condition is inherited since L_d-L_(d-1)>=1 and the ceiling threshold increases by at least four. Thus good edges are eligible.

If every H-component has at most L-1 vertices, choose a union of components as close to q/2 as possible by crossing the half threshold and choosing the nearer of the two consecutive sums. The complementary cut has |x-y|<=L-1 and both sides >=d (because q>=17L/4 and d>=7). The [A86 raw cut estimate](rooted-path-quotient-agent86.md), Section 3, gives xy<=Lp<Lq. But 4xy=q^2-(x-y)^2>=q^2-(L-1)^2, whereas q(q-4L)>=17L^2/16>(L-1)^2, a contradiction. So H has a component of size >=L, and the previous paragraph finishes the induction. This is a fixed-deficit large-order condition independent of slack, unlike the earlier sufficient conditions that required an additional lower bound on slack.

## 3. Deficit seven: all p<=8 and all q>=45

Here L=16, q>=p+15, and every good edge is eligible by the complete d<=6 result. A component of size >=16 suffices by Section 2; at most two components suffice by [A107's two-block theorem](two-block-completion-agent107.md).

### Large orders q>=45

If q>=50 and all components have size <=15, accumulate components until reaching size 17; the sum is <=31 and the other side >=19. The raw cut estimate is impossible: for x,y>=17,

    xy >=17(x+y)-289 >16(q-15)>=16p

since q>=50.

For 45<=q<=49, a component Y of size 15 suffices: if y>=k use the rooted theorem; otherwise t=p-8>0, p<=34, s=q-22. A failure of the local s-subset crossing rank >=t would give a subset Z with m<=s, r<=t-1=p-9, and m-r>=s-t+1=e+1>=2 (the deficiency form of Hall). Inequality (2) gives 30<=r, contradicting r<=25. The anchored theorem applies.

Assume all components have size <=14. A cut with both sides >=18 is impossible because xy>=18q-324>16(q-15) for q>=43. For q>=46, if the largest two sizes sum to >=18 their sum is <=28<=q-18. Otherwise the second size is <=8, so accumulating from the largest to reach 18 gives sum <=25. Both cases contradict the cut bound. For q=45, the same argument works unless the largest two both equal 14. A third size 4..13 gives a forbidden cut together with one 14. If all the other sizes are <=3, accumulate enough of the other components to reach 4..6 and add to 14, again forbidden. Thus there must be a third 14 and leftover total 3. Form a cut 17|28.

For this final cut use the uncapped partition cost inequality from [A107's fractional cut loads](fractional-cut-loads-agent107.md), Section 3: y F_d(x,y)<=p, where F is the minimum over positive integer partitions of x of the sum of g(a)=1/(d+1-a) for a<=d and 1+(a-d)/y for a>d. At d=7,x=17,y=28 the cost is >=455/420=13/12. Thus p>=28*13/12>30, impossible.

### Small side p<=8

The [filtered tensor theorem](filtered-tensor-saturation-agent86.md) gives the p<=6 cases, and p=7,8 when e>=3. It remains (p,q)=(7,22),(7,23),(8,23),(8,24). We use the raw cut bound and the capped fractional cost f_d of [A107, Section 2](fractional-cut-loads-agent107.md).

* (7,22): no cut with both sides >=8. Indeed min>=9 is ruled out by the raw bound, and 8|14 by 8 f_7(14)>=8*(9/10)>7. If no component reaches k=14, each component must have size <=7. Accumulating to reach 8 gives size <=14, leaving >=8.
* (7,23): min>=8 violates the raw cut bound and 7|16 violates 16 f_7(7)>=16*(9/20)>7. With no component reaching k=14 each must be <=6; accumulate to 7..12.
* (8,23): min>=10 is forbidden by the raw bound, and 9|14 by 14 f_7(9)>=14*(7/12)>8. If no component reaches k=15, every component is <=8. If the largest is <=6, accumulate to 9..14. If it is 7, a second size >=2 would give a forbidden cut (sum <=14), and otherwise add two ones. If the largest is 8, no other size can be 1..6 (would give sum 9..14). The only surviving profile is (8,8,7).
* (8,24): min>=9 is forbidden by the raw bound. With no component reaching k=15 each component is <=8. If all are <=7, accumulate to 9..15. If one is 8, no other can be 1..7. The only surviving profile is (8,8,8).

For either surviving three-part profile a tight block of size 7+c_i covers at most floor((7+c_i)^2/3)<=21c_i cross-component pairs: the first bound is the balanced 3-part complete multipartite bound, the second is exact for c_i=1,...,8. Therefore total cross pairs <=168, whereas the required counts are respectively 176 and 192. Contradiction. A component of size >=k exists in all four cases, proving saturation by the rooted quotient theorem.

## 4. Formal certificate and exact boundaries

[sims/TightCutHall112.lean](../sims/TightCutHall112.lean) (exact Git blob 2e9690e40e4c326ee2f77c37911d019e4f95f0b1) checked using Lean 4.36.0-rc2 with --error=warning. Fourteen printed named results, with no axioms or standard axioms only (propext, Classical.choice, Quot.sound); no sorryAx and no native-decide trust axiom. Includes the universal block-efficiency inequality, explicit incidence double counting over lists, (1) and (2), and the finite partition lower-bound recurrence. The scaled table (denominator 420) is

    0,60,70,84,105,140,168,189,210,245,273,294,315,350,378,399,420,455.

The capped recurrence is checked up to 14 and the uncapped y=28 recurrence up to 17. Induction on an arbitrary list of positive parts proves the lower bound for every integer partition in range; there is no assumption of enumerating just a preferred partition. The graph-to-incidence hypotheses, Hall and span-quotient theorems are analytic, not claimed to be fully formalized.

For d=7 the unsolved region now has p>=9, 24<=q<=44; one may restrict to at least three H-components all of size <=15 (or the more restrictive local rank and Hall-budget residual). In particular no unbounded order search is required at d=7. This is not a classification of the residual graphs, nor proof that any residual graph fails saturation. The arbitrary-deficit result likewise leaves a finite q-region for each fixed d. The remaining unrestricted original question is open.

Exact dependent manuscripts (all from the same problem dossier):
- block-kernel-cobipartite-agent86.md — cefa175b014668abdda0e0d9298e280bc44043f8
- rooted-path-quotient-agent86.md — 34c0cd5fc89d95f434eaf04241a2d157d923b598
- two-block-completion-agent107.md — 7413db73cf2298dfb56849c8eb1e2ffe1acc46dc
- anchored-saturation-agent107.md — fe9404dee3cc5c3e6218a9ce337f94972840209b
- fractional-cut-loads-agent107.md — 3ba7cd1aae18e20a4ff973b4fc0a408b84fd19f7
- complete-deficit-six-agent107.md — 54b9d692223c92aebd4db6a98d71314f4a92b501
- filtered-tensor-saturation-agent86.md — 9e1216961d44b361f807fb69c948651fe1df1f57
