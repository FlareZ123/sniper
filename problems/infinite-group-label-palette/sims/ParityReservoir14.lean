import Std

namespace ParityReservoir14

/-- A difference of one in a count excludes every modulus >= 2. -/
theorem consecutive_mod (x y p : Nat) (hp : 2 ≤ p)
    (h : x = y + 1 ∨ y = x + 1) : x % p ≠ y % p := by
  have h1 : 1 % p = 1 := Nat.mod_eq_of_lt (by omega)
  rcases h with h | h
  · subst x
    rw [Nat.add_mod, h1]
    have hm := Nat.mod_lt y (by omega : 0 < p)
    by_cases hlt : y % p + 1 < p
    · rw [Nat.mod_eq_of_lt hlt]; omega
    · have he : y % p + 1 = p := by omega
      rw [he, Nat.mod_self]; omega
  · subst y
    rw [Nat.add_mod, h1]
    have hm := Nat.mod_lt x (by omega : 0 < p)
    by_cases hlt : x % p + 1 < p
    · rw [Nat.mod_eq_of_lt hlt]; omega
    · have he : x % p + 1 = p := by omega
      rw [he, Nat.mod_self]; omega

/-- Distinct parity bits with counts in {0,1,2} differ by one. -/
theorem small_parity_unit (x y : Nat) (hx : x ≤ 2) (hy : y ≤ 2)
    (h : x % 2 ≠ y % 2) : x = y + 1 ∨ y = x + 1 := by omega

/-- The fixed count-two marker of a heavy zero-code hub excludes all odd
    moduli against a bounded profile with at most one at that marker. -/
theorem two_marker (y p : Nat) (hy : y ≤ 1) (hp : 3 ≤ p) :
    2 % p ≠ y % p := by
  rw [Nat.mod_eq_of_lt (by omega : 2 < p), Nat.mod_eq_of_lt (by omega : y < p)]
  omega

/-- Count two versus zero and opposite total parity suffice (even hub, leaf). -/
theorem two_marker_total (p d e : Nat) (hp : 2 ≤ p)
    (hpar : d % 2 ≠ e % 2) (hc : 2 % p = 0 % p) :
    d % p ≠ e % p := by
  have hle : p ≤ 2 := by
    by_cases h : 3 ≤ p
    · exact False.elim (two_marker 0 p (by omega) h hc)
    · omega
  have he : p = 2 := by omega
  subst p
  exact hpar

/-- Modular equality of all count coordinates implies equality of total degree
    modulo that modulus. This is the only aggregate fact used above. -/
theorem total_mod (p : Nat) (xy : List (Nat × Nat))
    (h : ∀ z ∈ xy, z.1 % p = z.2 % p) :
    (xy.map Prod.fst).sum % p = (xy.map Prod.snd).sum % p := by
  induction xy with
  | nil => rfl
  | cons z zs ih =>
    have hz := h z (by simp)
    have hs : ∀ w ∈ zs, w.1 % p = w.2 % p := fun w hw => h w (by simp [hw])
    simp only [List.map_cons, List.sum_cons]
    rw [Nat.add_mod z.1, Nat.add_mod z.2, hz, ih hs]

/-- A count-two marker next to a count-one marker leaf. -/
theorem marker_leaf (p : Nat) (hp : 2 ≤ p) : 2 % p ≠ 1 % p :=
  consecutive_mod 2 1 p hp (Or.inl rfl)

/-- At the other colored leaf of a heavy zero-code odd hub, an even count
    compared with one differs by an odd number; the fixed count two forces
    the only possible common modulus to be two, which is impossible. -/
theorem heavy_other_leaf (p b : Nat) (hp : 2 ≤ p) (hb : b % 2 = 0) :
    2 % p ≠ 0 % p ∨ b % p ≠ 1 % p := by
  by_cases h : p = 2
  · subst p; right; omega
  · left
    exact two_marker 0 p (by omega) (by omega)

/-- Every distinct binary parity code remains distinguishable when its lifts
    have count at most two, regardless of the total degree/background count. -/
theorem bounded_codes {r : Nat} (x y : Fin r → Nat)
    (hx : ∀ i, x i ≤ 2) (hy : ∀ i, y i ≤ 2)
    (hcode : ∃ i, x i % 2 ≠ y i % 2) :
    ∀ p : Nat, 2 ≤ p → ∃ i, x i % p ≠ y i % p := by
  intro p hp
  obtain ⟨i, hi⟩ := hcode
  exact ⟨i, consecutive_mod _ _ p hp (small_parity_unit _ _ (hx i) (hy i) hi)⟩

/-- A heavy all-even nonbackground code can have unbounded other counts.
    A distinct-code neighbor with a zero/one count at its fixed count-two
    marker is separated in every modulus. -/
theorem heavy_codes {r : Nat} (x y : Fin r → Nat) (j : Fin r)
    (hj : x j = 2) (hyj : y j ≤ 1)
    (hcode : ∃ i, x i % 2 ≠ y i % 2) :
    ∀ p : Nat, 2 ≤ p → ∃ i, x i % p ≠ y i % p := by
  intro p hp
  by_cases h : p = 2
  · subst p; exact hcode
  · exact ⟨j, by rw [hj]; exact two_marker _ _ hyj (by omega)⟩

#print axioms consecutive_mod
#print axioms small_parity_unit
#print axioms two_marker_total
#print axioms total_mod
#print axioms heavy_other_leaf
#print axioms bounded_codes
#print axioms heavy_codes
end ParityReservoir14
