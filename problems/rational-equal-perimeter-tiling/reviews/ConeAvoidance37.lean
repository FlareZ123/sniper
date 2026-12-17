import Std

/-! Independent check of the comparable-word exponent argument in the
rational cone manuscript. Counts A,B include the earlier cut but exclude
the later cut. True denotes R, false denotes L. All variable factors are
positive; no numerical sampling or bounded word enumeration is involved.
Real limits and the geometry are separate analytic proof obligations. -/
namespace ConeAvoidance37

def expL (i j : Bool) (A : Nat) : Int :=
  2 * (A : Int) + (if j then 0 else 1) - (if i then 0 else 1)

def expR (i j : Bool) (B : Nat) : Int :=
  2 * (B : Int) + (if j then 1 else 0) - (if i then 1 else 0)

/-- The earlier endpoint occurs at least once in the between-cut segment.
All exponents are nonnegative and total degree is positive. The only
constant-in-R case is repeated L cuts with no R cut in that segment. -/
theorem exponent_partition (i j : Bool) (A B : Nat)
    (hA : i = false → 0 < A) (hB : i = true → 0 < B) :
    0 ≤ expL i j A ∧ 0 ≤ expR i j B ∧
    0 < expL i j A + expR i j B ∧
    (expR i j B = 0 ↔ i = false ∧ j = false ∧ B = 0) := by
  cases i <;> cases j <;> simp [expL, expR] at * <;> omega

/-- Strict monotonicity of a positive integer power on positive rationals. -/
theorem positive_power_strict (x y : Rat) (h0 : 0 < x) (hxy : x < y)
    (n : Nat) (hn : 0 < n) : x^n < y^n := by
  have hy : 0 < y := by grind
  induction n with
  | zero => omega
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    have hxk : 0 < x^k := Rat.pow_pos h0
    have hyk : 0 < y^k := Rat.pow_pos hy
    have ha := Rat.mul_lt_mul_of_pos_left hxy hxk
    by_cases hk : k=0
    · subst k
      simpa using hxy
    · have hb := Rat.mul_lt_mul_of_pos_right (ih (by omega)) hy
      grind

/-- Two distinct positive R factors cannot both give ratio one when the
R exponent is positive. The fixed L factor need not vary. -/
theorem variable_monomial_nonidentity (r x y : Rat) (a b : Nat)
    (hr : 0 < r) (hx : 0 < x) (hxy : x < y) (hb : 0 < b) :
    r^a*x^b < r^a*y^b := by
  exact Rat.mul_lt_mul_of_pos_left (positive_power_strict x y hx hxy b hb) (Rat.pow_pos hr)

theorem one_pow (a : Nat) : (1:Rat)^a=1 := by
  induction a with
  | zero => simp
  | succ k ih => rw [Rat.pow_succ, ih]; simp

/-- For the fixed-only branch, a nonunit inherited factor raised to any
positive exponent is not one. -/
theorem fixed_monomial_nonidentity (r : Rat) (a : Nat)
    (hr : 0 < r) (h1 : r ≠ 1) (ha : 0 < a) : r^a ≠ 1 := by
  intro he
  by_cases h : r < 1
  · have hh := positive_power_strict r 1 hr h a ha
    have hone : (1:Rat)^a=1 := one_pow a
    grind
  · have hlt : 1 < r := by grind
    have hh := positive_power_strict 1 r (by decide) hlt a ha
    have hone : (1:Rat)^a=1 := one_pow a
    grind

/-- Every admissible pair of distinct comparable cuts excludes an
identity for the squared limiting ratio. Inputs x<y can be any two values
of the varying positive R factor in its open interval. -/
theorem comparable_nonidentity (i j : Bool) (A B : Nat) (r x y : Rat)
    (hA : i=false → 0<A) (hB : i=true → 0<B)
    (hr : 0<r) (hr1 : r≠1) (hx : 0<x) (hxy : x<y) :
    let a := (expL i j A).toNat
    let b := (expR i j B).toNat
    ¬ (r^a*x^b=1 ∧ r^a*y^b=1) := by
  dsimp
  obtain ⟨hl, hR, hsum, hcase⟩ := exponent_partition i j A B hA hB
  by_cases hzero : expR i j B=0
  · have hpos : 0 < (expL i j A).toNat := by omega
    have hn := fixed_monomial_nonidentity r (expL i j A).toNat hr hr1 hpos
    simp [hzero, Rat.pow_zero, hn]
  · have hpos : 0 < (expR i j B).toNat := by omega
    have hn := variable_monomial_nonidentity r x y (expL i j A).toNat (expR i j B).toNat hr hx hxy hpos
    intro h
    grind

end ConeAvoidance37
#print axioms ConeAvoidance37.exponent_partition
#print axioms ConeAvoidance37.positive_power_strict
#print axioms ConeAvoidance37.variable_monomial_nonidentity
#print axioms ConeAvoidance37.fixed_monomial_nonidentity
#print axioms ConeAvoidance37.comparable_nonidentity
