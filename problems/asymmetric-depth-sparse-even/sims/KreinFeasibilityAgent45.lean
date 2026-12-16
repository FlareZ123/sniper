import Lean
open Nat
namespace AsymmetricDepthKrein

theorem sge3_krein1_positive (s mu : Nat) (hs : 3 ≤ s) (hmu : 0 < mu) :
    0 < mu * (s * (s - 3) + 1) + (s^2 + s - 1) * (s - 1)^2 := by
  have h1 : 0 < s * (s - 3) + 1 := by omega
  have h2 : 0 < s^2 + s - 1 := by omega
  have h3 : 0 < (s - 1)^2 := Nat.pow_pos (by omega)
  have hp1 : 0 < mu * (s * (s - 3) + 1) := Nat.mul_pos hmu h1
  have hp2 : 0 < (s^2 + s - 1) * (s - 1)^2 := Nat.mul_pos h2 h3
  omega

theorem sge3_krein2_positive (s mu : Nat) (hs : 3 ≤ s) (hmu : 0 < mu) :
    0 < mu * (s^2 + s - 1) + s^2 * (s * (s - 3) + 1) := by
  have h1 : 0 < s^2 + s - 1 := by omega
  have h2 : 0 < s * (s - 3) + 1 := by omega
  have h3 : 0 < s^2 := Nat.pow_pos (by omega)
  have hp1 : 0 < mu * (s^2 + s - 1) := Nat.mul_pos hmu h1
  have hp2 : 0 < s^2 * (s * (s - 3) + 1) := Nat.mul_pos h3 h2
  omega

theorem s2_krein1_positive (mu q : Nat) (hq : 0 < q) (hprod : mu * q = 4) :
    0 < 5 - mu := by
  have hmul : mu * 1 ≤ mu * q := Nat.mul_le_mul_left mu hq
  omega

theorem s2_krein2_positive (mu : Nat) (hmu : 0 < mu) :
    0 < 5 * mu - 4 := by omega
end AsymmetricDepthKrein

#print axioms AsymmetricDepthKrein.sge3_krein1_positive
#print axioms AsymmetricDepthKrein.sge3_krein2_positive
#print axioms AsymmetricDepthKrein.s2_krein1_positive
#print axioms AsymmetricDepthKrein.s2_krein2_positive
