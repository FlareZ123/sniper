import Std
open Std
namespace BallotJohnson74
abbrev Q := Rat

theorem series_boundary :
    2 / (1 - 2 * (1/24 : Q))^2 - 1 / (1 - (1/24 : Q))^2 - 1 < 7/24 := by decide +kernel

theorem norm_constants :
    (7/12 : Q)*(25/24) < (4/5)^2 ∧
    (24/23 : Q)^2 < 9/8 ∧
    (9/8 : Q)*(1/48) = 3/128 ∧
    (3/256 : Q)*(25/24) < 1/64 ∧
    (1+7/12 : Q)*(25/24) < 4 ∧
    1-(4/5 : Q)-1/64 > 1/6 := by decide +kernel

theorem bulk_ratio (r a : Nat) (hr : 2 ≤ r) (ha : 48*r*r ≤ a) :
    24*(2*(r-1))*r ≤ a-r+1 ∧ 24*(2*(r-1))*(r-1) ≤ a-r+2 := by
  have h : (r-1)*r + r = r*r := by
    have h1 : r - 1 + 1 = r := by omega
    calc
      (r-1)*r + r = (r-1+1)*r := by simp [Nat.add_mul]
      _ = r*r := by rw [h1]
  have h2 : (r-1)*(r-1) ≤ (r-1)*r := Nat.mul_le_mul_left _ (by omega)
  have h3 : 48*((r-1)*r) + 48*r = 48*(r*r) := by rw [← Nat.mul_add, h]
  have h4 : 48*((r-1)*(r-1)) ≤ 48*((r-1)*r) := Nat.mul_le_mul_left 48 h2
  simp only [Nat.mul_assoc] at *
  omega

theorem high_block_margin (r a : Nat) (hr : 2 ≤ r) (ha : 48*r*r ≤ a) :
    47*r*r + r*r ≤ a := by
  have h : 47*r*r + r*r = 48*r*r := by simp only [Nat.mul_assoc]; omega
  omega

theorem schur_margin (r : Nat) (hr : 2 ≤ r) : 24*(r-1) < 47*r*r := by
  have h : r ≤ r*r := by
    calc
      r = r*1 := by simp
      _ ≤ r*r := Nat.mul_le_mul_left _ (by omega)
  have h1 : 47*r ≤ 47*(r*r) := Nat.mul_le_mul_left _ h
  simp only [Nat.mul_assoc] at *
  omega

#print axioms series_boundary
#print axioms norm_constants
#print axioms bulk_ratio
#print axioms high_block_margin
#print axioms schur_margin
end BallotJohnson74
