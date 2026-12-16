import Lean

/-- A mismatch of residues modulo four forces a nonzero integer difference. -/
theorem mod_four_mismatch_nonzero (a b : Nat) (hmod : a % 4 ≠ b % 4) :
    (a : Int) - (b : Int) ≠ 0 := by
  intro h
  have hab : a = b := by exact_mod_cast (Int.sub_eq_zero.mp h)
  omega

/-- Even factor degrees force a product degree divisible by four. -/
theorem even_regular_surplus_nonzero
    (n r s : Nat) (hn : n >= 1)
    (hr : 2 ∣ r) (hs : 2 ∣ s)
    (hmod : n % 4 ≠ 1) :
    (r * s : Int) - ((n - 1 : Nat) : Int) ≠ 0 := by
  intro h
  obtain ⟨a, rfl⟩ := hr
  obtain ⟨b, rfl⟩ := hs
  have hNat : (2 * a) * (2 * b) = n - 1 := by
    exact_mod_cast (Int.sub_eq_zero.mp h)
  have h4 : 4 ∣ (2 * a) * (2 * b) := by
    refine ⟨a * b, ?_⟩
    simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [hNat] at h4
  rcases h4 with ⟨c, hc⟩
  omega

/-- A nonzero row sum supplies an error position in that row. Choosing one
    such position per row gives an injection into the ordered error support. -/
theorem row_error_positions_injective
    {n : Nat} (E : Fin n -> Fin n -> Int)
    (hrow : ∀ i, ∃ j, E i j ≠ 0) :
    ∃ f : Fin n -> Fin n × Fin n,
      Function.Injective f ∧ ∀ i, E (f i).1 (f i).2 ≠ 0 := by
  classical
  let g : Fin n -> Fin n := fun i => Classical.choose (hrow i)
  have hg : ∀ i, E i (g i) ≠ 0 := fun i => Classical.choose_spec (hrow i)
  refine ⟨fun i => (i, g i), ?_, ?_⟩
  · intro i j hij
    exact congrArg Prod.fst hij
  · intro i
    exact hg i
