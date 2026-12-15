import Std

namespace UnitAnchoredMixedTransport100

def Match {α : Type} (a b c d : α) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem match_symm {α : Type} {a b c d : α}
    (h : Match a b c d) : Match c d a b := by
  rcases h with h | h
  · exact Or.inl ⟨h.1.symm,h.2.symm⟩
  · exact Or.inr ⟨h.2.symm,h.1.symm⟩

theorem match_trans {α : Type} {a b c d e z : α}
    (h : Match a b c d) (k : Match c d e z) : Match a b e z := by
  rcases h with h | h <;> rcases k with k | k
  · exact Or.inl ⟨h.1.trans k.1,h.2.trans k.2⟩
  · exact Or.inr ⟨h.1.trans k.1,h.2.trans k.2⟩
  · exact Or.inr ⟨h.1.trans k.2,h.2.trans k.1⟩
  · exact Or.inl ⟨h.1.trans k.2,h.2.trans k.1⟩

def E {α : Type} (f : Nat → α) (i j : Nat) : Prop :=
  Match (f i) (f (i+1)) (f j) (f (j+1))

theorem e_symm {α : Type} {f : Nat → α} {i j : Nat}
    (h : E f i j) : E f j i := match_symm h

theorem e_trans {α : Type} {f : Nat → α} {i j k : Nat}
    (h : E f i j) (g : E f j k) : E f i k := match_trans h g

-- Every genuine anchored length change has this certificate:
-- the endpoints and every shorter-word prefix can be kept unit-bearing.
structure Jump {α : Type} (f : Nat → α) (L i j : Nat) : Prop where
  positive : 1 ≤ i
  increase : i < j
  atMostTwo : j ≤ i+2
  maxGrade : j ≤ L
  endpoint : E f i j
  prefixes : ∀ k, 1 ≤ k → k ≤ i →
    ∃ t, k+(j-i) ≤ t ∧ t ≤ k+2 ∧ t ≤ L ∧ E f k t

theorem inactive_no_jump {α : Type} {f : Nat → α} {L i j : Nat}
    (h12 : ¬ E f 1 2) (h13 : ¬ E f 1 3) (h : Jump f L i j) :
    False := by
  obtain ⟨t, ht1, ht2, _, he⟩ := h.prefixes 1 (by omega) h.positive
  have hh : i < j := h.increase
  have ht : t = 2 ∨ t = 3 := by omega
  rcases ht with e | e
  · subst t
    exact h12 he
  · subst t
    exact h13 he

theorem two_jump_forces_first_third {α : Type} {f : Nat → α} {L i j : Nat}
    (h : Jump f L i j) (hd : j = i+2) :
    E f 1 3 := by
  obtain ⟨t, ht1, ht2, _, he⟩ := h.prefixes 1 (by omega) h.positive
  have ht : t = 3 := by omega
  subst t
  exact he

theorem type_a_threshold {α : Type} {f : Nat → α} {L i j : Nat}
    (h12 : E f 1 2) (h13 : ¬ E f 1 3)
    (h : Jump f L i j) (hi : i < 3) (hj : 3 ≤ j) :
    False := by
  have hpos := h.positive
  have hinc := h.increase
  have hmax := h.atMostTwo
  by_cases hd : j = i+2
  · exact h13 (two_jump_forces_first_third h hd)
  · have hi2 : i = 2 := by omega
    have hj3 : j = 3 := by omega
    subst i
    subst j
    exact h13 (e_trans h12 h.endpoint)

theorem crossed_pattern {α : Type} {f : Nat → α}
    (h13 : E f 1 3) (h12 : ¬ E f 1 2) :
    f 1 = f 4 ∧ f 2 = f 3 ∧ f 1 ≠ f 2 := by
  rcases h13 with h | h
  · exfalso
    exact h12 (Or.inr ⟨h.1,rfl⟩)
  · refine ⟨h.1,h.2,?_⟩
    intro hbad
    exact h12 (Or.inl ⟨hbad,h.2⟩)

theorem type_b_second_fourth {α : Type} {f : Nat → α}
    (h13 : E f 1 3) (h12 : ¬ E f 1 2) : ¬ E f 2 4 := by
  obtain ⟨h14,h23,hne⟩ := crossed_pattern h13 h12
  intro h24
  rcases h24 with h | h
  · exact hne (h14.trans h.1.symm)
  · exact hne (h14.trans (h.2.symm.trans h23.symm))

theorem type_b_only_one_to_three {α : Type} {f : Nat → α} {L i j : Nat}
    (h13 : E f 1 3) (h12 : ¬ E f 1 2)
    (h : Jump f L i j) :
    i = 1 ∧ j = 3 := by
  have hpos := h.positive
  have hinc := h.increase
  have hmax := h.atMostTwo
  by_cases hi : 2 ≤ i
  · exfalso
    obtain ⟨t, ht1, ht2, _, he⟩ := h.prefixes 2 (by omega) hi
    have ht : t = 3 ∨ t = 4 := by omega
    rcases ht with e | e
    · subst t
      exact h12 (e_trans h13 (e_symm he))
    · subst t
      exact type_b_second_fourth h13 h12 he
  · have hi1 : i = 1 := by omega
    subst i
    by_cases hj : j = 2
    · subst j
      exact False.elim (h12 h.endpoint)
    · exact ⟨rfl,by omega⟩

