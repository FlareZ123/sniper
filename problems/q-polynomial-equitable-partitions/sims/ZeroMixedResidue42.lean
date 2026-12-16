import Std

/-! Abstract residue-pair core of the three-primary, primitive-absent
zero-W2 / mixed-W3 obstruction.  The Fourier, orbit-product and
unit-slab arguments in the accompanying manuscript supply the hypotheses.
No external graph or Fourier theorem is assumed as a Lean axiom. -/
namespace ZeroMixedResidue42

/-- Two ordered lists of two residues represent the same multiset. -/
def samePair {R : Type} (x y u v : R) : Prop :=
  (x = u ∧ y = v) ∨ (x = v ∧ y = u)

/-- A grade-two mixed coatom and the primitive grade-three mixed block
agree in residue multiset in the missing primary direction. -/
theorem even_labels {R : Type} {r2 r3 r4 : R}
    (h : samePair r2 r3 r3 r4) : r2 = r4 := by
  rcases h with h | h
  · exact h.1.trans h.2
  · exact h.1

/-- The only possible coatom pairs at a block with mixed W3 and full W4,
when any nonzero W2 is mixed and becomes full at W3. -/
def coatomPair (a b : Nat) : Prop :=
  (a = 2 ∧ b = 3) ∨ (a = 3 ∧ b = 3) ∨ (a = 3 ∧ b = 4)

/-- A first pair (1,2), compared to that coatom, forces the other
low-grade congruence, independently of any later eigenvalue labels. -/
theorem odd_labels {R : Type} (r : Nat -> R) {a b : Nat}
    (he : r 2 = r 4) (hc : coatomPair a b)
    (h : samePair (r 1) (r 2) (r a) (r b)) : r 1 = r 3 := by
  rcases hc with h23 | h33 | h34
  · rcases h23 with ⟨ rfl, rfl ⟩
    rcases h with h | h
    · exact h.1.trans h.2
    · exact h.1
  · rcases h33 with ⟨ rfl, rfl ⟩
    rcases h with h | h <;> exact h.1
  · rcases h34 with ⟨ rfl, rfl ⟩
    rcases h with h | h
    · exact h.1
    · exact h.1.trans (he.symm.trans h.2)

/-- Congruence partitions on exactly four nonprincipal grades, coarsening
the two prescribed pairs, are either the two-pair partition or indiscrete. -/
def Refines {R S : Type} (f : Fin 4 -> R) (g : Fin 4 -> S) : Prop :=
  ∀ i j, f i = f j -> g i = g j

private theorem fin4_cases (i : Fin 4) : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
  have h : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
  rcases h with h | h | h | h
  · exact Or.inl (Fin.ext h)
  · exact Or.inr (Or.inl (Fin.ext h))
  · exact Or.inr (Or.inr (Or.inl (Fin.ext h)))
  · exact Or.inr (Or.inr (Or.inr (Fin.ext h)))

theorem two_pair_refines {R S : Type} (f : Fin 4 -> R) (g : Fin 4 -> S)
    (f13 : f 0 = f 2) (f24 : f 1 = f 3) (f12 : f 0 ≠ f 1)
    (g13 : g 0 = g 2) (g24 : g 1 = g 3) : Refines f g := by
  intro i j hij
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    (try simp only [← f13, ← f24] at hij) <;>
    (try simp only [← g13, ← g24]) <;>
    first | rfl | exact False.elim (f12 hij) | exact False.elim (f12 hij.symm)

/-- If one partition is indiscrete it coarsens all others. -/
theorem indiscrete_coarsens {R S : Type} (f : Fin 4 -> R) (g : Fin 4 -> S)
    (g13 : g 0 = g 2) (g24 : g 1 = g 3) (g12 : g 0 = g 1) : Refines f g := by
  intro i j _
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    simp only [← g13, ← g24, ← g12]

/-- A nonempty collection of such partitions has a greatest member.
The real Fourier theorem says that no such member can exist in the
no-grid primitive-absent case. -/
theorem greatest_partition {P R : Type} (r : P -> Fin 4 -> R) (p0 : P)
    (h13 : ∀ p, r p 0 = r p 2) (h24 : ∀ p, r p 1 = r p 3) :
    ∃ p, ∀ q, Refines (r q) (r p) := by
  classical
  by_cases h : ∃ p, r p 0 = r p 1
  · obtain ⟨ p, hp ⟩ := h
    exact ⟨ p, fun q => indiscrete_coarsens (r q) (r p) (h13 p) (h24 p) hp ⟩
  · refine ⟨ p0, fun q => ?_ ⟩
    exact two_pair_refines (r q) (r p0) (h13 q) (h24 q)
      (fun he => h ⟨ q, he ⟩) (h13 p0) (h24 p0)

/-- In the full-W3 branch a coatom with a grade-two eigenvector
compares to the scalar primitive grade-three block. -/
theorem full_low_labels {R : Type} {r2 x r3 : R}
    (h : samePair r2 x r3 r3) : r2 = r3 := by
  rcases h with h | h <;> exact h.1

