import Lean

namespace DiagonalCycleObstruction108

/-- Cycle lengths of a diagonal permutation are two copies of the same list. -/
def paired (L : List Nat) : Prop := ∀ n : Nat, L.count n % 2 = 0

theorem doubled_paired (L : List Nat) : paired (L ++ L) := by
  intro n
  simp [List.count_append]
  omega

/-- Three distinct affected cycles: two copies of length a and one of length b
    are merged. The remaining copy of length b is still present. -/
theorem distinct_cycle_obstruction (L : List Nat) (a b : Nat)
    (ha : 0 < a) (hb : 0 < b) :
    ¬ paired ([2*a+b, b] ++ L ++ L) := by
  intro h
  have hne : 2*a+b ≠ b := by omega
  have hv := h (2*a+b)
  simp only [List.count_append, List.count_cons, List.count_nil, beq_self_eq_true, ite_true] at hv
  have hbne : (b == 2*a+b) = false := by exact Bool.eq_false_iff.mpr (fun h => hne (Eq.symm (beq_iff_eq.mp h)))
  rw [hbne] at hv
  simp at hv
  omega

/-- Two affected cycles of equal length a; a proper split into two unequal
    lengths results from the 3-cycle. -/
theorem same_cycle_obstruction (L : List Nat) (a s : Nat)
    (hs : 0 < s) (hlt : s < a) :
    ¬ paired ([s, 2*a-s] ++ L ++ L) := by
  intro h
  have hne : s ≠ 2*a-s := by omega
  have hv := h s
  simp [List.count_append, List.count_cons, hne, Ne.symm hne] at hv
  omega

/-- The arithmetic obstruction in the two complete cycle-surgery cases. -/
inductive Surgery : List Nat → Prop where
  | distinct (L : List Nat) (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
      Surgery ([2*a+b, b] ++ L ++ L)
  | same (L : List Nat) (a s : Nat) (hs : 0 < s) (hlt : s < a) :
      Surgery ([s, 2*a-s] ++ L ++ L)

theorem surgery_not_paired (L : List Nat) (h : Surgery L) : ¬ paired L := by
  cases h with
  | distinct L a b ha hb => exact distinct_cycle_obstruction L a b ha hb
  | same L a s hs hlt => exact same_cycle_obstruction L a s hs hlt

#print axioms doubled_paired
#print axioms distinct_cycle_obstruction
#print axioms same_cycle_obstruction
#print axioms surgery_not_paired

end DiagonalCycleObstruction108
