import Std

namespace MarkedRelay99

def capConstant (r : Nat) : Nat := r^4 + r^3 + 3*r^2 + 1

theorem cap_constant_identity (r : Nat) :
    (r*(r+1)+1)^2 = capConstant r + r^3 + 2*r := by
  unfold capConstant
  grind [Nat.pow_succ]

theorem margin_shift (s : Nat) :
    2 * capConstant (s+4) = (s+6)^2 * ((s+4)^2+1) +
      (s^4 + 14*s^3 + 73*s^2 + 164*s + 126) := by
  unfold capConstant
  grind [Nat.pow_succ]

theorem margin (r : Nat) (hr : 4 <= r) :
    (r+2)^2*(r^2+1) <= 2 * capConstant r := by
  obtain ⟨s, hs⟩ : ∃ s : Nat, r = s+4 := ⟨r-4, by omega⟩
  subst r
  change (s+6)^2*((s+4)^2+1) <= 2 * capConstant (s+4)
  rw [margin_shift]
  omega

theorem radial_margin (r : Nat) (hr : 4 <= r) :
    (r+2)*2*r <= 2 * capConstant r := by
  have hm := margin r hr
  have h1 : 2*r <= (r+2)*(r^2+1) := by
    have h2 : r <= r^2+1 := by
      obtain ⟨s, hs⟩ : ∃ s : Nat, r = s+4 := ⟨r-4, by omega⟩
      subst r
      rw [show (s+4)^2+1 = (s+4)+(s^2+7*s+13) by grind [Nat.pow_succ]]
      omega
    calc
      2*r <= (r+2)*r := by
        exact Nat.mul_le_mul_right r (by omega)
      _ <= (r+2)*(r^2+1) := Nat.mul_le_mul_left _ h2
  have h3 := Nat.mul_le_mul_left (r+2) h1
  have hh : (r+2)*((r+2)*(r^2+1)) = (r+2)^2*(r^2+1) := by
    grind [Nat.pow_succ]
  rw [hh] at h3
  calc
    (r+2)*2*r = (r+2)*(2*r) := by grind
    _ <= (r+2)^2*(r^2+1) := h3
    _ <= 2 * capConstant r := hm

theorem relay_word_even (j : Nat) : 1 + (2*j+1) = 2*(j+1) := by omega

theorem two_marks_same_parity (a b : Nat) : (2*a+2*b)%2 = 0 := by omega

#print axioms cap_constant_identity
#print axioms margin_shift
#print axioms margin
#print axioms radial_margin
#print axioms relay_word_even
#print axioms two_marks_same_parity
end MarkedRelay99
