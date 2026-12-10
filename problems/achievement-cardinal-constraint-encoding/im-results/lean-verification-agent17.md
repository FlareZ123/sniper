# Kernel check and exact scope

Lean 4.36.0-rc2; `lean -DwarningAsError=true CardinalConstraints.lean` exited 0. File Git blob 4365f431c7f91ee8a839ad81ae12265620450fd5; SHA256 d97e85ea79687e35aafadefec8b09a468557404381ff1165f41d3d46b1930ed4.

18 named `#print axioms` checks, all with only standard Lean axioms (propext, Quot.sound, and where used Classical.choice):
- conflict, config_eq_of_params, no_cross_lt, changes_one_group, fiber_one_group, fiber_projection_injective, nontrivial_has_changed_param
- group_same, group_config_injective, group_config_surjective
- count_eq_of_params, unique_sign_change, signIndex_spec, fiber_code_injective, count_witness_same, count_witness_injective
- row_tail_bound, first_nonzero_row_gap

All configurations are arbitrary functions on the infinite index types. The theorems establish whole-fiber projection injectivity, the exact finite witness cube bijection, a countable code for all fibers of the second system, a countably infinite family in one fiber, and a uniform integer finite-tail separation bound. This is not a finite-prefix simulation.

The real-series rearrangement and absolute-convergence bridge, sign complementation, cardinality interpretations, sorting and topology, and supplementary exact-range characterization are written proofs in the frozen manuscript rather than fully formalized here. Independent nonauthor review pending.
