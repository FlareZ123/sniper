import Std

namespace PathCorrelationCritic

-- Shifted counts: f 0 = F(-1), f (n+1) = F(n).
def f : Nat → Nat
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | n+3 => f (n+1) + f n

theorem f_pos : ∀ n, 0 < f n
  | 0 => by decide
  | 1 => by decide
  | 2 => by decide
  | n+3 => by
    change 0 < f (n+1) + f n
    have h := f_pos n
    omega

theorem count_difference (k : Nat) : f (k+5) = f (k+4) + f k := by
  have h1 : f (k+5) = f (k+3) + f (k+2) := rfl
  have h2 : f (k+4) = f (k+2) + f (k+1) := rfl
  have h3 : f (k+3) = f (k+1) + f k := rfl
  omega

theorem count_total (k : Nat) : f (k+7) = f (k+5) + f (k+4) := rfl

theorem bound6 : ∀ k, f (k+10) ≤ 6 * f (k+4)
  | 0 => by decide
  | 1 => by decide
  | 2 => by decide
  | k+3 => by
    have h1 := bound6 (k+1)
    have h2 := bound6 k
    change f ((k+1)+10) + f (k+10) ≤ 6 * (f ((k+1)+4) + f (k+4))
    omega

theorem bound8 : ∀ k, f (k+10) ≤ 8 * f (k+3)
  | 0 => by decide
  | 1 => by decide
  | 2 => by decide
  | k+3 => by
    have h1 := bound8 (k+1)
    have h2 := bound8 k
    change f ((k+1)+10) + f (k+10) ≤ 8 * (f ((k+1)+3) + f (k+3))
    omega

theorem uniform_gap49 : ∀ k, f (k+7) * f (k+7) ≤ 49 * (f (k+1) * f k)
  | 0 => by decide
  | 1 => by decide
  | 2 => by decide
  | k+3 => by
    have h := Nat.mul_le_mul (bound6 k) (bound8 k)
    change f (k+10) * f (k+10) ≤ 49 * (f (k+4) * f (k+3))
    calc
      f (k+10) * f (k+10) ≤ (6 * f (k+4)) * (8 * f (k+3)) := h
      _ = 48 * (f (k+4) * f (k+3)) := by
        calc
          (6 * f (k+4)) * (8 * f (k+3)) = (6*8) * (f (k+4) * f (k+3)) := by ac_rfl
          _ = 48 * (f (k+4) * f (k+3)) := rfl
      _ ≤ 49 * (f (k+4) * f (k+3)) := Nat.mul_le_mul_right _ (by decide)

-- If the joint inclusion count C is the same conditional on choosing either
-- member of the endpoint pair, the signed covariance numerator is negative
-- exactly when the first row total is larger.  All arithmetic is kernel-checked.
theorem covariance_count (A B C : Nat) (h : B < A) (hc : 0 < C) :
    (A+B)*C < A*(C+C) := by
  have h' := Nat.mul_lt_mul_of_pos_right h hc
  rw [Nat.add_mul, Nat.mul_add]
  omega

#print axioms f_pos
#print axioms count_difference
#print axioms count_total
#print axioms bound6
#print axioms bound8
#print axioms uniform_gap49
#print axioms covariance_count
end PathCorrelationCritic
