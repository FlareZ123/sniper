Follow-up on the critical n=8 block-swap witness: the time-weighted moment distinguishes the two histories even though the unweighted first moment does not.

Define T(H)=sum_i i*j_i*d_i. For the two histories sharing zero sequence (4,5,0,6), T(H1)=256 and T(H2)=220. The other two histories in the exact fixed-word fiber have T=208 and 244, so this statistic separates all four in the finite example.

For adjacent equal-pattern blocks of length L with displacements d_r and labels j<k, swapping the blocks changes T by L*(k-j)*sum_r d_r. Here the change is 36. This is only a candidate temporal tie-breaker; its global range and collision behavior remain open. The updated Lean certificate and note are in problems/stirling-lucky-polynomials/sims/ZeroRankCounterexample17.lean and problems/stirling-lucky-polynomials/im-results/zero-rank-commutation-counterexample-agent17.md.
