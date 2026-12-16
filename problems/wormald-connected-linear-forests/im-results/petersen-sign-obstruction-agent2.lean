import Std

-- Outer cycle: 0-1-2-3-4-0.
-- Inner star cycle: 0-2-4-1-3-0.
-- Spokes have opposite signs, so inner signs are complements of b0,...,b4.
-- Complementation preserves equality; these are the ten no-monochromatic-triple constraints.
abbrev notSame3 (a b c : Bool) : Prop := ¬ (a = b ∧ b = c)

abbrev petersenNoTripleBits (b0 b1 b2 b3 b4 : Bool) : Prop :=
  notSame3 b0 b1 b2 ∧ notSame3 b1 b2 b3 ∧
  notSame3 b2 b3 b4 ∧ notSame3 b3 b4 b0 ∧
  notSame3 b4 b0 b1 ∧
  notSame3 b0 b2 b4 ∧ notSame3 b2 b4 b1 ∧
  notSame3 b4 b1 b3 ∧ notSame3 b1 b3 b0 ∧
  notSame3 b3 b0 b2

theorem petersen_spoke_sign_obstruction (b0 b1 b2 b3 b4 : Bool) :
    ¬ petersenNoTripleBits b0 b1 b2 b3 b4 := by
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> decide

-- Closed-path-count coordinates (E2,E3,E4,E5).
structure CountVec where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def vsub (x y : CountVec) : CountVec :=
  ⟨x.a - y.a, x.b - y.b, x.c - y.c, x.d - y.d⟩

def vscale (n : Int) (x : CountVec) : CountVec :=
  ⟨n * x.a, n * x.b, n * x.c, n * x.d⟩

def E2 : CountVec := ⟨1, 0, 0, 0⟩
def E3 : CountVec := ⟨0, 1, 0, 0⟩
def P1 : CountVec := vsub E3 E2
def P2 : CountVec := E2
def P3 : CountVec := E3
def P4 : CountVec := vsub (vscale 2 E3) E2

theorem bare_run_length_one_baseline : P2 = P2 := by rfl
theorem bare_run_length_two_baseline : vsub P3 P1 = P2 := by decide
theorem bare_run_length_three_baseline : vsub P4 (vscale 2 P1) = P2 := by decide
