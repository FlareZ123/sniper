import Std

namespace Agent107

-- The coefficient comparison in a constant last-root section gives this
-- recurrence. This algebraic consequence is independent of the analytic
-- or Hilbertian avoidance argument.
theorem recurrence_zero (g : Nat -> Int) (d w : Int)
    (hw : w ≠ 0) (h0 : g 0 = 0)
    (h : forall k, g (k+1) * w = d * g k) : forall k, g k = 0 := by
  intro k
  induction k with
  | zero => exact h0
  | succ k ih =>
    have he := h k
    rw [ih, Int.mul_zero] at he
    exact (Int.mul_eq_zero.mp he).resolve_right hw

theorem recurrence_power (g : Nat -> Int) (d w : Int)
    (h : forall k, g (k+1) * w = d * g k) :
    forall k, g k * w^k = g 0 * d^k := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    calc
      g (k+1) * w^(k+1) = (g (k+1) * w) * w^k := by
        rw [Int.pow_succ]; grind
      _ = (d * g k) * w^k := by rw [h k]
      _ = d * (g k * w^k) := by rw [Int.mul_assoc]
      _ = d * (g 0 * d^k) := by rw [ih]
      _ = g 0 * d^(k+1) := by
        rw [Int.pow_succ]; grind

-- Finite prefixes are what arise from actual polynomial degrees.
theorem prefix_power (g : Nat -> Int) (d w : Int) (n : Nat)
    (h : ∀ k, k < n → g (k+1) * w = d * g k) :
    ∀ k, k ≤ n → g k * w^k = g 0 * d^k := by
  intro k
  induction k with
  | zero => intro _; simp
  | succ k ih =>
    intro hk
    have hi := ih (by omega)
    have he := h k (by omega)
    calc
      g (k+1) * w^(k+1) = (g (k+1) * w) * w^k := by
        rw [Int.pow_succ]; grind
      _ = (d * g k) * w^k := by rw [he]
      _ = d * (g k * w^k) := by rw [Int.mul_assoc]
      _ = d * (g 0 * d^k) := by rw [hi]
      _ = g 0 * d^(k+1) := by
        rw [Int.pow_succ]; grind

-- The symmetric multiaffine quadratic section A*x*y+B*(x+y)+C
-- gives a Mobius involution when AC-B^2 ≠ 0.  Clearing denominators
-- leaves this identity.  No real/complex root or algebraic geometry
-- claim is formalized here.
theorem involution_numerator (a b c x : Int) :
    - (b * (- (b*x+c)) + c * (a*x+b)) = (b*b-a*c)*x := by
  grind

theorem involution_denominator (a b c x : Int) :
    a * (- (b*x+c)) + b * (a*x+b) = b*b-a*c := by
  grind

-- A permutation-invariant variable-block partition under S_n is either
-- discrete or indiscrete. We express precisely the required two-point
-- transitivity; all n, including n <= 1, are covered.
theorem symmetric_blocks {A : Type} (R : A -> A -> Prop)
    (hrefl : forall x, R x x)
    (hsym : forall a b c d, a ≠ b -> c ≠ d -> (R a b <-> R c d)) :
    (forall x y, R x y) \/ (forall x y, R x y -> x = y) := by
  classical
  by_cases h : Exists fun x => Exists fun y => x ≠ y /\ R x y
  · left
    obtain ⟨x,y,hne,hr⟩ := h
    intro a b
    by_cases hab : a = b
    · subst b; exact hrefl a
    · exact (hsym x y a b hne hab).mp hr
  · right
    intro a b hr
    by_cases hab : a = b
    · exact hab
    · exact False.elim (h ⟨a,b,hab,hr⟩)

#print axioms recurrence_zero
#print axioms recurrence_power
#print axioms prefix_power
#print axioms involution_numerator
#print axioms involution_denominator
#print axioms symmetric_blocks
end Agent107
