import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 4000

namespace CubicEvenGap79

-- Direct exact integer divisibility. Nat.pow evaluates by the kernel's
-- numeral operations; the largest exponent here is below 3000.
def residue (r m : Nat) : Nat := (99 * 2^(r - 2) - 6) % m

def impossibleAt (r : Nat) : Bool :=
  r < 3 || residue r (2*r+1) != 0 || residue r (2*r+3) != 0

def scan : Nat → Bool
  | 0 => impossibleAt 0
  | n+1 => impossibleAt (n+1) && scan n

theorem scan2997 : scan 2997 = true := by decide

theorem scan_sound (n r : Nat) (h : scan n = true) (hr : r ≤ n) :
    impossibleAt r = true := by
  induction n with
  | zero =>
    have he : r = 0 := by omega
    subst r
    exact h
  | succ n ih =>
    simp only [scan, Bool.and_eq_true] at h
    by_cases he : r = n + 1
    · subst r
      exact h.1
    · exact ih h.2 (by omega)

theorem finiteObstruction (r : Nat) (hr : 3 ≤ r) (hb : r ≤ 2997) :
    ¬ (residue r (2*r+1) = 0 ∧ residue r (2*r+3) = 0) := by
  have h := scan_sound 2997 r scan2997 hb
  intro hc
  have hn : ¬ r < 3 := by omega
  simp [impossibleAt, hn, hc.1, hc.2] at h

-- The large-degree bound: at most 7 integers and at most 13*19 monic
-- quadratic coefficient pairs, each supplying at most two eigenvalues.
theorem degreeCount (d : Nat) (hd : d >= 3000) : 7 + 2 * (13 * 19) < d := by omega

-- Uniform scalar margins used to prove unimodality of the multiplicity
-- function. We use strict conservative integer margins.
theorem outerDerivativeMargin (a : Int) (ha : a >= 11994) :
    2 * 310 * 100 * 72 < 21 * 21 * a := by omega

theorem innerDerivativeMargin (a : Int) (ha : a >= 11994) :
    310 * (15*72 + 20*9) < 2*21*11*a := by omega

-- At g=5, unique coverage of all three incident edges by cycles is impossible.
theorem parityObstruction (c : Nat) : 2*c ≠ 3 := by omega

-- Polynomial identity used in the eigenvalue multiplicity simplification.
def u3 (x : Int) := x^3 - 4*x
def u4 (x : Int) := x^4 - 6*x^2 + 4
def u5 (x : Int) := x^5 - 8*x^3 + 12*x
def v5 (x : Int) := x^5 - 10*x^3 + 20*x
def b5 (x : Int) := v5 x + 33
def q4 (x : Int) := 2*x^4 - 16*x^2 + x + 16

theorem spectralIdentity (x a b : Int) :
    b5 x * (x*a - 4*b) + 2*(v5 x+2)*(u4 x*a + (1-2*u3 x)*b) =
      q4 x*((u5 x+1)*a-2*u4 x*b) := by
  simp only [u3, u4, u5, v5, b5, q4]
  grind

#print axioms spectralIdentity

#print axioms scan2997
#print axioms scan_sound
#print axioms finiteObstruction
#print axioms degreeCount
#print axioms outerDerivativeMargin
#print axioms innerDerivativeMargin
#print axioms parityObstruction

end CubicEvenGap79
