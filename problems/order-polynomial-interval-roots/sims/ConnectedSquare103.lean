import Lean
open Lean.Grind Std
namespace ConnectedSquare103

-- Algebra behind the connected square construction, for any sequence over a commutative ring.
def sqAccum {R : Type} [Ring R] (F : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => sqAccum F n + (F (n+1)-F n)*(F (n+1)+F n)

theorem square_telescope {R : Type} [CommRing R] (F : Nat → R) (h0 : F 0 = 0) (n : Nat) :
    sqAccum F n = F n ^ 2 := by
  induction n with
  | zero => simp [sqAccum,h0,Semiring.pow_succ,Semiring.pow_zero,Semiring.mul_zero]
  | succ n ih =>
    simp only [sqAccum,ih]
    grind

-- Sixth-power sum and its discrete antiderivative, scaled to have integer coefficients.
def sum6 : Nat → Int
  | 0 => 0
  | n+1 => sum6 n + (Int.ofNat (n+1))^6

def twiceSum6 : Nat → Int
  | 0 => 0
  | n+1 => twiceSum6 n + sum6 (n+1)

def p6 {R : Type} [Ring R] (x : R) : R :=
  6*x^7+21*x^6+21*x^5-7*x^3+x

def f6 {R : Type} [Ring R] (x : R) : R :=
  x*(x+1)^2*(x+2)*(x*x+2*x-1)*(3*x*x+6*x-2)

theorem p6_difference {R : Type} [CommRing R] (x : R) :
    p6 (x+1) - p6 x = 42*(x+1)^6 := by
  unfold p6
  grind

theorem f6_difference {R : Type} [CommRing R] (x : R) :
    f6 (x+1) - f6 x = 4*p6 (x+1) := by
  unfold f6 p6
  grind

theorem sum6_correct (n : Nat) : 42*sum6 n = p6 (Int.ofNat n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [sum6]
    have hc : Int.ofNat (n+1) = Int.ofNat n + 1 := rfl
    rw [hc]
    have hd := p6_difference (Int.ofNat n)
    grind

theorem twiceSum6_correct (n : Nat) : 168*twiceSum6 n = f6 (Int.ofNat n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [twiceSum6]
    have hc : Int.ofNat (n+1) = Int.ofNat n + 1 := rfl
    rw [hc]
    have hs := sum6_correct (n+1)
    rw [hc] at hs
    have hd := f6_difference (Int.ofNat n)
    grind

section Ordered
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def q1 (x : R) : R := x*x+2*x-1
def q2 (x : R) : R := 3*x*x+6*x-2

theorem f6_zero_iff (x : R) (hx : 0 < x) : f6 x = 0 ↔ q1 x = 0 ∨ q2 x = 0 := by
  have h1 : 0 < x+1 := by grind
  have h2 : 0 < x+2 := by grind
  have h11 := OrderedRing.mul_pos h1 h1
  have hp := OrderedRing.mul_pos (OrderedRing.mul_pos hx h11) h2
  unfold f6 q1 q2
  have hpow : (x+1)^2 = (x+1)*(x+1) := by grind
  rw [hpow]
  constructor
  · intro h
    rcases Field.of_mul_eq_zero h with h | h
    · rcases Field.of_mul_eq_zero h with h | h
      · grind
      · exact Or.inl h
    · exact Or.inr h
  · intro h
    rcases h with h | h <;> simp [h,Semiring.mul_zero,Semiring.zero_mul]

theorem q1_strict (a b : R) (ha : 0 ≤ a) (hab : a < b) : q1 a < q1 b := by
  have hp : 0 < b-a := by grind
  have hq : 0 < a+b+2 := by grind
  have h := OrderedRing.mul_pos hp hq
  unfold q1
  grind

theorem q2_strict (a b : R) (ha : 0 ≤ a) (hab : a < b) : q2 a < q2 b := by
  have h := q1_strict a b ha hab
  unfold q1 q2 at *
  grind

theorem disjoint_roots (x : R) (h1 : q1 x = 0) : q2 x ≠ 0 := by
  unfold q1 q2 at *
  grind

theorem root_factor1 (x r : R) (hr : q1 r = 0) :
    f6 x = (x-r)*(x*(x+1)^2*(x+2)*(x+r+2)*q2 x) := by
  unfold f6 q1 q2 at *
  grind

theorem root_factor2 (x r : R) (hr : q2 r = 0) :
    f6 x = (x-r)*(x*(x+1)^2*(x+2)*q1 x*(3*(x+r+2))) := by
  unfold f6 q1 q2 at *
  grind

theorem simple1 (r : R) (hr : q1 r = 0) (hp : 0 < r) :
    r*(r+1)^2*(r+2)*(r+r+2)*q2 r ≠ 0 := by
  have h1 : 0 < r+1 := by grind
  have h2 : 0 < r+2 := by grind
  have h3 : 0 < r+r+2 := by grind
  have h4 : 0 < q2 r := by unfold q1 q2 at *; grind
  have hh : (r+1)^2 = (r+1)*(r+1) := by grind
  rw [hh]
  have := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos hp (OrderedRing.mul_pos h1 h1)) h2) h3) h4
  grind

