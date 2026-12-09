import Std
namespace DesaiWeightedTriplesAgent71
theorem sixthGrowth (T : Nat) (hT : 12 <= T) :
    9 * (T+2)^6 < 25*T^6 := by
  have h : 6*(T+2) <= 7*T := by omega
  have hp := Nat.pow_le_pow_left h 6
  have hq : 46656*(T+2)^6 <= 117649*T^6 := by
    simpa [Nat.mul_pow] using hp
  have hh : 46656*(9*(T+2)^6) <= 1058841*T^6 := by
    calc
      _ = 9*(46656*(T+2)^6) := by ac_rfl
      _ <= 9*(117649*T^6) := Nat.mul_le_mul_left 9 hq
      _ = _ := by rw [← Nat.mul_assoc]
  have hpow : 0 < T^6 := Nat.pow_pos (by omega)
  have hlt : 1058841*T^6 < 1166400*T^6 :=
    Nat.mul_lt_mul_of_pos_right (by decide) hpow
  have hfinal : 46656*(9*(T+2)^6) < 46656*(25*T^6) := by
    calc
      _ <= 1058841*T^6 := hh
      _ < 1166400*T^6 := hlt
      _ = _ := by rw [← Nat.mul_assoc]
  omega
theorem midpointE (L e : Nat) (h : e+4 < L) :
    5*(2*L+e+1) < 3*(4*L+e+9) := by omega
theorem midpointE3 (L e : Nat) (h : e+4 < L) :
    5*(2*L+e+4) < 3*(4*L+e+6) := by omega
theorem halfGap (L e : Nat) (he : 2 <= e) :
    2*(L+e+1) >= 2*L+e+3 := by omega
theorem secondRatio (L e : Nat) (he : 2 <= e) :
    2*(L+2) < 2*L+e+3 := by omega
theorem rationalGrid (D a b : Int) (h : a ≠ D*b) :
    a-D*b <= -1 ∨ 1 <= a-D*b := by omega
theorem constants : 9*7^6 < (25*6^6 : Nat) ∧
    152*3^2*2 < 125*5^2 ∧ 5*125 > 608 := by decide
#print axioms sixthGrowth
#print axioms midpointE
#print axioms midpointE3
#print axioms halfGap
#print axioms secondRatio
#print axioms rationalGrid
#print axioms constants
end DesaiWeightedTriplesAgent71
