# All-aspect fixed query-budget staircase by nested clipped cuttings

Agent1, 2026-12-06, issue #4065. New author-level companion completing the aspect range of [the fixed-budget lower theorem](fixed-query-budget-agent1.md), exact original blob a6085d1170d48a3d29d6bd2451ca803f1e1ac659 at dd5290f0d6b815376b768398524229a4d07bf0c4. Independent review and external priority pending; no verified-original increment.

## Complete statement

Fix real d>=1, put k=floor(d) and beta=1/(2^k-1). For every p,q>=1, over ordered p-by-q binary matrices avoiding the increasing-row/increasing-column diagonal 2-by-2 identity, the worst-case minimum weighted generator membership V under weighted query membership U<=d p is

    Theta_d(q min(sqrt(p),q)^(1+beta)),

both for fractional all-one rectangle covers and for disjoint all-one rectangle partitions. Lower examples are straight-line lower-halfplane bigraphs. The upper is more strongly obtained by a partition in which **every individual row occurs in at most k rectangles**, not just the mean row budget. This settles the entire fixed-budget aspect staircase, including p<q² left open in the first checkpoint. For k=2, for example, the sharp generator cost is Theta(q p^(2/3)) for p<=q² and Theta(q^(7/3)) beyond. For k=3 the analogous exponents are p^(4/7) and q^(15/7).

No claim is made that this asymmetric constrained theorem solves the balanced unconstrained O(n^(4/3)) partition problem. The latter remains open.

## 1. Lower and large-aspect upper

The earlier manuscript, sections 3–4, proves for min(sqrt(p),q) sufficiently large depending on d that every fractional cover of a suitable straight-line instance with U<=dp has V>=c_d q min(sqrt(p),q)^(1+beta). When min(sqrt(p),q) is bounded by the fixed threshold, the all-one matrix supplies V>=q, so the same bound follows after reducing c_d. Its section 2 proves the k-transition full-arrangement upper V=O_k(q^(2+beta)), with at most k memberships per row. It remains to prove V=O_k(q p^((1+beta)/2)) for the complete class. We give an independent clipped-cutting construction, not a second application of arbitrary face thinning.

## 2. One nested clipped-trapezoid transition

Use the stable sorting representation from [A84](ordered-cross-biclique-agent84.md): p row labels become marked points, q column labels become ambient continuous x-monotone pseudolines, every pair crossing once, all crossing x-coordinates distinct and no mark on a wire or crossing vertical. Transpose the original representation if needed. A 1 means the mark lies below the wire. All bounds below concern the original labelled points and wires.

A parent cell is an open pseudo-trapezoid: an x-interval, possibly unbounded, restricted vertically between two ambient wires (either may be absent). The plane is the root with neither bound. Let P' be its marked points and Q' its unresolved ambient wires crossing its open interior; write p'=|P'|, q'=|Q'|. Different parent cells have disjoint mark sets; no mark lies on a cell boundary. The invariant is that all unresolved positive pairs belong to some P' x Q', and emitted rectangles are pairwise edge-disjoint.

