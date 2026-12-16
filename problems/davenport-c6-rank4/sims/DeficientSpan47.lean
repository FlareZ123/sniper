import Lean
open Lean.Grind
set_option maxHeartbeats 0
namespace DeficientSpan47
variable {R : Type} [CommRing R]

-- All classes containing the selected type have one term of the form
-- y*A and the remaining sum B. This is the exact unsigned/signed
-- difference in the truncated ring.
theorem signedDifference (e x y z a b : R) :
    (e*(x-y))*(b+y*a) - (e*(x-y))*(b-z*a) =
      ((e*(y+z))*(x-y))*a := by grind

-- A degree-restricted socle pairing against the outside pair products
-- detects zero. The predicate degreeOK is supplied by the actual graded
-- ring. This proves the swap-to-radical argument without cancellation in R.
theorem signedSwapRadical {K : Type} [CommRing K] {n : Nat}
    (tau : R -> K) (degreeOK : R -> Prop) (a b : Fin n -> R)
    (e x y z : R)
    (htau : forall u v : R, tau (u-v) = tau u-tau v)
    (hdetect : forall q : R, degreeOK q ->
      (forall i : Fin n, tau (q*a i)=0) -> q=0)
    (hdeg : degreeOK ((e*(y+z))*(x-y)))
    (hplus : forall i : Fin n, tau ((e*(x-y))*(b i+y*a i))=0)
    (hminus : forall i : Fin n, tau ((e*(x-y))*(b i-z*a i))=0) :
    (e*(y+z))*(x-y)=0 := by
  apply hdetect _ hdeg
  intro i
  rw [<- signedDifference e x y z (a i) (b i), htau, hplus, hminus]
  grind

-- Signed transports at the three singleton choices also force these
-- additional products when the unsigned span equals the avoiding span.
theorem swapProducts (e x y z : R)
    (h1 : e*(x-z)*y = 0)
    (h2 : e*(z-y)*(x+y) = 0) :
    e*x*y = e*y*z /\ e*x*z = e*y*y := by grind

-- In the one-dimensional avoidance kernel, a nonzero signed derivative
-- cannot be proportional to another having the same pair-sum product
-- unless the two scalar coefficients are equal. No nilpotent is cancelled.
theorem sameScalar (alpha beta h inv : R)
    (hi : (alpha-beta)*inv = 1)
    (hEq : alpha*h=beta*h) : h=0 := by
  have hz : (alpha-beta)*h=0 := by grind
  calc
    h = inv*((alpha-beta)*h) := by grind
    _ = 0 := by grind

-- A repeated singleton swap gives a nonzero linear radical direction
-- even when the initial product has zero divisors.
theorem repeatedSwap (e x y : R) (h : e*(x-y)*y=0) :
    (e*(y+y))*(x-y)=0 := by grind

#print axioms signedDifference
#print axioms signedSwapRadical
#print axioms swapProducts
#print axioms sameScalar
#print axioms repeatedSwap
end DeficientSpan47
