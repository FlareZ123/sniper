import Lean
open Lean.Grind
namespace RadiusTwoFullSpan41

/-- The union of two distinct perfect matchings on F2^2 is a four-cycle.
    Deleting any one vertex leaves a connected three-vertex path.  The
    value 4 is the no-deletion sentinel. -/
def adjacent (d e u v : Nat) : Bool :=
  u == v || (u ^^^ v) == d || (u ^^^ v) == e

def rowConnected : Bool :=
  ([1,2,3] : List Nat).all fun d =>
  ([1,2,3] : List Nat).all fun e =>
  (List.range 5).all fun missing =>
  (List.range 4).all fun u =>
  (List.range 4).all fun v =>
  d == e || u == missing || v == missing ||
    (List.range 4).any (fun t => t != missing && adjacent d e u t && adjacent d e t v)

theorem rowConnected_check : rowConnected = true := by decide

variable {R : Type} [CommRing R]

/-- The singular choice z=w needs only the two products with x and y
    chosen as singleton; the third compression need not have rank 3. -/
theorem sharedThirdEqualMate (H x y w : R) :
  (H*(y+w))*(x+w)*(y-w) = (H*(x+w))*(y+w)*(y-w) := by grind

/-- With x=w in the quotient, the first factor is twice the singleton. -/
theorem cancelMateFactor (x w v u : R) (h : x = w) (hu : 2*u = 1)
    (hz : (x+w)*v = 0) : x*v = 0 := by
  have hz' : 2*(x*v) = 0 := by rw [← h] at hz; grind
  calc
    x*v = (2*u)*(x*v) := by rw [hu]; grind
    _ = u*(2*(x*v)) := by grind
    _ = 0 := by rw [hz']; grind

/-- Row-constant functionals on the six normal forms annihilate both
    independent center differences, so only the first coordinate remains. -/
theorem rowConstant (a b c u : R) (hu : 2*u = 1)
    (h1 : a+b = a-b) (h2 : a+c = a-c) : b=0 ∧ c=0 := by
  have hb : 2*b=0 := by grind
  have hc : 2*c=0 := by grind
  constructor
  · calc
      b = (2*u)*b := by rw [hu]; grind
      _ = u*(2*b) := by grind
      _ = 0 := by rw [hb]; grind
  · calc
      c = (2*u)*c := by rw [hu]; grind
      _ = u*(2*c) := by grind
      _ = 0 := by rw [hc]; grind

#print axioms rowConnected_check
#print axioms sharedThirdEqualMate
#print axioms cancelMateFactor
#print axioms rowConstant
end RadiusTwoFullSpan41
