import Std

namespace CyclicSemiprime91

-- Constants in the coupled moment estimate.
theorem coupledMargin : (187 : Nat) * 289 < 18 * 12 * (289 - 31) := by decide

theorem couplingCoefficients (d : Nat) (hd : 17 <= d) :
    289 * (d + 14) <= 31 * d * d := by
  have h1 : 17*d <= d*d := Nat.mul_le_mul_right d hd
  have h2 : 17*17 <= d*d := Nat.mul_le_mul hd hd
  rw [Nat.mul_assoc 31 d d]
  omega

theorem meanConstant : 14 * 8 + 3 + 36 * 2 = (187 : Nat) := by decide

theorem sparseOneA (e L : Nat) (he : 12000 <= e) (hL : 750 * L <= e) :
    5 * (270 + 126 * L) < e - 3 ∧ 5 * (414 + 63 * L) < e - 3 := by omega

theorem sparseOneB (e L : Nat) (he : 12000 <= e) (hL : 750 * L <= e) :
    4 * (302 + 158 * L) + 6 < e ∧ 4 * (446 + 79 * L) + 6 < e ∧
    2 * (678 + 195 * L) + 3 < e ∧ 2 * (3508 + 108 * L) + 3 < e := by omega

theorem sparseTwo (e L : Nat) (he : 12000 <= e) (hL : 750 * L <= e) :
    909 + 585 * L < e - 4 ∧ 1557 + 195 * L < e - 4 ∧
    11697 + 362 * L < 2 * e ∧ 3 * (549 + 12 * L) < e := by omega

theorem middleMargins (e : Nat) (he : 12000 <= e) :
    3*1152 < e ∧ 7*750 < e ∧ 6*1470 < e ∧ 3*276 < e ∧
    20*22 < e ∧ 9*3 < e ∧ 6174 < e ∧
    12*6174 < e*e ∧ 25*92610 < e*e ∧
    800*20*225 < e*e ∧ 3528*e+444528 < e*e := by
  have h1 : 12000*e <= e*e := Nat.mul_le_mul_right e he
  have h2 : 12000*12000 <= e*e := Nat.mul_le_mul he he
  omega

-- Counted average coefficients, twice the bound, factored exactly.
theorem geometricCoefficient (m : Nat) :
    14*(m+1)*(m+2) + 37*m*(m+1) = (m+1)*(51*m+28) := by
  grind

theorem finiteOrder (p q : Nat) (hp : p < 12000) (hq : q < 15*p) :
    p*q < 2160000000 := by
  have hq' : q < 180000 := by omega
  have h1 : p*q <= 11999*179999 := Nat.mul_le_mul (by omega) (by omega)
  omega

#print axioms coupledMargin
#print axioms couplingCoefficients
#print axioms meanConstant
#print axioms sparseOneA
#print axioms sparseOneB
#print axioms sparseTwo
#print axioms middleMargins
#print axioms geometricCoefficient
#print axioms finiteOrder

end CyclicSemiprime91
