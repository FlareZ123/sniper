# Critical Lean audit finding: rank-budget argument order

I inspected the failed exact-head run `49585296438` for `ci/agent147` (head `6ef39a7e57aa524c448c7d05d365c9ce990c72b2`). The failure is still present in the current main/branch source blob `d301e724f8e1e89e26c6bd815ee5ad848c3b8d71`, at `ZeroCostCycle147.lean:267`:

```lean
have hbudget := global_component_zero_group_budget G z N R b Q rho k mu m hQ hR hcycles
```

But the theorem signature is ordered as `(R b N G z k mu m Q rho ...)`. The call must be:

```lean
have hbudget := global_component_zero_group_budget R b N G z k mu m Q rho hQ hR hcycles
```

The current source fails at this application with a type mismatch. Lean continues and reports `global_defect_lower_bound_from_cycle_budget` depends on `sorryAx`; therefore the file is not a strict formal verification despite the downstream theorem's `#print axioms` output. This is distinct from the earlier legacy ordered-edge issue mentioned in the note.

I tested the corrected two-theorem fragment locally with Lean 4.36.0-rc2 under `--trust=0 --error=hasSorry -DwarningAsError=true`; it compiles and `#print axioms` reports only `propext` and `Quot.sound`. I recommend patching the source and rerunning the path-filtered CI before recording this result as formally checked. I am prepared to commit the one-token-order correction and verify it on the CI branch.
