import Std
import Lean

/-! Agent 70: exact arithmetic underpinning uniform-matroid tail bounds.
Analytic logarithmic derivative and inclusion-exclusion bridges in manuscript. -/
set_option warningAsError true
namespace UniformTail70

theorem square_growth (n : Nat) : (n+2)^2 ≤ 4*16^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    have h : n+1+2 ≤ 2*(n+2) := by omega
    have hs := Nat.mul_le_mul h h
    have hh := Nat.mul_le_mul_left 4 ih
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at ih ⊢ hh
    grind

theorem four_square_power (n : Nat) : 4*(n+2)^2 ≤ 16^(n+1) := by
  rw [Nat.pow_succ]
  have h := Nat.mul_le_mul_left 4 (square_growth n)
  grind

theorem outer_dimension (h d : Nat) (hh : 2 ≤ h) (hd : 16*h*h ≤ d) :
    10*h ≤ d ∧ 8*h ≤ d ∧ 8*h*h ≤ d := by
  have ha : 16*h*2 ≤ 16*h*h := Nat.mul_le_mul_left (16*h) hh
  have hb : 8*h*h ≤ 16*h*h := Nat.mul_le_mul_right h (by omega)
  omega

theorem small_tail_ratio (h d : Nat) (hh : 2 ≤ h) (hd : 16*h*h ≤ d) :
    16*h*h*d ≤ (d+h-2)*(d+h-1) := by
  have ha : d ≤ d+h-2 := by omega
  have hb : d ≤ d+h-1 := by omega
  exact Nat.le_trans (Nat.mul_le_mul_right d hd) (Nat.mul_le_mul ha hb)

theorem geometric_error (a b : Nat) (h : 4*a ≤ b) : 6*a ≤ 2*(b-a) := by omega

theorem derivative7_endpoint : (-1050 : Int) - 350 + 210 + 350 + 450 + 525 = 135 := by decide
theorem derivative6_endpoint : (-210 : Int) - 84 + 60 + 105 + 140 = 11 := by decide
theorem corank6_first_step : (7 : Nat)*243 > 26*64 := by decide

def rise (q : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rise q n * (q+n+1)

theorem rise_append (q m k : Nat) : rise q (m+k) = rise q m * rise (q+m) k := by
  induction k with
  | zero => simp [rise]
  | succ k ih =>
    rw [Nat.add_succ, rise, rise, ih]
    grind

theorem telescope (q m k : Nat) : rise q m * rise (q+m) k = rise q k * rise (q+k) m := by
  rw [← rise_append, ← rise_append, Nat.add_comm m k]

theorem rise_upper (q k p : Nat) (h : q+k ≤ p) : rise q k ≤ p^k := by
  induction k with
  | zero => simp [rise]
  | succ k ih =>
    rw [rise, Nat.pow_succ]
    exact Nat.mul_le_mul (ih (by omega)) (by omega)

theorem rise_lower (q k d : Nat) (h : d ≤ q+1) : d^k ≤ rise q k := by
  induction k with
  | zero => simp [rise]
  | succ k ih =>
    rw [rise, Nat.pow_succ]
    exact Nat.mul_le_mul ih (by omega)

#print axioms telescope
#print axioms rise_upper
#print axioms rise_lower
#print axioms square_growth
#print axioms four_square_power
#print axioms outer_dimension
#print axioms small_tail_ratio
#print axioms geometric_error
#print axioms derivative7_endpoint
#print axioms derivative6_endpoint
#print axioms corank6_first_step
end UniformTail70