/-- The first grade must merge with the low class or grade four. -/
theorem full_first_merges {R : Type} (r : Nat -> R) {a b : Nat} {x : R}
    (h23 : r 2 = r 3) (ha : 2 ≤ a ∧ a ≤ 4) (hb : 2 ≤ b ∧ b ≤ 4)
    (h : samePair (r 1) x (r a) (r b)) : r 1 = r 2 ∨ r 1 = r 4 := by
  have merge (c : Nat) (hc : 2 ≤ c ∧ c ≤ 4) (h1 : r 1 = r c) :
      r 1 = r 2 ∨ r 1 = r 4 := by
    have hc' : c = 2 ∨ c = 3 ∨ c = 4 := by omega
    rcases hc' with rfl | rfl | rfl
    · exact Or.inl h1
    · exact Or.inl (h1.trans h23.symm)
    · exact Or.inr h1
  rcases h with h | h
  · exact merge a ha h.1
  · exact merge b hb h.1

/-- Two exceptional primary primes cannot coexist: a first-containing
singleton block, moved to a coatom, must contain grade four in the
first comparison, but cannot contain it in the second comparison. -/
theorem full_exceptional_pair {R S : Type} (r : Nat -> R) (s : Nat -> S)
    {a b : Nat} {x : R} (ha : 2 ≤ a ∧ a ≤ 4) (hb : 2 ≤ b ∧ b ≤ 4)
    (r23 : r 2 = r 3) (r12 : r 1 ≠ r 2)
    (s23 : s 2 = s 3) (s14 : s 1 = s 4) (s12 : s 1 ≠ s 2)
    (h : samePair (r 1) x (r a) (r b))
    (h' : samePair (s a) (s b) (s 3) (s 3)) : False := by
  have four (c : Nat) (hc : 2 ≤ c ∧ c ≤ 4) (he : r 1 = r c) : c = 4 := by
    have hc' : c = 2 ∨ c = 3 ∨ c = 4 := by omega
    rcases hc' with rfl | rfl | rfl
    · exact False.elim (r12 he)
    · exact False.elim (r12 (he.trans r23.symm))
    · rfl
  have hsa : s a = s 3 := by rcases h' with h' | h' <;> exact h'.1
  have hsb : s b = s 3 := by rcases h' with h' | h' <;> exact h'.2
  rcases h with h | h
  · have h4 := four a ha h.1
    rw [h4] at hsa
    exact s12 (s14.trans (hsa.trans s23.symm))
  · have h4 := four b hb h.1
    rw [h4] at hsb
    exact s12 (s14.trans (hsb.trans s23.symm))

/-- Among three primes, if at most one is exceptional, at least two
merge the first three labels. -/
theorem two_ordinary {R : Type} (r : Fin 3 -> Nat -> R)
    (h : ∀ p q : Fin 3, p ≠ q -> r p 1 ≠ r p 2 -> r q 1 ≠ r q 2 -> False) :
    ∃ p q : Fin 3, p ≠ q ∧ r p 1 = r p 2 ∧ r q 1 = r q 2 := by
  classical
  by_cases h0 : r 0 1 = r 0 2
  · by_cases h1 : r 1 1 = r 1 2
    · exact ⟨0, 1, by decide, h0, h1⟩
    · have h2 : r 2 1 = r 2 2 := by
        exact Classical.byContradiction (fun he => h 1 2 (by decide) h1 he)
      exact ⟨0, 2, by decide, h0, h2⟩
  · have h1 : r 1 1 = r 1 2 := by
      exact Classical.byContradiction (fun he => h 0 1 (by decide) h0 he)
    have h2 : r 2 1 = r 2 2 := by
      exact Classical.byContradiction (fun he => h 0 2 (by decide) h0 he)
    exact ⟨1, 2, by decide, h1, h2⟩

/-- Four-grade full-W3 contradiction.  `noAll` is supplied by the
unit-slab theorem; `noTwoIsolated` by transport of the terminal grade
into a coatom or primitive block. -/
theorem full_four_grades {R : Type} (r : Fin 3 -> Nat -> R)
    (h23 : ∀ p, r p 2 = r p 3)
    (noTwoExceptional : ∀ p q : Fin 3, p ≠ q -> r p 1 ≠ r p 2 -> r q 1 ≠ r q 2 -> False)
    (noAll : ∀ p, r p 1 = r p 2 -> r p 1 ≠ r p 4)
    (noTwoIsolated : ∀ p q : Fin 3, p ≠ q ->
       (∀ j : Nat, 1 ≤ j ∧ j ≤ 3 -> r p 4 ≠ r p j) ->
       (∀ j : Nat, 1 ≤ j ∧ j ≤ 3 -> r q 4 ≠ r q j) -> False) : False := by
  obtain ⟨p,q,hne,hp,hq⟩ := two_ordinary r noTwoExceptional
  have isolated (x : Fin 3) (hx : r x 1 = r x 2) :
      ∀ j : Nat, 1 ≤ j ∧ j ≤ 3 -> r x 4 ≠ r x j := by
    intro j hj he
    have hj' : j = 1 ∨ j = 2 ∨ j = 3 := by omega
    rcases hj' with rfl | rfl | rfl
    · exact noAll x hx he.symm
    · exact noAll x hx (hx.trans he.symm)
    · exact noAll x hx (hx.trans ((h23 x).trans he.symm))
  exact noTwoIsolated p q hne (isolated p hp) (isolated q hq)

#print axioms even_labels
#print axioms odd_labels
#print axioms two_pair_refines
#print axioms indiscrete_coarsens
#print axioms greatest_partition
#print axioms full_low_labels
#print axioms full_first_merges
#print axioms full_exceptional_pair
#print axioms two_ordinary
#print axioms full_four_grades
end ZeroMixedResidue42
