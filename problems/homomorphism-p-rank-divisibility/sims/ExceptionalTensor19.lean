universe u

/-- The coefficient laws needed below: an involutive negation and no
    nonzero element fixed by negation. For additive F_3-vector spaces these
    are exactly `-(-x)=x` and `2x=0 -> x=0`. -/
structure TensorCoeff where
  carrier : Type u
  zero : carrier
  neg : carrier -> carrier
  neg_neg : forall x, neg (neg x) = x
  no_two : forall x, x = neg x -> x = zero

/-- Mixed-symmetry vanishing with an arbitrary exceptional set.

    `hsym` swaps the first two tensor slots. `hskew` swaps the first and
    third slots, with a sign, whenever at least one of those two indices is
    outside `E`. Then the tensor is zero whenever its first two indices are
    both outside `E`, uniformly in the third index.

    The proof is the six-step S_3 transposition cycle; the accumulated sign
    is negative, so 2-torsion-freeness forces vanishing. -/
theorem tensor_vanishes_off_exceptional
    {ι : Type u} (A : TensorCoeff) (Q : ι -> ι -> ι -> A.carrier)
    (E : ι -> Prop)
    (hsym : forall i j k, Q i j k = Q j i k)
    (hskew : forall i j k, (¬ E i ∨ ¬ E k) -> Q i j k = A.neg (Q k j i))
    {i j k : ι} (hi : ¬ E i) (hj : ¬ E j) :
    Q i j k = A.zero := by
  have h : Q i j k = A.neg (Q i j k) := by
    calc
      Q i j k = Q j i k := hsym i j k
      _ = A.neg (Q k i j) := hskew j i k (Or.inl hj)
      _ = A.neg (Q i k j) := by rw [hsym k i j]
      _ = Q j k i := by rw [hskew i k j (Or.inl hi), A.neg_neg]
      _ = Q k j i := hsym j k i
      _ = A.neg (Q i j k) := hskew k j i (Or.inr hi)
  exact A.no_two (Q i j k) h

#print axioms tensor_vanishes_off_exceptional
