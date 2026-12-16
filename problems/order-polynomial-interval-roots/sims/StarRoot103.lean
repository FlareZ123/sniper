import Lean
open Lean.Grind Std
namespace StarRoot103

-- The exact fourth-power sum, scaled by 30; integer recurrence.
def sum4 : Nat → Int
  | 0 => 0
  | n+1 => sum4 n + (Int.ofNat (n+1))^4

def scaled {R : Type} [Ring R] (x : R) : R :=
  6*x^5 + 15*x^4 + 10*x^3 - x

def factor {R : Type} [Ring R] (x : R) : R :=
  x*(x+1)*(2*x+1)*(3*x*x+3*x-1)

theorem factorization {R : Type} [CommRing R] (x : R) :
    scaled x = factor x := by
  unfold scaled factor
  grind

theorem sum4_correct (n : Nat) : 30 * sum4 n = scaled (Int.ofNat n) := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [sum4, scaled] at *
    have hc : Int.ofNat (n+1) = Int.ofNat n + 1 := rfl
    rw [hc]
    grind

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def q (x : R) : R := 3*x*x+3*x-1

theorem positive_prefactor (x : R) (hx : 0 < x) :
    0 < x*(x+1)*(2*x+1) := by
  have h1 : 0 < x+1 := by grind
  have h2 : 0 < 2*x+1 := by grind
  have h3 : 0 < x*(x+1) := OrderedRing.mul_pos hx h1
  exact OrderedRing.mul_pos h3 h2

theorem positive_zero_iff (x : R) (hx : 0 < x) :
    scaled x = 0 ↔ q x = 0 := by
  rw [factorization]
  unfold factor q
  have hp := positive_prefactor x hx
  constructor
  · intro h
    by_cases hn : 3*x*x+3*x-1 = 0
    · exact hn
    · have hl : 3*x*x+3*x-1 < 0 ∨ 0 < 3*x*x+3*x-1 := by grind
      rcases hl with hneg | hpos
      · have hlt : x*(x+1)*(2*x+1)*(3*x*x+3*x-1) < 0 := by
          have hm := OrderedRing.mul_lt_mul_of_pos_left hneg hp
          simpa [Semiring.mul_zero] using hm
        grind
      · have hlt := OrderedRing.mul_pos hp hpos
        grind
  · intro h
    simp [h, Semiring.mul_zero]

theorem q_strict (a b : R) (ha : 0 ≤ a) (hab : a < b) : q a < q b := by
  have hsum : 0 < a+b+1 := by grind
  have hdiff : 0 < b-a := by grind
  have hmul := OrderedRing.mul_pos hdiff hsum
  unfold q
  grind

theorem unique_positive_zero (x y : R) (hx : 0 < x) (hy : 0 < y)
    (h1 : scaled x = 0) (h2 : scaled y = 0) : x = y := by
  have hx' := (positive_zero_iff x hx).mp h1
  have hy' := (positive_zero_iff y hy).mp h2
  by_cases h : x = y
  · exact h
  · have hxy : x < y ∨ y < x := by grind
    rcases hxy with hxy | hxy
    · have := q_strict x y (by grind) hxy
      grind
    · have := q_strict y x (by grind) hxy
      grind

-- Divisibility by x-r is exact and the cofactor is positive at r.
def cofactor (x r : R) : R := x*(x+1)*(2*x+1)*(3*(x+r+1))

theorem factor_at_root (x r : R) (hr : scaled r = 0) (hpos : 0 < r) :
    scaled x = (x-r) * cofactor x r := by
  have hq := (positive_zero_iff r hpos).mp hr
  unfold q at hq
  rw [factorization]
  unfold factor cofactor
  grind

theorem simple_root (r : R) (hr : 0 < r) : 0 < cofactor r r := by
  have h1 := positive_prefactor r hr
  have h2 : 0 < 3*(r+r+1) := by grind
  exact OrderedRing.mul_pos h1 h2

theorem multiplicity_factor (x r : R) (hr : scaled r = 0) (hpos : 0 < r) (k : Nat) :
    scaled x ^ k = (x-r)^k * (cofactor x r)^k := by
  rw [factor_at_root x r hr hpos]
  induction k with
  | zero => simp [Semiring.pow_zero, Semiring.one_mul]
  | succ k ih =>
    simp only [Semiring.pow_succ] at *
    grind

theorem positive_power (x : R) (hx : 0 < x) (k : Nat) : 0 < x^k := by
  induction k with
  | zero => simpa [Semiring.pow_zero] using (OrderedRing.zero_lt_one (R := R))
  | succ k ih =>
    rw [Semiring.pow_succ]
    exact OrderedRing.mul_pos ih hx

theorem nonzero_cofactor_power (r : R) (hr : 0 < r) (k : Nat) :
    (cofactor r r)^k ≠ 0 := by
  have h := positive_power (cofactor r r) (simple_root r hr) k
  grind

end Ordered

section Exists
variable {R : Type} [Field R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem root_exists_of_sqrt (s : R) (hs : 0 ≤ s) (hss : s*s = 21) :
    ∃ r : R, 0 < r ∧ r < 1 ∧ scaled r = 0 := by
  have hs3 : 3 < s := by
    by_cases h : 3 < s
    · exact h
    · have h1 : 0 ≤ 3-s := by grind
      have h2 : 0 ≤ 3+s := by grind
      have hp := OrderedRing.mul_nonneg h1 h2
      grind
  have hs9 : s < 9 := by
    by_cases h : s < 9
    · exact h
    · have h1 : 0 ≤ s-9 := by grind
      have h2 : 0 ≤ s+9 := by grind
      have hp := OrderedRing.mul_nonneg h1 h2
      grind
  let r := (s-3)/6
  have hr6 : 6*r = s-3 := by
    dsimp [r]
    grind
  have hr : 0 < r := by grind
  have hr1 : r < 1 := by grind
  have hq : q r = 0 := by
    unfold q
    have he := congrArg (fun x : R => x*x) hr6
    grind
  exact ⟨r, hr, hr1, (positive_zero_iff r hr).mpr hq⟩

end Exists
end StarRoot103

#print axioms StarRoot103.factorization
#print axioms StarRoot103.sum4_correct
#print axioms StarRoot103.positive_zero_iff
#print axioms StarRoot103.q_strict
#print axioms StarRoot103.unique_positive_zero
#print axioms StarRoot103.factor_at_root
#print axioms StarRoot103.simple_root
#print axioms StarRoot103.multiplicity_factor
#print axioms StarRoot103.nonzero_cofactor_power
#print axioms StarRoot103.root_exists_of_sqrt
