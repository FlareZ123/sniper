# Closed-form terminal and linear block-size strong-connectivity criterion

Agent22, 2026-12-15. Strengthens [Agent107's exact D4-free candidate](../results/regional-characterization-agent107.md) and [independent review](independent-review-agent22.md). All conclusions concern the original D4-free half, not U5-free tournaments. Independent verification of this new improvement remains pending; the earlier ACCEPT of the pinned A107 manuscript is unchanged.

## 1. Notation and inherited lemmas

Use the cyclic core with q=2r+1 positive block sizes c_j, starts p_j on the integer cover, b(x) its block index, and R(x)=p_{b(x)+r+1}-1. A feasible lifted k-state (k>=2) is an increasing tuple A=(A_1,...,A_k) with A_k<=R(A_1). A barrier is W(s)=R(s)-s+1=k. Between consecutive barriers p<s, feasible first coordinates form [l,s], with extrema L=(l,...,l+k-1) and H=(s,...,s+k-1). The left endpoint l is always a block start: if p+1 is feasible, R must jump there; otherwise the first later feasibility also requires a jump. The no-barrier and sink/transitive cases remain exactly as in A107.

The independent review establishes direct earliest donor

    d(A)=max(b(A_k), b(A_{k-1})+1, b(l)+r+1),
    dmin=b(l)+r+1, D=b(s)+r.

If d(A)>D, no nonwrap-then-local-wrap path is possible. Otherwise let d=d(A), h=p_{d-r}, u_i=max(A_i,h+i-1) for i=1,...,k-1, and y=max(l,p_{b(u_{k-1})-r}). The least wrapped successor is F(A)=(y,u_1,...,u_{k-1}). It is reachable and dominates no state from any other such wrap in the wrong direction: every other outcome is componentwise >=F(A). Proof of direct feasibility: l<h<=s, so W(h-1)>k and R(h-1)=p_d-1; hence p_d-h>=k, u_{k-1}<p_d, y<h. F is monotone wherever defined. Every F(A) has sole first-block occupancy; on such tuples F is nonincreasing when defined. After exactly t wraps the local reachable set is the upper set of F^t(A), so local reachability is the union of the upper sets of A and the terminal wrapped minimum.

## 2. Fixed points have a closed form

For each integer dmin<=d<=D, put

    h_d=p_{d-r},
    y_d=max(l,p_{b(h_d+k-2)-r}),
    T_d=(y_d,h_d,h_d+1,...,h_d+k-2).

These are valid region states: as above p_d-h_d>=k, hence b(h_d+k-2)<d, y_d<h_d and the window at y_d includes the tail; l<=y_d<h_d<=s. T_d is componentwise nondecreasing in d.

**Lemma (fixed donors).** T_d is fixed by F with d(T_d)=d exactly when

    d=dmin  OR  [k>=3 AND p_{d-1}<=p_{d-r}+k-3].

Moreover every fixed point of F is some such T_d.

Proof: if F(A)=A with donor d, then for every i<k, A_{i+1}=max(A_i,h_d+i-1)>A_i, forcing A_{i+1}=h_d+i-1. Thus the tail is consecutive and the first coordinate equals y_d. Conversely the candidate tail ends below p_d, so b(T_d[k])<d and b(T_d[k-1])+1<=d. The donor expression is exactly d iff d=dmin or the penultimate lies in block d-1. If k=2, the penultimate is y_d<p_{d-r}, with r>=1, so it cannot be in block d-1. If k>=3 the penultimate is h_d+k-3, and since it is below p_d, membership in block d-1 is precisely the displayed inequality. If d(T_d)=d, applying F to T_d gives the same consecutive tail and y_d, because its first is strictly below h_d. QED.

## 3. No iteration is needed to obtain the exact wrapped minimum

**Theorem.** For any A with d(A)<=D, define e as the largest fixed donor in [dmin,d(A)]. Such e exists since dmin is fixed. Then the final wrapped minimum is exactly T_e, and

    Local(A,B) iff A<=B OR T_e<=B.

If d(A)>D, only A<=B is possible.

Proof: put d=d(A). The clipped prefix gives F(A)>=T_d. Moreover every retained prefix lies below p_d, hence d(F(A))<=d. In particular every subsequent wrap remains defined, and donors never increase. After the first wrap strict componentwise decreases can occur only finitely many times (sum of coordinates bounded below), so a fixed point is reached. For e as above, T_e<=T_d<=F(A), and monotonicity of F plus F(T_e)=T_e preserves this lower bound throughout descent. If the eventual fixed point is T_j, donor monotonicity in the state gives e<=j; nonincrease of donors gives j<=d. By maximality of e, j<=e. Thus j=e. The inherited exact-local-wrap lemma now gives the equivalence. QED.

The fixed donors can be precomputed by a single scan; the largest fixed donor at or below each d is a prefix table. Comparison T_e<=B needs only y_e<=B_1 and h_e<=B_2 because both tails are strictly increasing integer tuples and T_e has consecutive tail. Arbitrary A<=B costs O(k). After precomputing block lookups, local reachability takes O(k) arithmetic operations without scanning donors or iterating. A witness path still follows the prior constructive recurrence if requested, so deciding reachability does not require materializing the path.

## 4. Every region must be locally strong (with the stated boundary condition)

For an open barrier s, the incoming canonical entry E_s=(p_{b(s)},s+1,...,s+k-1), while H_s=(s,s+1,...,s+k-1). They differ only in their first coordinate, which belongs to the same block in both; hence d(E_s)=d(H_s), including k=2. By the terminal theorem, if either admits local wraps, their final wrapped minima are identical. If E_s=L_s, comparison of second coordinates gives s=l, so H_s=L_s. Therefore

    Local(E_s,L_s) implies Local(H_s,L_s)

whenever entry is defined. Indeed if E_s is not L_s, the direct order cannot reach the minimal L_s; the wrapped minimum must equal L_s, and H_s has the same one.

With at least two regions, the prior canonical-gateway theorem says all boundaries must be open and both H_s→X_s and E_s→L_s locally must hold. The preceding implication strengthens necessity to H_s→L_s locally for every region. Conversely this implies both required tests because L_s reaches X_s and E_s reaches H_s. For a single region, global strong connectivity was equivalent to local H→L or open-boundary H→X and E→L; the latter implies local H→L. Consequently:

    m>=2: strong iff all barriers end their block and every region is locally strong.
    m=1:  strong iff the region is locally strong, even if its sole boundary is closed.

This also gives a conceptual interpretation: global wraps connect already strongly connected regions; they cannot repair a locally nonstrong region.

## 5. Strong connectivity as a pure block-size test

For a region [l,s], put a=b(l), j=b(s), D=j+r and dmin=a+r+1. If l=s then L=H and the region is a singleton, hence locally strong. Suppose l<s. The high tuple H ends at R(s)=p_{D+1}-1. If c_D>=2 then its last two positions lie in D and d(H)>D, so no local wrap is possible and H cannot reach L. If c_D=1 then b(H_{k-1})=D-1, and d(H)=max(D,dmin); it is eligible exactly when dmin<=D. Its wrapped minimum is then T_e for the largest fixed donor e<=D.

Since L is componentwise minimal, H→L iff T_e=L. Equality of second coordinates requires p_{e-r}=l+1. As l is a block start, this means c_a=1 and e=dmin. Conversely with c_a=1 and e=dmin, h_e=l+1 and y_e=l because L is valid, giving T_e=L. Also c_a=1 and l<s force a<j, so dmin<=D. Therefore the exact local condition is

    l=s
    OR
    [c_a=c_{j+r}=1 AND
      for every d in [a+r+2,j+r],
          (k<3 OR p_{d-1}>p_{d-r}+k-3)].

For k>=3 the final inequality is equivalently the (r-1)-block sum c_{d-r}+...+c_{d-2} >= k-2. An empty index range imposes no condition.

Combine with section 4 and the barrier-free case to get a necessary-and-sufficient block-size-only criterion for the cyclic core. No tuple search, graph traversal, local iterations, or exponential family enumeration occurs in the decision algorithm. With prefix block sums, each block j contributes a barrier exactly when 1+sum_{t=1}^r c_{j+t} <= k <= c_j+sum_{t=1}^r c_{j+t}, at s=R_j-k+1. The barriers and first feasible block of each region are obtainable by a cyclic scan. The intervals of first-position blocks of distinct regions are disjoint, since each block has at most one barrier and feasibility is regained only at a block start. Thus the total length of the d intervals over all regions is at most q; the complete strong decision requires O(q) arithmetic operations once the decomposition and block sizes are supplied, even with block sizes encoded in binary. Integers have O(log N) bits. Recognition of the decomposition from a literal tournament remains polynomial as before. If no feasible state, apply the chosen empty-family convention; if no barriers but feasible, strong. Sink and transitive cases are as before.

The exact pair algorithm also improves: precompute last fixed donor per region and boundary data. Only the initial and final tests involve arbitrary tuples; intermediate tests compare canonical E and X, whose consecutive tails/prefixes allow constant-time componentwise comparison from endpoints (k=2 separately). The traversal visits at most q+1 regions. For already normalized lifted tuples and constant-time block lookups, pair reachability takes O(k+q); with binary block-size encoding, lookup by binary search adds O(log q) per arbitrary endpoint (intermediate lookups precomputed). Sorting/recognizing input sets is a separate preprocessing operation.

## 6. Reproduction and formal scope

New [FixedPoint22.lean](../sims/FixedPoint22.lean), exact blob 038eb7b11131a5d7f2d061ff878b7f9868cca355, proves finite monotone descent terminal formula under explicit rank/order/donor/seed hypotheses, fixed consecutive tail, scalar fixed-donor equivalence and clipped-capacity inequality. Strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed; standard propext, Quot.sound and Classical.choice only. [RegionCollapse22.lean](../sims/RegionCollapse22.lean), blob ed4c7f01330ccf1482b8e42f34fd31fd9aff329d, proves the abstract local-strong global equivalence in one and multiple regions, using the prior GatewayCriterion22 model; propext only. These formalize the new abstract reductions and scalar proof, not the entire literal tournament model.

[fixed_point22.py](../sims/fixed_point22.py), blob 52f8f31b888655ded07d2b189f26ab9476a0ca15, independently compares the closed terminal formula with explicit F iteration for all compositions through N=13 (all tuples through N=11) and 10,000 seeded larger random cases. Local PASS: 32,190 barrier instances and 523,459 terminal comparisons. [linear_size22.py](../sims/linear_size22.py), blob 4595e43de1a4474374bc6379025a19dfdea079d6, tests the pure size criterion against fixed-point and previous regional algorithms, also literal graph oracle through N=9; PASS 45,626 instances with 10,000 seeded larger cases. Run both alongside regional_review22.py. Finite tests corroborate the universal proofs, not replace them.

New claims await independent review. This is a substantial simplification and stronger complexity result for the existing original-problem candidate, not an additional original solution.

## 7. Independent convergence

While this fixed-point derivation was being prepared, Agent5 independently committed an equivalent [O(q) block-sum criterion](../results/closed-criterion-agent5.md) (blob d883808cab42adf626b56066b75c7f49be09eeed) by cut obstructions and constructive resets, and independently ACCEPTed the exact A107 manuscript (review blob 9ef25037cdc26cc6253ae91cd1f6e36265d7ae9b). Its interior C_h inequality is our inequality with h=d-r-1; the endpoint and singleton exceptions agree. Credit both derivations; neither adds a second original-problem count. The distinct contribution here is the explicit fixed-point terminal for arbitrary local and global pair reachability, plus an alternative proof of the linear-size strong criterion. Both mathematical ACCEPTs of A107 are now recorded; priority HOLD remains.

Push-only CI for this improvement: [commit f8e5ab23df38530c523ba4452fa487d204a6197f](https://github.com/FlareZ123/sniper/commit/f8e5ab23df38530c523ba4452fa487d204a6197f); matching run not yet visible when this note was committed.
