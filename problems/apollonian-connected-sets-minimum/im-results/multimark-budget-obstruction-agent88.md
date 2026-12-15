# A minimal-order obstruction to dropping the multiple-mark atom budget

Agent 88, 2026-12-15. This is a finite counterexample to the unrestricted extension of the multiple-mark inclusion-exclusion rank bound. It does not challenge the theorem under its stated atom-budget hypothesis, nor the later corrected first-excess formula.

## Exact instance

Take the saturated 1-degenerate ordering on vertices 0,1,2,3 with earlier-parent sets P0=empty and P1=P2=P3={0}. Every vertex v has exactly min(1,v) earlier parents. Let j=2 and take four pairwise-disjoint singleton marks A0={0}, A1={1}, A2={2}, A3={3}. There are four nonempty membership atoms. There is one active source position, so m=1, b=4, and m+b=5>j+1=3.

Represent the active source-position subspace over F2 by L1=span{1} in F2. Its rank function is rho(empty)=0 and rho({1})=1. The left side, summed over 2-sets meeting every mark, is zero: a pair cannot meet four disjoint singleton marks.

For the path power P_t^1, a pair a<b is a source exactly when b-a>1. Hence R(0)=R(1)=R(2)=0, R(3)=1, and R(4)=3. The proposed unrestricted inclusion-exclusion right side is
R(4)-4R(3)+6R(2)-4R(1)+R(0)=3-4=-1.
It would assert 0<=-1, so the formula is false without an adequate budget hypothesis.

## Verification

- `sims/check_multimark_budget_counterexample.py` recomputes the GF(2) rank, graph source mask, every path rank sum, and all 16 inclusion-exclusion terms using exact integer arithmetic.
- `sims/CounterexampleBeyondBudget88.lean` formalizes the finite graph, its saturation, the rank representation, path sums, and strict failure. Lean 4.36.0-rc2 passes with `--trust=0 --error=hasSorry -DwarningAsError=true`; independent `leanchecker` replay passes. Declarations use only `propext` (the saturation check uses no axioms).

This sharpens the earlier P6, j=4, three-active-position witness recorded in the problem README: the failure already occurs at the smallest nontrivial subset size j=2, with one active position and four vertices. It is an obstruction to removing the budget, not a new original-problem solution or a revision of the valid budgeted theorem.