theorem first_departure_threshold {α : Type} {f : Nat → α} {L i j t : Nat}
    (ht : 4 ≤ t) (hbefore : ∀ k, 1 ≤ k → k < t → E f 1 k)
    (hdepart : ¬ E f 1 t) (h : Jump f L i j)
    (hi : i < t) (hj : t ≤ j) :
    False := by
  have hpos := h.positive
  have hinc := h.increase
  have hmax := h.atMostTwo
  by_cases hd : j = i+2
  · have hpre : t-2 ≤ i := by omega
    obtain ⟨s, hs1, hs2, _, he⟩ := h.prefixes (t-2) (by omega) hpre
    have hs : s = t := by omega
    subst s
    exact hdepart (e_trans (hbefore (t-2) (by omega) (by omega)) he)
  · have hjt : j = t := by omega
    subst j
    exact hdepart (e_trans (hbefore i hpos hi) h.endpoint)

-- Descending thresholds transport an initial maximum to an axis.
theorem descending_transport (t len : Nat → Nat) (m : Nat)
    (hm : 0 < m)
    (hmin : ∀ k, k < m → 3 ≤ t k)
    (hdesc : ∀ k, k+1 < m → t (k+1) ≤ t k)
    (hstart : t 0 ≤ len 0)
    (hstep : ∀ k, k < m → t k ≤ len k → t k ≤ len (k+1)) :
    3 ≤ len m := by
  have h : ∀ k, k < m → t k ≤ len k := by
    intro k
    induction k with
    | zero => intro _; exact hstart
    | succ k ih =>
      intro hk
      have hkm : k < m := by omega
      exact Nat.le_trans (hdesc k hk) (hstep k hkm (ih hkm))
  have hk : m-1 < m := by omega
  have hlast := hstep (m-1) hk (h (m-1) hk)
  have he : m-1+1 = m := by omega
  rw [he] at hlast
  exact Nat.le_trans (hmin (m-1) hk) hlast

-- The L=3 unit-domain obstruction.  The two indicators factor through
-- opposite CRT groups; changing a chosen B coordinate to a unit produces
-- a first frequency, which can be lowered by the two-orbit-sum property.
theorem three_grade_obstruction {A B : Type}
    (unitA : A → Prop) (unitB : B → Prop)
    (u : B → Prop) (v : A → Prop) (len : A → B → Nat)
    (a0 a : A) (b0 b1 : B)
    (ha : unitA a) (hb : unitB b1)
    (hu : u b0) (hv : v a0)
    (hgrade : ∀ x y, unitA x ∨ unitB y → 1 ≤ len x y ∧ len x y ≤ 3)
    (huEq : ∀ x y, unitA x ∨ unitB y → (u y ↔ len x y = 3))
    (hvEq : ∀ x y, unitA x ∨ unitB y → (v x ↔ len x y = 2))
    (hlower : len a b1 = 1 → len a b0 ≤ 2) :
    False := by
  have ha0b1 : len a0 b1 = 2 := (hvEq a0 b1 (Or.inr hb)).mp hv
  have hab0 : len a b0 = 3 := (huEq a b0 (Or.inl ha)).mp hu
  have hnu : ¬ u b1 := by
    intro h
    have e := (huEq a0 b1 (Or.inr hb)).mp h
    omega
  have hnv : ¬ v a := by
    intro h
    have e := (hvEq a b0 (Or.inl ha)).mp h
    omega
  have hno2 : len a b1 ≠ 2 := by
    intro h
    exact hnv ((hvEq a b1 (Or.inl ha)).mpr h)
  have hno3 : len a b1 ≠ 3 := by
    intro h
    exact hnu ((huEq a b1 (Or.inl ha)).mpr h)
  obtain ⟨hlo,hhi⟩ := hgrade a b1 (Or.inl ha)
  have hfirst : len a b1 = 1 := by omega
  have hlow := hlower hfirst
  omega

end UnitAnchoredMixedTransport100

#print axioms UnitAnchoredMixedTransport100.inactive_no_jump
#print axioms UnitAnchoredMixedTransport100.two_jump_forces_first_third
#print axioms UnitAnchoredMixedTransport100.type_a_threshold
#print axioms UnitAnchoredMixedTransport100.crossed_pattern
#print axioms UnitAnchoredMixedTransport100.type_b_second_fourth
#print axioms UnitAnchoredMixedTransport100.type_b_only_one_to_three
#print axioms UnitAnchoredMixedTransport100.first_departure_threshold
#print axioms UnitAnchoredMixedTransport100.descending_transport
#print axioms UnitAnchoredMixedTransport100.three_grade_obstruction
