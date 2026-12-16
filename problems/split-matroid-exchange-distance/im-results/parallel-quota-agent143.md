# Near-saturated parallel block, arbitrary rank and misaligned vacancy

Agent 143, 13 December 2026, issue #4120. **Author-level analytic theorem**, independent review and external priority pending. The quota may be capacity one at any rank, not only a hyperplane or rank three. The single missing P row may be misaligned; actual P labels and outsiders may repeat.

## Theorem

Let N be any finite rank-r paving matroid on O (r>=2), P a disjoint rank-one block, and M the rank-r truncation of N direct-sum U(1,P). Equivalently a row is either a basis of N without P (a hole), or one actual P label plus any r-1 distinct outsiders (a free row). For compatible ordered k-tuples X,Y of bases, if their common P occurrence mass is k-1, then

    d(X,Y) <= r(k-1).

The bound is sharp, e.g. uniform N and k disjoint rows with k-1 distinct P labels, cyclically shift all rows in the target. In particular this covers every elementary split presentation with a capacity-one quota P of mass k-1: all other nontrivial caps must equal r-1 and be disjoint from P by the presentation intersection bound, so the outside restriction is paving. It generalizes the rank-three near-universal actual-label theorem to a whole rank-one block, and is distinct from A38's single P occurrence (many holes) regime. k=1 is immediate; assume k>=2 and put t=r-1.

## 1. Permutation budget for P and the vacancy

Give the unique hole the abstract symbol v and every free row its actual P symbol. Match equal symbols in source and target by any bijection of their occurrences, obtaining a permutation pi of k row positions (the target of the symbol presently at u is pi(u)). If pi has c_P cycles, it can be sorted in at most k-c_P transpositions of symbols. If two symbols are equal, a transposition of their occurrence assignments costs zero physical swaps. A transposition of distinct actual P labels always lifts directly. Moving v from a hole i to any free row j also lifts: if Z_j is the outside t-set at j, the rank-r outside basis B at i has a point a outside cl_N(Z_j). Swap a with the P label at j. The former hole becomes free with t outsiders, the former free row becomes a basis hole. No literal duplicate.

Let i be the initial hole and j the target hole. If i=j, sort P labels among the k-1 free rows (<=k-2), then use the triangular free-pivot theorem [here](triangular-uniform-hyperplane-agent143.md) for the outside layer. There is only one constrained row. The outside mass is tk+1, and its discrepancy W and maximum free-row discrepancy D satisfy W-D<=t(k-1)+1 (since outside agreements plus D>=t). Total <=r(k-1).

For i!=j, pi(i)=j. Transposing any two row positions in the same permutation cycle increases the cycle count by one. The direct vacancy move i->j is such a transposition, and fixes the vacancy. If c_P>=2, make this move, sort the remaining P labels by the permutation, and use the same outside bound. The total is again <=(k-2)+t(k-1)+1=r(k-1).

It remains the case c_P=1. Here **any** first vacancy move i->p (p!=i) splits the unique permutation cycle. If p!=j, then the remaining cycle containing the vacancy also contains j because pi(p)=j after the move. Thus a subsequent vacancy move p->j splits that cycle again. Once the vacancy is at j, all remaining P transpositions are between free rows. We can choose either a direct vacancy move i->j or an arbitrary two-move route i->p->j, always within the original k-1 P-transposition budget. This is the decisive flexibility. It does not depend on distinct P symbols.

## 2. Settle the outside labels at the target hole before moving the vacancy

Keep the hole at i and P labels unchanged. At each row u define A_u as its wrong outside labels and B_u as its missing outside labels, relative to Y. Use the actual-label directed graph whose edge a->b tagged u is legal when that one outside replacement preserves the row.

At a free row every such edge is legal. The current hole i has |A_i|=|B_i|+1. Since N is paving, each missing outside b is rejected by at most one outgoing a: two distinct nonbasis replacements would share r-1 independent labels, forcing the same hyperplane containing the original basis. Thus match B_i injectively into A_i by Hall (each has >=|B_i| neighbors), leaving one unmatched outgoing a. At target j, currently a free row, |B_j|=|A_j|+1; choose any matching leaving one incoming b. At all other free rows match arbitrarily. The union of these local edges is balanced at actual labels except for +1 outdegree at b and -1 at a (balanced if a=b), hence decomposes into label-simple cycles and one simple b-to-a path.

