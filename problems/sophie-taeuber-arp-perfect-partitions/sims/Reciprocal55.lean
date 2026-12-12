import Lean

namespace Reciprocal55

-- Turns and acute endpoint count for two orientation bits (integer 0/1).
theorem turn_ledger (b c k : Int) (hb : 0 ≤ b ∧ b ≤ 1)
    (hc : 0 ≤ c ∧ c ≤ 1) (hk : 0 ≤ k) :
    let acute := b + 1 - c
    let turn := k + b - c
    0 ≤ acute ∧ acute ≤ 2 ∧
    (turn < 0 ↔ k = 0 ∧ acute = 0) ∧
    (turn = 0 ∧ 0 < k ↔ k = 1 ∧ acute = 0) := by
  dsimp
  omega

-- Interior triangular sectors use one unit, outer sectors use 3+turn.
-- At a repeated outer vertex with no negative turn there are exactly
-- two straight outer sectors and no bounded triangular sectors.
theorem two_outer_nonnegative (a b f : Nat)
    (h : 3 + a + (3 + b) + f = 6) : a = 0 ∧ b = 0 ∧ f = 0 := by
  omega

theorem three_outer_one_negative (a b f : Nat)
    (h : 2 + (3 + a) + (3 + b) + f = 6) : False := by
  omega

theorem two_outer_one_negative (a f : Nat)
    (h : 2 + (3 + a) + f = 6) :
    (a = 0 ∧ f = 1) ∨ (a = 1 ∧ f = 0) := by
  omega

def area (a b c t : Nat) := t*t + 2*t*(a+b+c) + 2*(a*b+b*c+c*a)
def h (b c t : Nat) := b+c+t

theorem normal_area_expand (a b c t : Nat) :
    area a b c t = 2*a*(h b c t) + (t*t+2*t*(b+c)+2*b*c) := by
  unfold area h
  grind

theorem normal_area_lower (a b c t : Nat) :
    2*a*(h b c t) ≤ area a b c t := by
  rw [normal_area_expand]
  omega

theorem normal_height_lower (a b c t : Nat) (hab : b ≤ a) (hac : c ≤ a) :
    h b c t * h b c t ≤ area a b c t := by
  have h1 := Nat.mul_le_mul_right b hab
  have h2 := Nat.mul_le_mul_right c hac
  unfold area h
  grind

theorem normal_perimeter (a b c t : Nat) :
    (a+t)+b+(c+t)+a+(b+t)+c ≤ 2*a+3*h b c t := by
  unfold h
  omega

theorem small_sides (b c t : Nat) :
    b ≤ h b c t ∧ c ≤ h b c t ∧ b+t ≤ h b c t ∧ c+t ≤ h b c t := by
  unfold h
  omega

#print axioms turn_ledger
#print axioms two_outer_nonnegative
#print axioms three_outer_one_negative
#print axioms two_outer_one_negative
#print axioms normal_area_expand
#print axioms normal_area_lower
#print axioms normal_height_lower
#print axioms normal_perimeter
#print axioms small_sides

end Reciprocal55