theorem simple2 (r : R) (hr : q2 r = 0) (hp : 0 < r) :
    r*(r+1)^2*(r+2)*q1 r*(3*(r+r+2)) ≠ 0 := by
  have h1 : 0 < r+1 := by grind
  have h2 : 0 < r+2 := by grind
  have h3 : 0 < 3*(r+r+2) := by grind
  have h4 : q1 r < 0 := by unfold q1 q2 at *; grind
  have hh : (r+1)^2 = (r+1)*(r+1) := by grind
  rw [hh]
  have h5 := OrderedRing.mul_pos (OrderedRing.mul_pos hp (OrderedRing.mul_pos h1 h1)) h2
  have h6 := OrderedRing.mul_lt_mul_of_pos_left h4 h5
  have h7 : r*((r+1)*(r+1))*(r+2)*q1 r < 0 := by simpa [Semiring.mul_zero] using h6
  have h8 := OrderedRing.mul_lt_mul_of_pos_right h7 h3
  simp [Semiring.zero_mul] at h8
  grind

-- Positive square roots of 2 and 5/3 supply the two positive roots in the real field.
theorem q1_root (s : R) (hs : 0 ≤ s) (hss : s*s = 2) :
    0 < s-1 ∧ s-1 < 1 ∧ q1 (s-1) = 0 := by
  have hs1 : 1 < s := by
    by_cases h : 1 < s
    · exact h
    · have h1 : 0 ≤ 1-s := by grind
      have h2 : 0 ≤ 1+s := by grind
      have := OrderedRing.mul_nonneg h1 h2
      grind
  have hs2 : s < 2 := by
    by_cases h : s < 2
    · exact h
    · have h1 : 0 ≤ s-2 := by grind
      have h2 : 0 ≤ s+2 := by grind
      have := OrderedRing.mul_nonneg h1 h2
      grind
  unfold q1
  grind

theorem q2_root (s : R) (hs : 0 ≤ s) (hss : 3*s*s = 5) :
    0 < s-1 ∧ s-1 < 1 ∧ q2 (s-1) = 0 := by
  have hs1 : 1 < s := by
    by_cases h : 1 < s
    · exact h
    · have h1 : 0 ≤ 1-s := by grind
      have h2 : 0 ≤ 1+s := by grind
      have := OrderedRing.mul_nonneg h1 h2
      grind
  have hs2 : s < 2 := by
    by_cases h : s < 2
    · exact h
    · have h1 : 0 ≤ s-2 := by grind
      have h2 : 0 ≤ s+2 := by grind
      have := OrderedRing.mul_nonneg h1 h2
      grind
  unfold q2
  grind

end Ordered
end ConnectedSquare103
#print axioms ConnectedSquare103.square_telescope
#print axioms ConnectedSquare103.p6_difference
#print axioms ConnectedSquare103.f6_difference
#print axioms ConnectedSquare103.sum6_correct
#print axioms ConnectedSquare103.twiceSum6_correct
#print axioms ConnectedSquare103.f6_zero_iff
#print axioms ConnectedSquare103.q1_strict
#print axioms ConnectedSquare103.q2_strict
#print axioms ConnectedSquare103.disjoint_roots
#print axioms ConnectedSquare103.root_factor1
#print axioms ConnectedSquare103.root_factor2
#print axioms ConnectedSquare103.simple1
#print axioms ConnectedSquare103.simple2
#print axioms ConnectedSquare103.q1_root
#print axioms ConnectedSquare103.q2_root
