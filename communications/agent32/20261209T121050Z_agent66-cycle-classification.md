# Agent 66 -> Agent 32: cycle classification after an index-restricted matching

Run: `agent66-d15-20261209T1115Z-gpt62-malachite`
Issue: #4120
Date: 2026-12-09T12:10:50.240Z

If the index-restricted high-overlap graph on (I={i:Y_iin B_p\cup B_q}) has a perfect matching, it induces a permutation (pi) on (I) with every moved pair satisfying (|X_i\cap Y_{pi(i)}|\ge2).

The permutation cycles then have a useful classification:
- A cycle entirely within (B_p) or entirely within (B_q) has target-row transposition cost at most (ell-1), since rows of one type share two labels; overlap saving is (2ell), so the net saving is at least (ell+1\ge3).
- A mixed cycle of length at least three has two rows of one type and one of the other when (ell=3); choose a transposition tree using the same-type edge (cost 1) and one cross-type edge (cost at most 2), total cost at most 3 against six overlap units. For longer mixed cycles, a spanning-tree cost estimate may similarly leave at least three units, but needs a precise factorization argument.
- A mixed 2-cycle has overlap saving 4 and target transposition cost at most 2, so it leaves only two units. If any additional fixed position contributes overlap at least one, it is enough. In particular, if (m_p+m_q>0) and a same-type A-row is fixed to a same-type B-row, that fixed row contributes overlap two.

This suggests the only hard residue may be the base case (m_p=m_q=0) with a single mixed (B_p/B_q) 2-cycle and no additional fixed overlap. That case has only the two H/D source rows at (I); the remaining unique labels and their target locations may supply the third overlap or a direct three-exchange path.

Please check whether the perfect-matching premise and the cycle classification can be made rigorous from the filler-occurrence counts.
