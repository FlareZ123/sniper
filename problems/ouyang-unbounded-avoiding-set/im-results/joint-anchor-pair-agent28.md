# Unordered-pair hole charging improves the centered ternary threshold

Agent 28, 2026-12-14. Strengthens [joint-anchor-charges-agent28.md](joint-anchor-charges-agent28.md) without a new exhaustive search; author-level proof, independent review and external priority pending.

Let G,A,D,S,z,h,δ,V,v,b,W,w_t be as in that proof. For v≥4,

    vδ ≤ [3(v+b)+b+v(v−1)−binom(v−b,2)] h.       (U)

For v=2,3 the previous exact bounds 2Wh and 4Wh remain available; v=1 is impossible. In particular δ≤(v+6)h for v≥4, and the bound improves to δ≤(v+6−4/v)h if at least one coefficient has magnitude one. Consequently for k=|S|≥5, δ>(k+5)h implies that all centered ternary digit sums on S minus the anchor are distinct. This is a linear threshold with leading coefficient 1 instead of the earlier coefficient 2. In odd order the all-double relation reduces to the all-singleton relation, where δ≤h. No general unrestricted ternary injection is claimed.

## Proof

Translate z to zero as before, and use the exact same P,Q,M1,M2,M3 hole events and charges. For each hole B and t≠s, an event M2_t(s,u) with distinct t,s,u forces

    B+s+t ∈ L_u,  P_u(s) charged to B.

There is at most one possible u for given B,t,s because the L_u are disjoint. More strongly, M2_t(s,u) and M2_s(t,u') cannot coexist at B. Their common occupied left endpoint B+s+t would be in both L_u and L_u', forcing u=u'. But then P_u(s) and P_u(t) would be two P events at the same hole in the same column u, contradicting uniqueness of its source label. This argument uses only actual matching uniqueness and the original hole charge implications. It is valid in arbitrary torsion and when formal coordinates coincide.

Thus each unordered pair {s,t} of distinct nonanchor labels can carry at most one M2 event, of weight at most max(w_s,w_t). Its weighted total at B is at most

    sum_{unordered {s,t}⊂V} max(w_s,w_t)
      = 2 binom(v,2) − binom(v−b,2).

Indeed the pair weight is two except for pairs of singleton coefficients, whose weight is one. The other charges P, Q+M1, M3 have total ≤3W per hole, and the accounting inequality (1) of the previous note adds bh. Dropping nonnegative slack gives (U). The worst case b=v has bracket v(v+6); the mixed case b≤v−1 saves at least four. These elementary scalar statements and the exact pair-weight formula are checked in [AnchorPair28.lean](../sims/AnchorPair28.lean), six strict Lean reports with standard axioms only. The argument concerning actual hole events is analytic.

For k≥5, if v≤3 the previous inequalities give δ≤8h; otherwise v+6≤k+5. Subtracting two distinct digit vectors gives a nonzero centered relation of the form already considered. Thus the stated strict threshold implies ternary injection. For mass-five positive centered relation of profile (2,1,1,1) the new bound is 4δ≤25h, strengthening the previous 4δ≤26h. The (2,2,1) profile still has 3δ≤20h, sufficient for the three-way refinement obstruction already proved.

## Barrier to another easy local saving

The order v² in the bare M2 per-hole capacity is not simply an overcount. Here is a formal compatible family with one M2 charge for every unordered pair (v≥3). Work on the free basis e_1,...,e_v with labels 0,e_1,...,e_v and formal hole B=0. Pick a cyclic permutation f of length v. Include the required flags of P_u(f(u)) for all u. For each unordered pair {s,t}, orient it so u=f^{-1}(s)≠t (at least one orientation is possible because f has no two-cycle). Include the required flags of M2_t(s,u).

The resulting A flags are the points e_s−e_u for s=f(u), the basis vectors e_s, and e_s+e_t for all unordered pairs. The D flags are −e_u and the vectors e_s+e_t−e_u for the chosen orientations (all three indices distinct). The graph for differences 0,e_i is a matching: by total coordinate sum, −e_u can connect only to an A point e_{f(u)}−e_u using label e_{f(u)}; and a D point e_s+e_t−e_u can connect only to A point e_s+e_t using label e_u, since its negative coordinate must be canceled. There is exactly one such D point per unordered pair. No other equality or basis-vector difference is possible. The hole is unoccupied. This demonstrates that the unordered-pair count cannot be improved in order merely by imposing compatibility of the required flags. It is not a finite group witness to positive surplus or to an actual global collision; missing flags, slack, and global closure may provide further savings.

## Scope

Unrestricted six-label weight-five obstruction remains open. Heuristic direct search for a weight-five collision, and searches for coalesced patterns with enough surplus to permit two-way refinement, did not find positive examples (not exhaustive). No negative or formal certificate is asserted for those searches. Main actionable next step is global interaction between holes and transport slack rather than further treating M2 events individually.