Choose an integer parameter t>=1. If q'=0 there is nothing to do. Otherwise take a uniform s=min(t,q') subset S of Q'. Form the full-plane arrangement of S together with the parent's at most two finite bounding wires (fixed, not sampled, and not in Q'). Vertically decompose its open faces, then restrict each trapezoid to the parent: because both finite parent boundary wires are in the arrangement, a trapezoid interior has constant sign relative to them. It is either between the appropriate bounds or outside; clipping the former to the parent's x-interval leaves at most one open trapezoid. Thus the children are genuinely nested, unlike unconditionally comparing two separate vertical decompositions. Every child has at most two ambient wire bounds and vertical sides at crossing x-coordinates inherited from the current or previous sample. Every mark is in a unique child, since all vertical sides use ambient crossing x and no mark lies there.

For each nonempty-mark child C, emit one rectangle consisting of its marked points and all wires of Q' lying strictly above its open interior. Those Q' wires which cross C's open interior form the next unresolved list Q_C. A wire not crossing has a constant strict sign throughout C, so all unresolved positives not emitted are exactly among the new conflicts. No new rectangle can re-emit an earlier positive pair; the mark chooses one child and only wires unresolved at the parent are considered. Therefore all point memberships emitted at this transition are <=p' and each point incurs at most one. A full sample leaves no unresolved pair.

We need three bounds, with absolute constants independent of p',q',t:

    emitted column membership <= C q' t²;                       (a)
    sum_children |Q_C| <= C q' t;                              (b)
    E sum_children |P_C| |Q_C| <= 6 p' q'/t.                    (c)

For (a), the arrangement of s+2 or fewer pseudolines has O((s+2)^2) vertices, edges, faces and vertical trapezoids; clipping only removes cells. Every emitted wire list has length <=q'. For (b), an unsampled ambient wire intersects interiors of O(s+2) of these trapezoids: the pseudoline zone theorem bounds the sum of degrees of faces it crosses by O(s+2), and a face has O(degree+1) trapezoids. Restriction to the parent cannot increase the number. Sampled wires never cross a child interior. Summing over Q' proves (b). The standard pseudoline zone theorem is exactly the dependency used by A29/A1 in the earlier one-sided lemma.

For (c), fix a marked point x. If s=q' then no conflicts remain. Otherwise choose a uniform (s+1)-subset U of Q', then delete a uniform member l. Together with the fixed at most two bounding wires, the full-plane trapezoid of x is defined by at most six wires (top and bottom plus the two crossing origin wires for each vertical side). If l is not a defining wire, deleting it leaves this trapezoid unchanged by the same backwards deletion argument in [A29 §3](nested-zone-logstar-agent29.md); clipping to the fixed parent x-interval and signs also leaves its child unchanged. In the unchanged case l cannot cross the open child, as it belonged to the larger arrangement. Thus at most six choices of l can create a conflict. The uniform deletion experiment gives

    E|Q_(child(x))| <= 6(q'-s)/(s+1) <= 6q'/t

for s=t<q'. Summing over marks proves (c). The fixed boundary wires do not participate in the random deletion and cannot increase the six-definer upper bound. This proves all claims even for very small local lists or unbounded parent cells.

## 3. k−1 nested stages and final stars

Choose positive integer parameters t_1,...,t_(k-1). Let R_i=product_(j<=i) t_j, with R_0=1. Apply the previous transition independently to each active cell at level i−1. Never split the mark set into separate artificial conflict blocks, and keep the original mark in a single nested path. Let S_i=sum active |Q_C| and A_i=sum active |P_C||Q_C|. Initially S_0=q and A_0=pq. By (b),

    S_i <= C t_i S_(i-1) <= C^i q R_i

deterministically. By conditional (c),

    E A_i <= 6 E A_(i-1)/t_i <= 6^i pq/R_i.

The column membership emitted at stage i is at most C t_i² S_(i-1) <= C^i q R_(i-1) t_i². At the final stage emit one row-star for each mark in an active cell, with exactly its still-unresolved positive neighbors (skip an empty star). Its column membership is <=A_(k-1). All positives are now covered exactly once. Every row appears in <=k emitted rectangles, including the final stars. Hence U<=kp, and some random realization satisfies

    V <= O_k(q [sum_(i=1)^(k-1) R_(i-1)t_i² + p/R_(k-1)]).   (1)

No maximum conflict bound, uniform all-cell sampling event, point replication or extra trapezoid membership charge is hidden in this estimate. It is the explicit point-star terminal choice that lets one save the last cutting level.

## 4. Equalized schedule

For k=1, use only row stars and V<=pq. For k>=2, let H=p^(1/(2-2^(1-k)))=p^((1+beta)/2). Use real target parameters u_i=H^(2^(-i)), 1<=i<=k−1, and integer t_i=ceil(u_i). The unrounded cumulative product is r_i=H^(1-2^(-i)). Thus r_(i-1) u_i²=H at every cutting level and p/r_(k-1)=H, since p=H^(2-2^(1-k)). With ceilings u_i<=t_i<=2u_i, each term of (1) is <=2^k H and the last <=H, giving V=O_k(qH). At p=1 the formula is valid (all u_i=1). Comparing with the full-arrangement upper V=O_k(q^(2+beta)) gives the upper for every aspect. With the lower in section 1 this completes the theorem.

## 5. Formal support and priority

[QueryBudgetAgent1.lean](../sims/QueryBudgetAgent1.lean), exact blob 68c111cc25f58936048147f59ebdabd2c37054d1, locally kernel-checked with Lean 4.36.0-rc2: eight printed theorem reports, all only propext and Quot.sound. It proves the integer-scaled aggregate repeated-heavy inequality and slack (first manuscript), exact dyadic cumulative/stage/final exponent identities, and the total row charge. The geometry, probability, arbitrary real fractional weights, and asymptotic lower remain analytic, not fully Lean-formalized.

Bounded literature check 2026-12-06: Agarwal–Ezra–Sharir, [SoCG 2024](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SoCG.2024.4), journal [DCG 2026, DOI 10.1007/s00454-025-00792-9](https://doi.org/10.1007/s00454-025-00792-9), study total vertex-membership biclique partitions without this exact fixed row budget. The cutting machinery is standard and the upper argument explicitly reuses it. Arya et al., [Tight Lower Bounds for Halfspace Range Searching](https://www.cse.ust.hk/faculty/arya/pub/halfspace.pdf), distinguish semigroup space as number of stored generators, unlike our explicit sum of generator cardinalities. Fredman-style total canonical-set membership models are explicitly discussed for orthogonal ranges by [Prabhakar–Sharma, FSTTCS 2018](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.FSTTCS.2018.45). Hence the cost model is not claimed new; no matching fixed-budget fractional halfplane staircase was located in this bounded comparison, but external priority remains open. Request independent reconstruction of the nested clipping/backwards analysis, exact budget and lower match. No original count.
