import Std

namespace RepairResource114

/-- On a heavy-child path the resource is precisely the lost mass. -/
theorem heavy_resource (s a : Nat) (hle : a ≤ s) (hheavy : s < 2*a) :
    min a (s-a) = s-a := by
  have h : s-a ≤ a := by omega
  exact Nat.min_eq_right h

/-- On a light child the resource is its entire mass. -/
theorem light_resource (s a : Nat) (h : 2*a ≤ s) :
    min a (s-a) = a := by
  have h' : a ≤ s-a := by omega
  exact Nat.min_eq_left h'

/-- The losses on a heavy path telescope. -/
theorem path_step (s a b : Nat) (h₁ : b ≤ a) (h₂ : a ≤ s) :
    (s-a)+(a-b) = s-b := by omega

/-- In a valid local reconstruction, a gap exterior to a witness interval
    has at most the outside-token count plus two boundary slots. -/
theorem outside_slot_bound (q R : Nat) (hq : q ≤ 3*R) (hR : 1 ≤ R) :
    q+2 ≤ 5*R := by omega

/-- An inside endpoint costs at most 3*s slots, but its marker is exterior;
    division by the ordinary marker multiplicity absorbs the large factor. -/
theorem marker_compensation (s R : Nat) (hs : 1 ≤ s) :
    (3*s)*(5*R) ≤ (3*s-2)*(15*R) := by
  have h : s ≤ 3*s-2 := by omega
  have h' := Nat.mul_le_mul_right (15*R) h
  calc
    (3*s)*(5*R) = s*(15*R) := by
      simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ ≤ (3*s-2)*(15*R) := h'

/-- The coarse bound for j=1 and j=2 local flags. -/
theorem one_flag (R : Nat) : 5*R+15*R ≤ 35*R := by omega

theorem two_flags (R : Nat) : (5*R)^2 + 2*(5*R)*(15*R) ≤ (35*R)^2 := by
  have h₁ : 5*R ≤ 35*R := by omega
  have h₂ : 5*R + 2*(15*R) ≤ 35*R := by omega
  calc
    (5*R)^2 + 2*(5*R)*(15*R) = (5*R)*(5*R+2*(15*R)) := by
      rw [Nat.pow_succ, Nat.pow_one, Nat.mul_add]
      simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    _ ≤ (35*R)*(35*R) := Nat.mul_le_mul h₁ h₂
    _ = (35*R)^2 := by rw [Nat.pow_succ, Nat.pow_one]

#print axioms heavy_resource
#print axioms light_resource
#print axioms path_step
#print axioms outside_slot_bound
#print axioms marker_compensation
#print axioms one_flag
#print axioms two_flags
end RepairResource114
