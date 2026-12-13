import Std
namespace Hutchinson126
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def p (a b : Rat) (n : Nat) : Rat := a^(n/2)*b^((n-1)/2)

def term (a b x : Rat) : Nat → Rat
 | 0 => 1
 | n+1 => term a b x n * (-x)/(p a b (n+1))

def value (a b x : Rat) (n : Nat) : Rat := ((List.range (n+1)).map (term a b x)).foldl (· + ·) 0

theorem exact_below_old_alpha :
  (3:Rat) < 1617/500 ∧ (1617:Rat)/500 < 32341/10000 ∧
  ((1617:Rat)/500-1)^2 < 5 ∧
  (1:Rat) < 58/25 ∧ (58:Rat)/25 < 1617/500 ∧
  value (1617/500) (32341/10000) (58/25) 6 < 0 := by decide +kernel
#print axioms exact_below_old_alpha

theorem exact_above_old_beta :
  (3:Rat) < 33/10 ∧ (33:Rat)/10 < 433/125 ∧ (33:Rat)/10 < 4 ∧
  (433:Rat)/125 > 8/((33/10)*(4-33/10)) ∧
  (1:Rat) < 23/10 ∧ 23/10 < 33/10 ∧
  value (33/10) (433/125) (23/10) 6 < 0 := by decide +kernel
#print axioms exact_above_old_beta

theorem exact_fourth_at_old_beta :
  (1:Rat) - 2 + 4/4 = 0 ∧
  (1:Rat)/128 > 0 ∧ (1:Rat)/128 / (1/2) = 1/64 ∧
  (1:Rat)/64 * (1/2)^2 = 1/256 := by decide +kernel
#print axioms exact_fourth_at_old_beta

theorem compensation (A B : Rat) (hA : 3 ≤ A) (hB : A ≤ B) :
  (A*A-1)*(B*B*B-1)>1 := by
  have hA0 : 0 ≤ A := by grind
  have hB0 : 0 ≤ B := by grind
  have hB3 : 3 ≤ B := by grind
  have hAA : 9 ≤ A*A := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hA hA0
    have h2 := Rat.mul_le_mul_of_nonneg_left hA (by decide : (0:Rat) ≤ 3)
    grind
  have hBB : 9 ≤ B*B := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hB3 hB0
    have h2 := Rat.mul_le_mul_of_nonneg_left hB3 (by decide : (0:Rat) ≤ 3)
    grind
  have hBBB : 27 ≤ B*B*B := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hBB hB0
    have h2 := Rat.mul_le_mul_of_nonneg_left hB3 (by decide : (0:Rat) ≤ 9)
    grind
  have h1 : 8 ≤ A*A-1 := by grind
  have h2 : 26 ≤ B*B*B-1 := by grind
  have h3 : 0 ≤ B*B*B-1 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 h3
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 (by decide : (0:Rat) ≤ 8)
  grind
#print axioms compensation
end Hutchinson126
