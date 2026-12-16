import Std

namespace TernaryArmGrid104

-- A three-point residue interval filled by three consecutive terms of
-- a nontrivial cyclic progression. L>=6 excludes the wrap ambiguity.
theorem three_indices (L a A B C : Int)
    (hL : L >= 6) (ha : 1 <= a ∧ a < L)
    (hA : 0 <= A ∧ A <= 2) (hB : 0 <= B ∧ B <= 2)
    (hC : 0 <= C ∧ C <= 2)
    (hAB : A-a = B ∨ A-a = B-L)
    (hBC : B-a = C ∨ B-a = C-L)
    (hneq : A ≠ B ∧ B ≠ C ∧ A ≠ C) :
    (a = 1 ∧ A = 2) ∨ (a = L-1 ∧ A = 0) := by omega

theorem two_indices_one_step (L a A B : Int)
    (hL : L >= 3) (ha : 1 <= a ∧ a < L)
    (hA : 0 <= A ∧ A <= 1) (hB : 0 <= B ∧ B <= 1)
    (hAB : A-a = B ∨ A-a = B-L) (hne : A ≠ B) :
    (a = 1 ∧ A = 1) ∨ (a = L-1 ∧ A = 0) := by omega

theorem two_indices_two_steps (L a A B : Int)
    (hL : L >= 3) (ha : 1 <= a ∧ a < L)
    (hA : 0 <= A ∧ A <= 1) (hB : 0 <= B ∧ B <= 1)
    (hAB : A-2*a = B ∨ A-2*a = B-L ∨ A-2*a = B-2*L)
    (hne : A ≠ B) :
    (2*a = L+1 ∧ A = 1) ∨ (2*a = L-1 ∧ A = 0) := by omega

theorem small_private_upper (d h E y A B r0 r1 : Int)
    (hh : h >= 1) (hr0 : 0 <= r0 ∧ r0 < h) (hr1 : 0 <= r1 ∧ r1 < h)
    (hN : 0 <= A ∧ 0 <= B ∧ A+B <= 2)
    (hE : E = r0+r1+(A+B)*h)
    (hy : y >= 4*h-1) (hle : y <= E) : False := by
  have hmul := Int.mul_le_mul_of_nonneg_right (show A+B <= 2 by omega) (by omega : 0 <= h)
  omega

theorem missing_two (h x u : Int) (hh : h >= 1) (hx : 2*h <= x ∧ x < 3*h)
    (hu : u >= h) (h1 : u <= x) (h2 : 2*u <= x)
    (hm : u = h ∨ u >= 2*h) : u = h := by omega

theorem private_level_pair (h step x a b : Int)
    (hh : h >= 1) (hs : step >= 2*h) (hx : x < 3*h)
    (ha : 0 <= a) (hb : 0 <= b) (hne : a ≠ b)
    (h1 : a*step <= x) (h2 : b*step <= x) :
    (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) := by
  have ha1 : a <= 1 := by
    by_cases h : a <= 1
    · exact h
    · have hp := Int.mul_le_mul_of_nonneg_right (show 2 <= a by omega) (show 0 <= step by omega)
      omega
  have hb1 : b <= 1 := by
    by_cases h : b <= 1
    · exact h
    · have hp := Int.mul_le_mul_of_nonneg_right (show 2 <= b by omega) (show 0 <= step by omega)
      omega
  omega

theorem half_arm_case (A1 A2 B1 B2 X Y : Int)
    (hX : X >= 6) (hY : Y >= 6)
    (ha : A1 >= 0 ∧ A2 >= 1 ∧ A1+A2 = X-2)
    (hb : B1 >= 1 ∧ B2 >= 0 ∧ 2*(B1+B2) = Y-2)
    (hm1 : min A1 (B1-1) = 0) (hm2 : min (A2-1) B2 = 0) :
    (B1 >= 2 ∧ A1 = 0 ∧ B2 = 0) ∨ (B1 = 1 ∧ B2 >= 1 ∧ A2 = 1) := by omega

-- With a small shared v numerator and private mass (Q+1)/(2Q),
-- first signed-axis reduction follows by this exact degree balance.
theorem beta_one_shared (d h c Q vlq vjq v3q : Int)
    (hd : d >= 0) (hc : 2*c <= Q-1)
    (hs : vlq+vjq+v3q = Q*d) (hl : vlq = c*h)
    (hp : 2*v3q = (Q+1)*d) : c*(d-h) <= vjq := by
  have hm := Int.mul_nonneg (show 0 <= Q-1-2*c by omega) hd
  rw [Int.sub_mul, Int.sub_mul, Int.one_mul, Int.mul_assoc] at hm
  rw [Int.add_mul, Int.one_mul] at hp
  rw [Int.mul_sub]
  omega

theorem odd_half_minus_strong (d h vl step R : Int)
    (hh : h >= 1) (hstep : step >= 2*h)
    (hvl : 2*vl < d-step) (hR : R = d-h-2*vl-1) : R >= h := by omega

theorem odd_half_plus_strong (d h vl step R : Int)
    (hh : h >= 1) (hstep : step >= 2*h)
    (hvl : 2*vl < d-step) (hR : R = d+h-2*vl-1) : R >= 2*h := by omega

theorem maxS_repair (S T S' T' : Int)
    (hS : S' <= S-1) (hT : T' <= T+1)
    (hmin : S+T <= S'+T') : S' = S-1 ∧ T' = T+1 := by omega

end TernaryArmGrid104

#print axioms TernaryArmGrid104.three_indices
#print axioms TernaryArmGrid104.two_indices_one_step
#print axioms TernaryArmGrid104.two_indices_two_steps
#print axioms TernaryArmGrid104.small_private_upper
#print axioms TernaryArmGrid104.missing_two
#print axioms TernaryArmGrid104.private_level_pair
#print axioms TernaryArmGrid104.half_arm_case
#print axioms TernaryArmGrid104.beta_one_shared
#print axioms TernaryArmGrid104.odd_half_minus_strong
#print axioms TernaryArmGrid104.odd_half_plus_strong
#print axioms TernaryArmGrid104.maxS_repair
