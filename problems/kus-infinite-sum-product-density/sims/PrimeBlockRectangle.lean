import Std

/-- Abstract product-rectangle obstruction used in the prime-block construction.
Analytic construction and density estimates are proved separately. -/
theorem no_product_rectangle
    (A B C : Nat → Prop) (Q : Nat → Nat → Nat) (lo hi N : Nat → Nat)
    (hadd : ∀ j b c, 1 ≤ b → 1 ≤ c → Q j (b * c) = Q j b + Q j c)
    (hsep : ∀ j, hi j < 2 * lo j)
    (ha : ∀ j n, A n → N j ≤ n → lo j ≤ Q j n ∧ Q j n ≤ hi j)
    (hB : ∀ K, ∃ b, B b ∧ K ≤ b)
    (hC : ∀ K, ∃ c, C c ∧ K ≤ c)
    (hzero : ∀ b c, 1 ≤ b → 1 ≤ c → ∃ j, Q j b = 0 ∧ Q j c = 0)
    (hprod : ∀ b c, B b → C c → A (b * c)) : False := by
  obtain ⟨b0, hb0, hb0pos⟩ := hB 1
  obtain ⟨c0, hc0, hc0pos⟩ := hC 1
  obtain ⟨j, hzb, hzc⟩ := hzero b0 c0 hb0pos hc0pos
  obtain ⟨b, hb, hbge⟩ := hB (max 1 (N j))
  obtain ⟨c, hc, hcge⟩ := hC (max 1 (N j))
  have bn : N j ≤ b := Nat.le_trans (Nat.le_max_right _ _) hbge
  have cn : N j ≤ c := Nat.le_trans (Nat.le_max_right _ _) hcge
  have bp : 1 ≤ b := Nat.le_trans (Nat.le_max_left _ _) hbge
  have cp : 1 ≤ c := Nat.le_trans (Nat.le_max_left _ _) hcge
  have h1 : b ≤ b * c0 := by
    simpa using Nat.mul_le_mul_left b hc0pos
  have h2 : c ≤ b0 * c := by
    simpa using Nat.mul_le_mul_right c hb0pos
  have h3 : b ≤ b * c := by
    simpa using Nat.mul_le_mul_left b cp
  have lb := (ha j (b * c0) (hprod b c0 hb hc0) (Nat.le_trans bn h1)).1
  have lc := (ha j (b0 * c) (hprod b0 c hb0 hc) (Nat.le_trans cn h2)).1
  have ub := (ha j (b * c) (hprod b c hb hc) (Nat.le_trans bn h3)).2
  rw [hadd j b c0 bp hc0pos, hzc, Nat.add_zero] at lb
  rw [hadd j b0 c hb0pos cp, hzb, Nat.zero_add] at lc
  rw [hadd j b c bp cp] at ub
  have hs := hsep j
  omega

#print axioms no_product_rectangle