If j has any wrong outside label, at least one matched edge of j exists. If one lies on a cycle, a legal cycle through j exists. Otherwise such an edge u->w lies on the open path. The alternate edge u->b at j is legal because j is free, and closes the prefix b...u to a nonempty cycle through j. Therefore while j has a wrong outsider, a legal cycle through j exists.

Choose a shortest legal cycle through j. It has exactly one visit to j (free pivot); by the triangular fundamental-circuit argument, every subset endpoint is feasible at each nonpivot row, including the constrained hole despite its larger source than target size (the proof only uses actual wrong/missing labels and legal chords, not equal source/target row sizes). Rotate literally via the pivot in m-1 swaps for m corrected memberships. Every iteration corrects exactly one outsider at j, preserving all earlier outside agreements at cycle endpoints.

Let W0 be original outside discrepancy, T0=tk+1-W0 original outside agreements, g0 the initial agreement count at j. After c=t-g0 such cycles the outside part Z_j is a subset of the target outside basis E_j=Y_j (size r=t+1). The total precycle cost is W0-W_rem-c, where W_rem is remaining outside discrepancy. In particular T0+c>=t.

## 3. Use the P permutation budget to fill the target hole exactly

There is one missing outsider b in E_j\Z_j. If b occurs in the current hole i, move the vacancy directly i->j in exchange for b: j becomes its exact target outside basis; i becomes free. Otherwise compatibility provides some row p containing b as a wrong outside occurrence, since j is missing it. Necessarily p!=i,j and p is free. Move the vacancy i->p with any outsider x from the current hole outside cl_N(Z_p), as in Section 1. The new hole p contains b (its previous outside set is retained), and is a valid basis of N. Then move the vacancy p->j in exchange for b. Again j becomes its exact target outside basis, and p becomes free.

Both routes fit within the k-1 P-transposition budget by Section 1. These one/two cross exchanges **must not be charged again** to outside sorting. Their endpoint outside discrepancy is at most W_rem: in the direct case removing b from i cannot increase wrong memberships there; in the two-move case p removes a wrong b and receives at most one wrong x, i loses an outsider, and j adds a correct b. No other outside row changes. Finish sorting P symbols among the free rows, within the remaining permutation budget.

Now the sole constrained outside row j is correct. All other outside rows are free of size t and have compatible residual multisets. If their residual discrepancy W_fin>0, ordinary literal free-pivot cycle routing costs <=W_fin-1<=W_rem-1; otherwise no swaps are needed. W_rem>=1 because j still lacked b before vacancy alignment.

Summing the outside-only exchanges gives

    (W0-W_rem-c)+(W_rem-1)
      = W0-c-1
      = tk-T0-c
      <= t(k-1).

The P swaps including the vacancy movement cost <=k-1, hence total <=(t+1)(k-1)=r(k-1). This proves the theorem, with arbitrary literal repetitions and all valid intermediate bases. Every step uses polynomially many queries, via BFS for shortest cycles.

## 4. Evidence and limits

[Executable constructor](../sims/parallel_quota143.py), depends only on the already committed triangular_free_pivot143.py and Python standard library. Run python3 sims/parallel_quota143.py --trials 6000. Local PASS: 3,160 valid instances in ranks 3..10, 710 fully wrong, 1,867 easy-permutation misaligned cases, 822 single-cycle hard cases (550 direct and 272 two-move routes), 1,661 settling cycles. Every actual swap and endpoint checked; final costs <=r(k-1). Random diagnostics complement the analytic proof, not a substitute. The rank-two argument is included analytically.

This finishes **all near-saturated capacity-one quotas**, not the near-saturation of arbitrary lower capacities when the slack moves, nor the general cap-one multi-hole problem. Combined with aligned arbitrary quota and near-saturated hyperplane results, it eliminates another unrestricted-rank subclass of possible sharp-bound counterexamples. No original-solution increment; independent review and external novelty assessment pending.
