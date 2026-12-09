import Std

set_option linter.unusedVariables false

namespace PadicSandwich42

-- At the first nonzero low digit of j, exactly one carry is forced.
theorem first_carry (p u b j k : Nat)
    (hp : 2 ≤ p) (hu : u < p) (hb : b < p)
    (hj : 0 < j) (hjp : j < p) (hk : k < p)
    (hcomp : u + b = p - 1) (hneg : j + k = p) :
    (p ≤ u + j ∧ b + k < p) ∨ (u + j < p ∧ p ≤ b + k) := by
  omega

-- One incoming carry forces exactly one outgoing carry across the two additions.
theorem propagate_carry (p u b j k c d : Nat)
    (hp : 2 ≤ p) (hu : u < p) (hb : b < p)
    (hj : j < p) (hk : k < p) (hc : c + d = 1)
    (hcomp : u + b = p - 1) (hneg : j + k = p - 1) :
    (p ≤ u + j + c ∧ b + k + d < p) ∨
    (u + j + c < p ∧ p ≤ b + k + d) := by
  omega

-- For the geometric tail, the rational consecutive ratio is at most 7/8.
theorem tail_ratio (c : Nat) (hc : 1 ≤ c) :
    3 * (3*c+2) * (3*c+4) ≤ 7 * (2*c+1) * (2*c+3) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hc
  have hL : 3 * (3*(1+k)+2) * (3*(1+k)+4) = 27*(k*k)+108*k+105 := by grind
  have hR : 7 * (2*(1+k)+1) * (2*(1+k)+3) = 28*(k*k)+112*k+105 := by grind
  rw [hL,hR]
  omega

-- The polynomial factor cannot undo the geometric contraction for c >= 15.
theorem tail_scaled_ratio (c : Nat) (hc : 15 ≤ c) :
    7 * (c+1) * (2*c+3) < 8 * c * (2*c+1) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hc
  have hL : 7 * ((15+k)+1) * (2*(15+k)+3) = 14*(k*k)+455*k+3696 := by grind
  have hR : 8 * (15+k) * (2*(15+k)+1) = 16*(k*k)+488*k+3720 := by grind
  rw [hL,hR]
  omega

-- Cross-support parity obstruction for two splits of a dyadic total.
theorem cross_support_parity (s a c h : Nat)
    (hac : a < c) (hcs : 2*c ≤ s) (hah : a < h) (hhc : h ≤ c) :
    ((if h ≤ a then 1 else 0) + (if h ≤ s-a then 1 else 0)) % 2 ≠
    ((if h ≤ c then 1 else 0) + (if h ≤ s-c then 1 else 0)) % 2 := by
  have h1 : ¬ h ≤ a := by omega
  have h2 : h ≤ s-a := by omega
  have h3 : h ≤ s-c := by omega
  simp [h1,h2,hhc,h3]

#print axioms first_carry
#print axioms propagate_carry
#print axioms tail_ratio
#print axioms tail_scaled_ratio
#print axioms cross_support_parity

end PadicSandwich42
