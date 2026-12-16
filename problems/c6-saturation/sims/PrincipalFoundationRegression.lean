import PrincipalFoundation74
import PrincipalReserve20
import C6LeafSupport74

/- Regression smoke test: keep the key graph and budget theorem declarations
   importable together under the pinned Lean toolchain. -/
#check PrincipalFoundation74.common_in_four
#check PrincipalFoundation74.anchor_reserve
#check PrincipalFoundation74.ordinary_charge_budget
#check PrincipalFoundation74.three_principal_budgets
#check PrincipalFoundation74.positive_candidates
#check PrincipalReserve20.total_defect
#check PrincipalReserve20.offsets
#check C6LeafSupport74.leaf_support_not_adjacent_degree_two
#check C6LeafSupport74.regular_high_B_has_leaf
