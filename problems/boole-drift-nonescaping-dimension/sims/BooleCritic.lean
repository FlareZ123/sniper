import Std

namespace BooleCritic

def H : Nat → Rat
  | 0 => 0
  | n+1 => H n + 1 / (n+1 : Nat)

def U : Nat → Rat
  | 0 => 0
  | n+1 => U n + 1 / (1 + 2 * ((n+1 : Nat) : Rat)^2)

def L (n : Nat) : Rat :=
  ((2 * (n : Rat) - H n) / (2 * (n : Rat) + H n)) *
    ((2 * (n : Rat)^2) / (1 + 2 * (n : Rat)^2))

theorem finiteMargin (n : Nat) (hn : 1 ≤ n) (hm : n ≤ 6) :
    (1/40 : Rat) < L n - U (n-1) := by
  have h : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
  rcases h with h | h | h | h | h | h <;> subst n <;> simp [H, U, L] <;> grind

theorem harmonicSeven : H 7 = (363/140 : Rat) := by simp [H] <;> grind

theorem tailMargin : (1/40 : Rat) < L 7 - (U 4 + 1/8) := by simp [H, U, L] <;> grind

-- The exact identity behind inverse differentiation of the scaled run.
-- w = previous + 1 + B/w, or w*w = previous*w+w+B.
-- The first step has previous=-B*t.
theorem firstStepSign (B t w : Rat) (hB : 0 < B) (hw : 1 ≤ w)
    (he : w*w = w - B*t*w + B) : 0 ≤ 1 - t*w := by
  have ha : 0 ≤ w*(w-1) := Rat.mul_nonneg (by grind) (by grind)
  have hb : B*(1-t*w) = w*(w-1) := by grind
  have hc : B * 0 ≤ B * (1-t*w) := by simpa [hb] using ha
  exact Rat.le_of_mul_le_mul_left hc hB

-- The positive root of the first scaled step lies at or above 1.
theorem firstStepAtLeastOne (B t w : Rat) (hB : 0 < B) (ht : t ≤ 1)
    (hw : 0 < w) (he : w*w = w - B*t*w + B) : 1 ≤ w := by
  by_cases h : 1 ≤ w
  · exact h
  · have hw1 : w < 1 := by grind
    have ht1 : t*w ≤ 1*w := Rat.mul_le_mul_of_nonneg_right ht (by grind)
    have hpos : 0 < B*(1-t*w) := Rat.mul_pos hB (by grind)
    have hneg : w*(w-1) < w*0 := Rat.mul_lt_mul_of_pos_left (by grind) hw
    have heq : B*(1-t*w) = w*(w-1) := by grind
    grind

-- The weighted error induction for v'_j = q_j(1+v'_(j-1)).
theorem recurrenceLoss (v q n E : Rat) (hq : 0 ≤ q) (hq1 : q ≤ 1)
    (hE : 0 ≤ E) (hv : n-E ≤ v) :
    n+1-(E+(n+1)*(1-q)) ≤ q*(1+v) := by
  have h : q*(1+(n-E)) ≤ q*(1+v) := Rat.mul_le_mul_of_nonneg_left (by grind) hq
  have hE' : q*E ≤ 1*E := Rat.mul_le_mul_of_nonneg_right hq1 hE
  grind

-- Cross-multiplied monotonicity of the first lower-bound factor.
theorem ratioMonotone (x y : Rat) (h : x ≤ y) :
    (2-y)*(2+x) ≤ (2-x)*(2+y) := by grind

-- Telescoping comparison for the infinite upper tail, with positive n.
-- 1/(2(n+1)^2) <= 1/(2n)-1/(2(n+1)) after clearing denominators.
theorem tailTelescopes (n : Rat) (hn : 0 ≤ n) :
    n*(n+1) ≤ (n+1)^2 := by grind

#print axioms finiteMargin
#print axioms harmonicSeven
#print axioms tailMargin
#print axioms firstStepSign
#print axioms firstStepAtLeastOne
#print axioms recurrenceLoss
#print axioms ratioMonotone
#print axioms tailTelescopes
end BooleCritic
