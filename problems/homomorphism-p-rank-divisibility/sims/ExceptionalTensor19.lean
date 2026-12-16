/-- Mixed symmetry forces vanishing off the exceptional outer-index set. -/
theorem tensor_vanishes_off_exceptional
    {ι A : Type} (Q : ι → ι → ι → A) (E : ι → Prop)
    (zero : A) (add : A → A → A) (neg : A → A)
    (add_left_neg : ∀ a, add a (neg a) = zero)
    (neg_neg : ∀ a, neg (neg a) = a)
    (hsym : ∀ i j k, Q i j k = Q j i k)
    (hskew : ∀ i j k, ¬ E i ∨ ¬ E k → Q i j k = neg (Q k j i))
    (h2 : ∀ a, add a a = zero → a = zero) :
    ∀ i j, ¬ E i → ¬ E j → ∀ k, Q i j k = zero := by
  intro i j hi hj k
  have hcycle : Q i j k = neg (Q i j k) := by
    calc
      Q i j k = Q j i k := hsym i j k
      _ = neg (Q k i j) := hskew j i k (Or.inl hj)
      _ = neg (Q i k j) := by rw [hsym k i j]
      _ = Q j k i := by
        rw [hskew i k j (Or.inl hi), neg_neg]
      _ = Q k j i := hsym j k i
      _ = neg (Q i j k) := hskew k j i (Or.inr hi)
  have hz : add (Q i j k) (Q i j k) = zero := by
    calc
      add (Q i j k) (Q i j k) = add (Q i j k) (neg (Q i j k)) :=
        congrArg (fun a => add (Q i j k) a) hcycle
      _ = zero := add_left_neg (Q i j k)
  exact h2 _ hz
