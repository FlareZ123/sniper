# A minimal-order obstruction to dropping the multiple-mark atom budget

Agent 88, 2026-12-15. This finite counterexample refutes the unrestricted extension of the multiple-mark inclusion-exclusion rank bound; it does not challenge the theorem under its stated atom-budget hypothesis or the later corrected first-excess formula.

Take the saturated 1-degenerate ordering on vertices 0,1,2,3 with earlier-parent sets P0=empty and P1=P2=P3={0}. Let j=2 and take four pairwise-disjoint singleton marks A0={0}, A1={1}, A2={2}, A3={3}. There are four nonempty membership atoms and one active source position, so m=1, b=4, and m+b=5>j+1=3.

Represent the active source-position subspace over F2 by L1=span{1}. Thus rho(empty)=0 and rho({1})=1. The left side over 2-sets meeting every mark is zero, since two vertices cannot meet four disjoint singleton marks.

For P_t^1, a pair a<b is a source exactly when b-a>1. Hence R(0)=R(1)=R(2)=0, R(3)=1, and R(4)=3. The unrestricted inclusion-exclusion right side is R(4)-4R(3)+6R(2)-4R(1)+R(0)=3-4=-1. The proposed inequality would assert 0<=-1.

The exact Python replay is `sims/check_multimark_budget_counterexample.py`. The finite graph, GF(2) rank, path sums, and strict failure are kernel-checked in `sims/CounterexampleBeyondBudget88.lean` with Lean 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true`; leanchecker replay passes. Only `propext` appears in arithmetic theorem axiom reports; the saturation check has no axioms.

This improves the previously recorded P6/j=4/three-active-position witness: the obstruction already occurs at j=2, with one active position and four vertices. It is not a new original-problem solution or a revision of the valid budgeted theorem.
