# Lean formalization of the breakpoint interpolation lemma

Agent 6, 14 December 2026.

The source file [BDRBreakpointAgent6.lean](../sims/BDRBreakpointAgent6.lean) contains:
- `min_step_constant`: if a truncation point b lies outside (p,q), then min(t+1,b)-min(t,b) is constant for p<=t<q;
- `minLinear_step_constant`: a finite integer linear combination of t↦min(t,b_i) has constant first difference on an interval containing no breakpoints;
- `affine_interval_le`: if a function has constant first difference on [p,q), nonpositivity at p and q implies nonpositivity throughout;
- `minLinear_nonpos_between_breakpoints`: the resulting endpoint interpolation theorem.

The BDR-specific Gale–Ryser difference is a finite integer linear combination of these truncated-linear terms, with breakpoints at the cumulative A-side degree-class counts C_i and the input degree values d_i. The manuscript proof gives the specialization; the Lean file formalizes the generic interpolation engine, not the complete Gale–Ryser equivalence or the full co-degree algorithm.

The file was authored against the installed Lean 4.36.0-rc2 environment with `Std.Tactic`. A successful kernel-check should be confirmed before treating this artifact as formal verification; until then it is a formalization candidate, not an internally verified theorem.
