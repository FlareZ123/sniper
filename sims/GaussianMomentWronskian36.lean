import Std

/-
  GaussianMomentWronskian36.lean

  Formal sublemmas for the width-sensitive Gaussian Wronskian note.
  The coefficient sequence uses exponential-derivative coefficients:
    e_(n+1) = a*e_n + 2*n*b*e_(n-1).
  This file does not formalize the analytic Wronskian or its Vandermonde
  column transformation.
-/

def vanishesBelow (f : Nat → Int) (k : Nat) : Prop :=
  ∀ n, n < k → f n = 0

/-- Coefficient action of D - (a + 2 b t) on exponential-derivative
    coefficient sequences. -/
def gaussianElim (a b : Int) (f : Nat → Int) (n : Nat) : Int :=
  f (n + 1) - a * f n -
    (if n = 0 then 0 else 2 * Int.ofNat n * b * f (n - 1))

/-- A first-order Gaussian annihilation operator lowers zero order by
    at most one. -/
theorem gaussianElim_drops_order {a b : Int} {f : Nat → Int} {k : Nat}
    (hk : 0 < k) (hf : vanishesBelow f k) :
    vanishesBelow (gaussianElim a b f) (k - 1) := by
  intro n hn
  have hn1 : n + 1 < k := by omega
  have hn0 : n < k := by omega
  by_cases hzero : n = 0
  · subst n
    simp [gaussianElim, hf 1 (by omega), hf 0 (by omega)]
  · have hprev : n - 1 < k := by omega
    simp [gaussianElim, hzero, hf (n + 1) hn1, hf n hn0, hf (n - 1) hprev]

/-- The same operator annihilates the coefficient sequence of
    exp(a*t + b*t^2), expressed by its derivative recurrence. -/
theorem gaussianElim_kills_exp {a b : Int} {e : Nat → Int}
    (hrec : ∀ n, e (n + 1) = a * e n +
      (if n = 0 then 0 else 2 * Int.ofNat n * b * e (n - 1))) :
    ∀ n, gaussianElim a b e n = 0 := by
  intro n
  rw [gaussianElim, hrec n]
  omega

/-- Each phase-difference contributes either a nonzero constant factor
    (equal quadratic coefficient) or a nonzero linear factor
    (different quadratic coefficient) to the leading-term recurrence. -/
def admissibleFactors : List (Int × Int) → Prop
  | [] => True
  | (a, b) :: xs => (a ≠ 0 ∨ b ≠ 0) ∧ admissibleFactors xs

/-- Degree and leading coefficient of the polynomial update
    P -> P' + (a + 2*b*t) P, tracked only at its leading term. -/
def leadingStep (d : Nat) (c a b : Int) : Nat × Int :=
  if b = 0 then (d, a * c) else (d + 1, 2 * b * c)

def leadingSummary : List (Int × Int) → Nat × Int
  | [] => (0, 1)
  | (a, b) :: xs =>
      let z := leadingSummary xs
      leadingStep z.1 z.2 a b

theorem leadingSummary_degree_le_length (xs : List (Int × Int)) :
    (leadingSummary xs).1 ≤ xs.length := by
  induction xs with
  | nil => simp [leadingSummary]
  | cons x xs ih =>
    rcases x with ⟨a, b⟩
    simp [leadingSummary, leadingStep]
    by_cases h : b = 0 <;> simp [h] <;> omega

theorem leadingSummary_coeff_ne_zero (xs : List (Int × Int))
    (hxs : admissibleFactors xs) : (leadingSummary xs).2 ≠ 0 := by
  induction xs with
  | nil => simp [leadingSummary]
  | cons x xs ih =>
    rcases x with ⟨a, b⟩
    simp [admissibleFactors] at hxs
    have htail := ih hxs.2
    by_cases hb : b = 0
    · simp only [leadingSummary, leadingStep, if_pos hb]
      exact Int.mul_ne_zero (hxs.1.resolve_right (by intro hne; exact hne hb)) htail
    · simp only [leadingSummary, leadingStep, if_neg hb]
      exact Int.mul_ne_zero (Int.mul_ne_zero (by decide) hb) htail
