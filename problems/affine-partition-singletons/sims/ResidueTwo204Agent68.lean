import Std

namespace ResidueTwo204Agent68

-- A third B direction forces all six unordered collisions and both missing
-- positions, so C=8. That is incompatible with the exact noncollapsed budget.
theorem no_three_B (n a c C : Nat) (hs : n+a+3+c=18) (hc : c≤1)
    (hp : 8*a+36*3+21*c=136+17*C) (hC : C=8) : False := by omega

theorem no_dirty_without_negative_row (n a b C : Nat)
    (hs : n+a+b=18) (hn : n=0) (hb : b≤2)
    (hp : 8*a+36*b=136+17*C) : False := by omega

theorem no_dirty_with_negative_row (n a b C : Nat)
    (hs : n+a+b+1=18) (hn : n≤2) (hb : b≤2)
    (hp : 8*a+36*b+21=136+17*C) : False := by
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  have hn' : n=0 ∨ n=1 ∨ n=2 := by omega
  rcases hb' with h|h|h <;> rcases hn' with hn|hn|hn <;> omega

theorem clean_pair_profile (n a b C : Nat)
    (hs : n+a+b=18) (hb : b≤2) (hp : 8*a+36*b=136+17*C) (hC : C≤6) :
    C=0 ∧ ((n=1 ∧ a=17 ∧ b=0) ∨ (n=8 ∧ a=8 ∧ b=2)) := by
  have hC' : C=0 ∨ C=1 ∨ C=2 ∨ C=3 := by omega
  have hb' : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases hC' with h|h|h|h <;> rcases hb' with hb|hb|hb <;> omega

theorem collapsed_budget (n a b c C : Nat)
    (hs : n+a+b+c=17) (hactive : a+b+c≥15) (hc : c≤1)
    (hp : 8*a+36*b+21*c=17*C) (hC : C≤8) :
    C=8 ∧ n=0 ∧ a=17 ∧ b=0 ∧ c=0 := by
  have hC' : C=8 := by omega
  have hb' : b=0 := by omega
  have hc' : c=0 ∨ c=1 := by omega
  rcases hc' with h|h <;> omega

theorem dual_excess (e E J S : Nat) (hJ : J≤12)
    (h : E+136*e+17*S=1596+17*J) : e≤13 := by omega

theorem dual_unweighted_excess (e E S : Nat)
    (h : E+136*e+17*S=1596) : e≤11 := by omega

theorem min_slice (b : Nat) (hb : 2≤b ∧ b≤5) :
    (if b=2 then 119 else if b=3 then 85 else if b=4 then 68 else 51)*b>170 := by
  have h : b=2 ∨ b=3 ∨ b=4 ∨ b=5 := by omega
  rcases h with h|h|h|h <;> subst b <;> decide

#print axioms no_three_B
#print axioms no_dirty_without_negative_row
#print axioms no_dirty_with_negative_row
#print axioms clean_pair_profile
#print axioms collapsed_budget
#print axioms dual_excess
#print axioms dual_unweighted_excess
#print axioms min_slice
end ResidueTwo204Agent68
