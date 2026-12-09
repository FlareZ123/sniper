import Std
open Lean.Grind

namespace FKQ62Review14

variable {R : Type} [CommRing R] [IsCharP R 2]

-- The displayed polynomial of the original question after the bijective
-- Frobenius substitution, with t the full trace and z the penultimate digit.
theorem sourceReduction (z t : R) :
    (t + z^4) * t + (z + z^4) * (t + z^4) + t^2 = z*t + z^5 + z^8 := by
  grind

def P (v : R) : R := 1 + v^9 + v^6
def Q (v : R) : R := v^13 + v^10 + v^7
def a (v : R) : R := v^4 + v
def u (v w : R) : R := w + v^3

theorem fourthDifference (v w : R) (h : w^4 + w = P v) :
    (u v w)^4 + u v w = 1 + (a v)^3 := by
  unfold u a P at *
  grind

theorem productTrace (v w : R) (h : w^4 + w = P v) :
    a v * u v w = (v*w)^4 + v*w + Q v := by
  unfold a u P Q at *
  grind

theorem fixedImpliesP (v : R) (h : a v = 0) : P v = 1 := by
  unfold a P at *
  grind

def f (T : R → R) (x : R) : R := x*T x + x^5 + x^8

theorem diffTraceZero (T : R → R) (b c : R)
    (h1 : T (b*c) = 0) (h2 : T (b*c+b) = 0)
    (h3 : c^4 + c = 1+b^3) : f T (b*c+b) = f T (b*c) := by
  unfold f
  rw [h1,h2]
  grind

-- All nonlinear algebra in the large-odd-extension proof, parameterized only
-- by the standard trace-map facts and the common trace-zero point v. The
-- existence of v via character sums is NOT assumed to have been formalized.
theorem collisionOfTraceZeros (T : R → R)
    (Tadd : ∀ x y, T (x+y) = T x + T y)
    (Tfour : ∀ x, T (x^4) = T x)
    (Tone : T 1 = 1) (one_ne_zero : (1 : R) ≠ 0)
    (lift : ∀ x, T x = 0 → ∃ w, w^4 + w = x)
    (v : R) (hP : T (P v) = 0) (hQ : T (Q v) = 0) :
    ∃ x y, x ≠ y ∧ f T x = f T y := by
  have ha : a v ≠ 0 := by
    intro h
    have hp := fixedImpliesP v h
    rw [hp,Tone] at hP
    exact one_ne_zero hP
  obtain ⟨w, hw⟩ := lift (P v) hP
  have hTa : T (a v) = 0 := by
    unfold a
    rw [Tadd,Tfour]
    grind
  have hTz : T (a v * u v w) = 0 := by
    rw [productTrace v w hw,Tadd,Tadd,Tfour,hQ]
    grind
  have hTza : T (a v * u v w + a v) = 0 := by
    rw [Tadd,hTz,hTa]
    grind
  refine ⟨a v * u v w + a v, a v * u v w, ?_, ?_⟩
  · intro h
    apply ha
    grind
  · exact diffTraceZero T (a v) (u v w) hTz hTza (fourthDifference v w hw)

-- Even e: T(1)=0 gives the literal pair 0 and 1.
theorem evenCollision (T : R → R) (h : T 1 = 0) : f T 0 = f T 1 := by
  unfold f
  rw [h]
  grind

#print axioms sourceReduction
#print axioms fourthDifference
#print axioms productTrace
#print axioms fixedImpliesP
#print axioms diffTraceZero
#print axioms collisionOfTraceZeros
#print axioms evenCollision
end FKQ62Review14
