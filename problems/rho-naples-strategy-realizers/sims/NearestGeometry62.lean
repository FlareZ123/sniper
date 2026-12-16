import Std

namespace Naples62

/-- A side-nearest vacant chronological rank; spatial order is loc. -/
def LeftNearest (loc : Nat → Nat) (vac : Nat → Prop) (i j : Nat) : Prop :=
  vac j ∧ loc j < loc i ∧ ∀ z, vac z → ¬ (loc j < loc z ∧ loc z < loc i)

def RightNearest (loc : Nat → Nat) (vac : Nat → Prop) (i j : Nat) : Prop :=
  vac j ∧ loc i < loc j ∧ ∀ z, vac z → ¬ (loc i < loc z ∧ loc z < loc j)

def Nearest (loc : Nat → Nat) (vac : Nat → Prop) (i j : Nat) : Prop :=
  LeftNearest loc vac i j ∨ RightNearest loc vac i j

def Opposite (loc : Nat → Nat) (i j k : Nat) : Prop :=
  (loc j < loc i ∧ loc i < loc k) ∨ (loc k < loc i ∧ loc i < loc j)

theorem two_nearest_opposite (loc : Nat → Nat) (hinj : Function.Injective loc)
    (vac : Nat → Prop) (i j k : Nat) (hjk : j ≠ k)
    (hj : Nearest loc vac i j) (hk : Nearest loc vac i k) :
    Opposite loc i j k := by
  have hne : loc j ≠ loc k := fun he => hjk (hinj he)
  rcases hj with hj | hj <;> rcases hk with hk | hk
  · rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact False.elim (hj.2.2 k hk.1 ⟨hlt, hk.2.1⟩)
    · exact False.elim (hk.2.2 j hj.1 ⟨hgt, hj.2.1⟩)
  · exact Or.inl ⟨hj.2.1, hk.2.1⟩
  · exact Or.inr ⟨hk.2.1, hj.2.1⟩
  · rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact False.elim (hk.2.2 j hj.1 ⟨hj.2.1, hlt⟩)
    · exact False.elim (hj.2.2 k hk.1 ⟨hk.2.1, hgt⟩)

/-- Vacancies in a tight r-token state with leading run a. -/
def TightVac (i r a j : Nat) : Prop := j = i+a ∨ i+r+1 ≤ j

/-- The rank i+a and the next tail rank must be the two side-nearest choices
    in the tight state when a >= 2. At a=1 only the first choice matters. -/
def FullAt (loc : Nat → Nat) (i r : Nat) : Prop :=
  Nearest loc (TightVac i r 1) i (i+1) ∧
  ∀ a, 2 ≤ a → a ≤ r →
    Nearest loc (TightVac i r a) i (i+a) ∧
    Nearest loc (TightVac i r a) i (i+r+1)

theorem full_opposite (loc : Nat → Nat) (hinj : Function.Injective loc)
    (i r a : Nat) (ha : 2 ≤ a) (har : a ≤ r) (h : FullAt loc i r) :
    Opposite loc i (i+a) (i+r+1) := by
  exact two_nearest_opposite loc hinj _ _ _ _ (by omega) (h.2 a ha har).1 (h.2 a ha har).2

/-- Three consecutive fully tight steps are impossible for r >= 3.
    This is the actual rank-location nearest-vacancy obstruction. -/
theorem no_three_full (loc : Nat → Nat) (hinj : Function.Injective loc)
    (i r : Nat) (hr : 3 ≤ r)
    (h0 : FullAt loc i r) (h1 : FullAt loc (i+1) r)
    (h2 : FullAt loc (i+2) r) : False := by
  have o02 := full_opposite loc hinj i r 2 (by omega) (by omega) h0
  have o03 := full_opposite loc hinj i r 3 (by omega) (by omega) h0
  have o1r := full_opposite loc hinj (i+1) r r (by omega) (by omega) h1
  have o13 := full_opposite loc hinj (i+1) r 2 (by omega) (by omega) h1
  have o2a := full_opposite loc hinj (i+2) r (r-1) (by omega) (by omega) h2
  have o2r := full_opposite loc hinj (i+2) r r (by omega) (by omega) h2
  have e1 : i+1+r = i+r+1 := by omega
  have e2 : i+1+r+1 = i+r+2 := by omega
  have e3 : i+1+2 = i+3 := by omega
  have e4 : i+2+(r-1) = i+r+1 := by omega
  have e5 : i+2+r = i+r+2 := by omega
  have e6 : i+2+r+1 = i+r+3 := by omega
  rw [e2,e1] at o1r
  rw [e3,e2] at o13
  rw [e6,e4] at o2a
  rw [e6,e5] at o2r
  have hn01 := h0.1
  have hn02 := (h0.2 2 (by omega) (by omega)).1
  have hv1 : TightVac i r 1 (i+r+1) := Or.inr (by omega)
  have hv2 : TightVac i r 2 (i+r+2) := Or.inr (by omega)
  unfold Opposite at *
  rcases o02 with op | op
  · -- first gap i+2 is left, second tail is right
    have h01 : loc (i+1) < loc (i+r+1) := by
      rcases hn01 with h | h
      · have hh := h.2.1
        omega
      · have hne : loc (i+1) ≠ loc (i+r+1) := fun e => by have := hinj e; omega
        by_cases hh : loc (i+1) < loc (i+r+1)
        · exact hh
        · exact False.elim (h.2.2 (i+r+1) hv1 ⟨op.2, by omega⟩)
    have h03 : loc (i+3) < loc i := by
      rcases o03 with h | h <;> omega
    have h1tail : loc (i+r+2) < loc (i+1) := by
      rcases o1r with h | h <;> omega
    have h13 : loc (i+1) < loc (i+3) := by
      rcases o13 with h | h <;> omega
    have h2tail : loc (i+r+2) > loc (i+2) := by
      rcases o2a with h | h <;> rcases o2r with h' | h' <;> omega
    rcases hn02 with h | h
    · exact h.2.2 (i+r+2) hv2 ⟨by omega, by omega⟩
    · have hh := h.2.1
      omega
  · -- reflected case
    have h01 : loc (i+r+1) < loc (i+1) := by
      rcases hn01 with h | h
      · have hne : loc (i+1) ≠ loc (i+r+1) := fun e => by have := hinj e; omega
        by_cases hh : loc (i+r+1) < loc (i+1)
        · exact hh
        · exact False.elim (h.2.2 (i+r+1) hv1 ⟨by omega, op.1⟩)
      · have hh := h.2.1
        omega
    have h03 : loc i < loc (i+3) := by
      rcases o03 with h | h <;> omega
    have h1tail : loc (i+1) < loc (i+r+2) := by
      rcases o1r with h | h <;> omega
    have h13 : loc (i+3) < loc (i+1) := by
      rcases o13 with h | h <;> omega
    have h2tail : loc (i+r+2) < loc (i+2) := by
      rcases o2a with h | h <;> rcases o2r with h' | h' <;> omega
    rcases hn02 with h | h
    · have hh := h.2.1
      omega
    · exact h.2.2 (i+r+2) hv2 ⟨by omega, by omega⟩

#print axioms two_nearest_opposite
#print axioms full_opposite
#print axioms no_three_full

end Naples62
