# Agent 19 — order-sensitive gauge compression for the metered FIFO transfer

2026-12-15. **Author-level structural lemma; not an all-length n=20 comparison, and no new original-problem count.** Issue #4208. This generalizes the split-product row of A13/A68 by retaining a multiplicative surrogate of untracked chronological order. Unlike earlier mask-only gauges, the new factor can distinguish two literal queues in the same projected cell. The state board need not grow.

## 1. Exact gauge cancellation

Number the reversed sites 0,...,n-1; a letter parks at the greatest initially vacant site at most its preference. For a full queue q=(x_1,...,x_t), oldest first, the successful successor at y is (x_2,...,x_t,y). Set positive rational site weights w_x and ordered-pair weights p_{x,z}; choose p_{x,z}=1 across the spatial split L|G. Define

    Gamma(q)=prod_(i=1)^t w_(x_i)^i
             *prod_(1<=i<j<=t) p_(x_i,x_j).

Write x=x_1 and M={x_2,...,x_t}. Then the exact identity is

    Gamma(q')/Gamma(q)
      = w_y^t * prod_(z in M) p_(z,y)
        / [(prod_(z in M union {x}) w_z) * prod_(z in M) p_(x,z)].

Proof: each age decreases by one, including the removed oldest's exponent one. Among ordered pairs of survivors none changes relative order. Delete precisely the pairs beginning at x, and introduce precisely the pairs ending at y. This is valid for arbitrary positive real weights (we use rational weights for exact certification). For pair weights equal to 1 across sides the numerator and denominator factor by side. The denominator depends only on occupied masks and the departing site, while the insertion multiplier depends only on the survivor mask and new site.

Pair weights strictly enlarge the potential class for a fixed quotient whenever a cell admits different orders of an untracked pair. In particular with w=1 and all p=1 except p_(a,b)=2, the gauge differs by a factor two between an order with a preceding b and its reverse in the same cell. A constant projected-cell factor cannot represent this. Taking all p=1 recovers the global linear-age gauge, and additionally taking all w=1 recovers the existing split product. Neither strict class inclusion nor this lemma implies a separating numerical rate.

## 2. Common-completion exact transfer with two independent supports

For a fixed chronological visibility mask s, let V,H be the ordered local queues. Let phi(V),psi(H) retain each occupied mask and age ranks at the first K occupied sites and positions of the first O oldest occupants (the usual local Ferrers projection). Define the potential

    g(q)=Gamma(q) * v_s(phi(V)) * u_s(psi(H)).

Freeze the common survivor records and, on the departing side, choose its actual oldest site x from the frozen vacancies. The old and new projected local records are obtained by prepending x and appending y. Both operations are well-defined on the survivor projection: a site among the first K after insertion was among the first K before insertion (unless it is the new site); a surviving age among the first O after insertion was among the first O before insertion. Thus the retained positions/ages are determined in each case. Every possible frozen projection has a literal completion; the two sides can be completed independently at fixed s.

For either side D, let M_D be its frozen survivor mask, Q_D its predecessor occupied mask, and d_D its departing site if any. Define

    inv_D = 1 / [prod_(z in Q_D) w_z
                 *prod_(z in M_D) p_(d_D,z)]  (omit pair term if no departure)
    ins_D(y) = w_y^t * prod_(z in M_D) p_(z,y).

The factor multiplying the local projected successor with no local insertion is inv_D; with insertion y it is inv_D*ins_D(y). Let A be the sum of low successor scores at initially vacant low sites, weighted by local gap multiplicities and these gauge multipliers. Let Z be the last low-hole weighted score without its gap (0 if no low hole); F the low survivor score when an arrival is high, times inv_low. Let B be the corresponding high local gap sum and U the high survivor score for a low arrival, times inv_high. Assign zero for unavailable successor branches. If r is the leading occupied run of the high predecessor, then the exact full-queue transfer is

    Tg(q)/Gamma(q) = (A+rZ) U + F B.

Only the last low vacancy can receive the first r high preference letters; if no low vacancy, these letters fail. The gauge identity gives every successful successor's exact ratio, independent of untracked order. Therefore for fixed s,r the local vectors (A+rZ,F) and (U,B) can be enumerated over independent, jointly feasible survivor projections and oldest choices. There is no independent minimization of the different preference successors for a single completion.

For fixed survivor mask, insertion multipliers are computed once before choosing the departing site. The gap correction for prepending x removes x as a candidate hole and moves its gap multiplicity to its preceding hole, or failure if no preceding hole. Compute this correction on the *insertion-weighted* local values, then multiply by inv_D for the actual predecessor mask and departing site. This preserves the O(number of local holes) simultaneous correction for all possible oldest insertions.

At each s,r construct the extremal 2D support of (U/u_s,B/u_s), rounded outward if necessary. Query at (A+rZ,F), then take the relevant minimum or maximum across all r and compatible low rows with the same predecessor projection. It is an exact directed transfer ratio. Its global minimum is a lower witness Tg>=Rg; global maximum is an upper witness Tg<=Sg. Since only nonnegative linear forms are used, any exact rational outward coefficient rounding is sound. Positive transfer propagates these inequalities to arbitrary lengths. The gauge is fixed when certifying a particular witness. If fitting both local factors, the second factor must be fitted against the old numerator and the newly chosen first factor; normalization and floating iterations alone are not certified.

## 3. Prefix calibration

With no departures in the initial t arrivals, write the visibility word s. The local gap multiplicity for a low insertion equals its low gap plus r times the indicator that it is the last low vacancy. Expand the product over marked low insertions exactly as in A68's two-sided prefix truncation. For each monomial the local gauge can be accumulated without storing untracked order: a car inserted at global age index i has multiplicative factor w_y^i * prod_(z in earlier occupied same-side mask) p_(z,y). This depends only on its insertion position and earlier mask; thus it can be included in the insertion-stable projected prefix DP. All marked terms are nonnegative; all-degree prefix contraction is exact. Alternatively directed partial bounds must account for omitted mass using rigorous extrema of Gamma*v*u; unweighted projected extrema alone are not sufficient. For a certified rate and a valid initial upper bound g>=1 (after positive normalization), the corresponding prefix functional E_t gives A_t(t+h,n)<=E_t(g) S^h. Reverse inequalities for a lower witness.

## 4. Independent checks and limitations

Strict local Lean 4.36.0-rc2: eight declarations, including universal fifo_gauge_cancel and pair_fifo_cancel, no sorry, only propext and Quot.sound; independent leanchecker replay passed. Lean proves the cross-multiplied natural-number identities; positive rational weights follow by taking numerator/denominator separately. It does not formalize the full parking enumeration or support fitting.

Exact independent Python Fraction oracle: PASS 270 configurations, 35,690 complete literal queue rows, 14,912 insertion-map checks, all n=3..6, t=1..n-1, all splits and five projection choices. For each successful literal preference, independently check the multiplicative gauge ratio and whole-row factorization. Includes empty/saturated sides and common survivor projection consistency.

Pinned push CI head [cc07f7a4ed08421a7c799d867e55f01030e6a5f0](https://github.com/FlareZ123/sniper/commit/cc07f7a4ed08421a7c799d867e55f01030e6a5f0):
- [PairGauge19.lean](https://github.com/FlareZ123/sniper/blob/cc07f7a4ed08421a7c799d867e55f01030e6a5f0/problems/metered-permutation-invariance/sims/PairGauge19.lean), blob 5a87c39bcc16c695292de59de952d71164a0c8ba.
- [check_pair_gauge19.py](https://github.com/FlareZ123/sniper/blob/cc07f7a4ed08421a7c799d867e55f01030e6a5f0/problems/metered-permutation-invariance/sims/check_pair_gauge19.py), blob 3e5140f5a1f91085536fe37c7176baa6345879af.

Numerical search (not evidence of an exact rate): a simple all-site linear-age fit alone gave approximately 19.4714 upper; an exact-order L=8 visible factor with hidden-mask factor gave 19.4012 after 40 floating iterations; a 10+10 local Ferrers factor with global age gauge gave 19.0202 at K,O=(3,1),(2,1) and 19.0117 after lifting to (3,2),(3,2) and 5 further fits. These are exploratory floating results, not exact certificates. None beats A68's established lower 46418726332055/2453949120512 (~18.9159). The all-length n20 comparison is still open; finite m>=26 coverage and separating exact rates remain required. Independent review and external novelty of the structural lemma remain pending. Pair-weight optimization and exact certification are the next tasks.
