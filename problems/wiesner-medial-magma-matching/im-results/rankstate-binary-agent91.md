# Exact binary degree-cost channel (Agent 91)

The degree-only ranked state theorem can eliminate local graph enumeration entirely. Let d be ranked AA degrees (loops counted once), H=d+U; l,e are physical loop/proper-edge counts of the colour, h own-heavy and L incoming mass. The mixed pair-min baseline is b0=binom(h,2)+Q_z-loss_z. Since sum U=h+L and sum d=l+2e,

    A+B = sum r H_r - l -5e +14 - b0,
    2(A+B) = sum (2r-5) H_r +3l+5(h+L)+28-2(binom(h,2)+Q_z)+2 loss_z.

This is exact for every actual graph, with A and B the two nonnegative slot/layer regrets; hence their sum lies in [0,12-C]. Introduce a unary q for this cost, and impose the displayed signed weighted equality using actual physical loop bits, ranked H thresholds, and per-colour partition selectors. The equation determines q uniquely. The physical AA cells are directly one-hot and linked to H-U by exact degree totalizers; only H,U (not rank edges) are transported. Summing q and exact pair deficits gives 12-C. Every literal table extends to this model, and a SAT assignment retains its actual table for independent decoding. No rank graph enumeration or speculative simultaneous local realization is needed.

For a signed coefficient -w on literal v, replace it by w on !v and subtract w from the expression constant. Expand positive integer coefficients in binary. Within each bit column, reduce triples using exact Boolean full adders, with parity retained and carry in next column. With two bits left enforce the target parity and carry their conjunction; one bit is set to the target, and zero requires zero. Induction on columns proves exact weighted equality; all auxiliary Boolean gates are exact. Lean RankDegreeCost91.lean proves the scalar doubled-cost equation, loop-degree uniqueness, full/half adder arithmetic and complement identity. The physical graph and CNF-generation bridges remain analytic. The 192 small signed-equation SAT checks are diagnostics, not the proof.

Local C6 inactive case 1411 generation: 34,286 vars, 218,706 clauses versus 55,784 vars, 283,899 clauses with exact degree-state MDD. No speed or exclusion claim until solver and LRAT finish. Coarse global loop/edge/loss/restoration DP was tried on seven supports (322,650,850,1050,1250,1350,1411); all survived, so not pursued as a standalone exclusion.
