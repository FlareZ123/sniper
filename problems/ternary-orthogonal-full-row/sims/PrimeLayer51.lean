import Std

namespace PrimeLayer51

/-- The factorisation used to force equal repeated-column multiplicities. -/
theorem factor_equal (a b m : Int) (h : a * (m-a) = b * (m-b)) :
    a = b ∨ a + b = m := by
  have hz : (a-b)*(m-a-b) = 0 := by
    grind
  rcases Int.mul_eq_zero.mp hz with h1 | h2
  · left; omega
  · right; omega

/-- One full column at most, and every other column needs at least two
    zeros: this exceeds the minimal-rank zero budget. -/
theorem no_full_basis (r z f : Nat) (hr : 4 ≤ r) (hf : f ≤ 1)
    (hz : 2*(r-f) ≤ z) (hb : z ≤ r) : False := by omega

/-- A layer of size q+1 with equal valuation has an even column-group
    size when all its rows are balanced. This is the scalar sign-sum step. -/
theorem balanced_sign_group (c pos neg : Nat) (h : pos = neg)
    (hc : c = pos+neg) : c % 2 = 0 := by omega

/-- The odd determinant bound at the two small exceptional prime values. -/
theorem q5_gap : (7 : Nat)*6^6 < 5^8 := by decide
theorem q3_higher_gap : (5 : Nat)*4^4 < 3^8 := by decide

/-- The uniform large-prime gap after bounding (1+1/q)^q by 3. -/
theorem q_ge7_gap (q : Nat) (hq : 7 ≤ q) :
    3*(q+2)*(q+1) < q*q*q := by
  have hq2 := Nat.mul_le_mul_right q hq
  have h6 : 6*(q+1) < q*q := by omega
  calc
    3*(q+2)*(q+1) ≤ (6*q)*(q+1) :=
      Nat.mul_le_mul_right (q+1) (by omega)
    _ = (6*(q+1))*q := by ac_rfl
    _ < q*q*q := Nat.mul_lt_mul_of_pos_right h6 (by omega)


/-- Minimum-rank groups have total support c(q+1), not just row weight cq. -/
theorem p37_large_prime (q c : Nat) (hq : 23 ≤ q) (hc : 12 ≤ c) :
    252 < (q+1)*c := by
  have h1 := Nat.mul_le_mul_right c (show 24 ≤ q+1 by omega)
  have h2 := Nat.mul_le_mul_left 24 hc
  omega

theorem p47_large_prime (q c : Nat) (hq : 23 ≤ q) (hc : 14 ≤ c) :
    318 < (q+1)*c := by
  have h1 := Nat.mul_le_mul_right c (show 24 ≤ q+1 by omega)
  have h2 := Nat.mul_le_mul_left 24 hc
  omega

theorem p47_q19_only_c14 (c : Nat) (hc : 14 ≤ c)
    (he : c % 2 = 0) (hm : 20*c ≤ 318) : c = 14 := by omega

theorem p37_q19_only_c12 (c : Nat) (hc : 12 ≤ c)
    (he : c % 2 = 0) (hm : 20*c ≤ 252) : c = 12 := by omega

theorem p37_q19_only_h19 (H : Nat) (hh : 19 ≤ H)
    (hs : 20*12 ≤ 259-H) : H = 19 := by omega

theorem p47_q19_forbids_h36 (H : Nat) (h : 2*20 ≤ H) : H ≠ 36 := by omega

#print axioms factor_equal
#print axioms no_full_basis
#print axioms balanced_sign_group
#print axioms q5_gap
#print axioms q3_higher_gap
#print axioms q_ge7_gap
#print axioms p37_large_prime
#print axioms p47_large_prime
#print axioms p47_q19_only_c14
#print axioms p37_q19_only_c12
#print axioms p37_q19_only_h19
#print axioms p47_q19_forbids_h36

end PrimeLayer51
