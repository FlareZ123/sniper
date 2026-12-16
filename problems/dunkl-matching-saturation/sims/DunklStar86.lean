import Lean

/- Integer polynomial identities underlying the characteristic-free proof.
   The noncrossing basis, polynomial space and graph realization are analytic. -/
namespace DunklStar86

def p (a b : Int) : Int := a - b

theorem plucker (a b c d : Int) :
    p a b * p c d = p a c * p b d - p a d * p b c := by
  unfold p
  grind

theorem endpoint_reverse (a b u v chain : Int) :
    (p a u * chain * p v b) - (p a v * chain * p u b) =
      -(p a b * p u v * chain) := by
  unfold p
  grind

theorem endpoint_choice {alpha : Type} (outgoing incoming : alpha -> Prop)
    (z u v : alpha) (hcover : forall i, i ≠ z -> outgoing i \/ incoming i)
    (huv : u ≠ v) : outgoing u \/ incoming v \/ outgoing v \/ incoming u := by
  by_cases hu : u = z
  · have hv : v ≠ z := by intro h; exact huv (hu.trans h.symm)
    cases hcover v hv with
    | inl h => exact Or.inr (Or.inr (Or.inl h))
    | inr h => exact Or.inr (Or.inl h)
  · cases hcover u hu with
    | inl h => exact Or.inl h
    | inr h => exact Or.inr (Or.inr (Or.inr h))

end DunklStar86

#print axioms DunklStar86.plucker
#print axioms DunklStar86.endpoint_reverse
#print axioms DunklStar86.endpoint_choice
