import Std

namespace SurplusCore120

def bonus (h : Nat) : Nat := if (2*h) % (h-2) = 0 then 0 else 1

theorem quotient_ge_two (h : Nat) (hh : 3 ≤ h) : 2 ≤ (2*h)/(h-2) := by
  have hd : 0 < h-2 := by omega
  apply (Nat.le_div_iff_mul_le hd).2
  omega

theorem unconditional_threshold (h q m : Nat) (hh : 3 ≤ h)
    (hm : 7*((2*h)/(h-2))+11+bonus h ≤ m) : 33 ≤ h+q+m := by
  by_cases h8 : 8 ≤ h
  · have hj := quotient_ge_two h hh
    omega
  · have hc : h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl <;> simp [bonus] at hm <;> omega

theorem independent_exterior_threshold (h m : Nat) (hh : 3 ≤ h)
    (hm : 9*((2*h)/(h-2))+11+bonus h ≤ m) : 37 ≤ h+m := by
  by_cases h8 : 8 ≤ h
  · have hj := quotient_ge_two h hh
    omega
  · have hc : h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl <;> simp [bonus] at hm <;> omega

theorem row_removal_surplus (c m c' m' : Nat)
    (hc : 3 ≤ c-m) (hcols : c'=c-2) (hrows : m'+1 ≤ m) : 2 ≤ c'-m' := by
  omega

theorem row_removal_nonempty_surplus (c m c' m' : Nat)
    (hc : 2 ≤ c-m) (hcols : c'=c-2) (hrows : m'+1 ≤ m) : 1 ≤ c'-m' := by
  omega

#print axioms quotient_ge_two
#print axioms unconditional_threshold
#print axioms independent_exterior_threshold
#print axioms row_removal_surplus
#print axioms row_removal_nonempty_surplus
end SurplusCore120
