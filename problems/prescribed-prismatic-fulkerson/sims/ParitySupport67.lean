import Std

namespace ParitySupport67

/-- Sum over possible nonzero clockwise separations of the two extremal red pairs. -/
def moments : Nat → Nat × Nat
  | 0 => (0, 0)
  | n+1 => let (s,q) := moments n; (s+n+1,q+(n+1)*(n+1))

theorem moments_first (n : Nat) : 2*(moments n).1 = n*(n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [moments]
    grind

theorem moments_second (n : Nat) : 6*(moments n).2 = n*(n+1)*(2*n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [moments]
    grind

/-- Sum of s(k-s), 1 <= s <= k-1, without division. -/
def crossSum (k : Nat) : Nat := k*(moments (k-1)).1 - (moments (k-1)).2

theorem sum_bound (n : Nat) : (moments n).2 ≤ (n+1)*(moments n).1 := by
  induction n with
  | zero => simp [moments]
  | succ n ih =>
    simp [moments]
    grind

theorem crossSum_formula (n : Nat) : 6*crossSum (n+1) = n*(n+1)*(n+2) := by
  unfold crossSum
  simp only [Nat.add_sub_cancel]
  have h := sum_bound n
  have h1 := moments_first n
  have h2 := moments_second n
  rw [Nat.mul_sub_left_distrib]
  have he : 6*((n+1)*(moments n).1) = 3*(n+1)*(2*(moments n).1) := by grind
  rw [he, h1, h2]
  have hp : 3*(n+1)*(n*(n+1)) = n*(n+1)*(2*n+1)+n*(n+1)*(n+2) := by grind
  rw [hp]
  omega

/-- Polynomial identity used in the average conditional probability. -/
theorem average_numerator (n : Nat) : 3*(2*crossSum (n+1)) = (n+1)*n*(n+2) := by
  have h := crossSum_formula n
  grind

#print axioms moments_first
#print axioms moments_second
#print axioms sum_bound
#print axioms crossSum_formula
#print axioms average_numerator
end ParitySupport67
