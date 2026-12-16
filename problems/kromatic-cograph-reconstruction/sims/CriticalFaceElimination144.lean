import Std
set_option warningAsError true
namespace CriticalFaceElimination144
def bicliqueIndependenceAtMinusOne (u v : Nat) : Int :=
  (1 + (-1 : Int))^u + (1 + (-1 : Int))^v - 1
theorem biclique_independence_minus_one (u v : Nat) (hu : 0 < u) (hv : 0 < v) :
    bicliqueIndependenceAtMinusOne u v = -1 := by
  unfold bicliqueIndependenceAtMinusOne
  have hu0 : u ≠ 0 := Nat.ne_of_gt hu
  have hv0 : v ≠ 0 := Nat.ne_of_gt hv
  have hbase : 1 + (-1 : Int) = 0 := by omega
  rw [hbase, Int.zero_pow hu0, Int.zero_pow hv0]
  omega
def forestIndependenceAtMinusOne (isolates : Nat) (parts : List (Nat × Nat)) : Int :=
  (0 : Int)^isolates * (parts.map fun uv => bicliqueIndependenceAtMinusOne uv.1 uv.2).prod
theorem biclique_product_minus_one (parts : List (Nat × Nat))
    (hparts : ∀ uv ∈ parts, 0 < uv.1 ∧ 0 < uv.2) :
    (parts.map fun uv => bicliqueIndependenceAtMinusOne uv.1 uv.2).prod
      = (-1 : Int)^(parts.length) := by
  induction parts with
  | nil => simp
  | cons uv rest ih =>
    have huv := hparts uv (by simp)
    have hrest : ∀ x ∈ rest, 0 < x.1 ∧ 0 < x.2 := by
      intro x hx
      exact hparts x (by simp [hx])
    rw [List.map_cons, List.prod_cons]
    rw [biclique_independence_minus_one uv.1 uv.2 huv.1 huv.2, ih hrest]
    simp [Int.pow_succ, Int.mul_comm]
theorem neg_one_pow_is_unit (n : Nat) :
    (-1 : Int)^n = 1 ∨ (-1 : Int)^n = -1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rcases ih with h | h
    · rw [Int.pow_succ, h]; simp
    · rw [Int.pow_succ, h]; simp
theorem forest_independence_at_minus_one (isolates : Nat) (parts : List (Nat × Nat))
    (hparts : ∀ uv ∈ parts, 0 < uv.1 ∧ 0 < uv.2) :
    forestIndependenceAtMinusOne isolates parts =
      if isolates = 0 then (-1 : Int)^(parts.length) else 0 := by
  unfold forestIndependenceAtMinusOne
  rw [biclique_product_minus_one parts hparts]
  by_cases h : isolates = 0
  · simp [h]
  · have hp : 0 < isolates := Nat.pos_of_ne_zero h
    rw [Int.zero_pow (Nat.ne_of_gt hp)]
    simp [h]
theorem forest_independence_minus_two_ne_zero (isolates : Nat)
    (parts : List (Nat × Nat)) (hparts : ∀ uv ∈ parts, 0 < uv.1 ∧ 0 < uv.2) :
    forestIndependenceAtMinusOne isolates parts - 2 ≠ 0 := by
  rw [forest_independence_at_minus_one isolates parts hparts]
  by_cases h : isolates = 0
  · simp [h]
    rcases neg_one_pow_is_unit parts.length with hp | hp <;> rw [hp] <;> decide
  · simp [h]
theorem join_independence_minus_one (isolates : Nat) (fValue : Int)
    (hIso : 0 < isolates) :
    (fValue + (1 + (-1 : Int))^isolates - 1) - 1 = fValue - 2 := by
  have hIso0 : isolates ≠ 0 := Nat.ne_of_gt hIso
  have hbase : 1 + (-1 : Int) = 0 := by omega
  rw [hbase, Int.zero_pow hIso0]
  omega
theorem axis_reducible_example (Y : Int) :
    (Y^6 - Y^3 + 1) * (Y^15 + 3*Y^12 + 3*Y^9 - 3*Y^3 - 3) =
      Y^21 + Y^15 + 2*Y^18 - 3 := by
  grind

#print axioms biclique_independence_minus_one
#print axioms biclique_product_minus_one
#print axioms forest_independence_minus_two_ne_zero
#print axioms join_independence_minus_one
#print axioms axis_reducible_example
end CriticalFaceElimination144
