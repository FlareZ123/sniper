import Std

namespace PrimitiveFlip48

-- A cyclic translate of a natural coordinate. All uses below are modulo 2*k.
def rot (m u x : Nat) : Nat := (x + u) % m

theorem rot_succ (m u x : Nat) :
    rot m u ((x+1)%m) = (rot m u x + 1)%m := by
  unfold rot
  rw [Nat.mod_add_mod, Nat.mod_add_mod]
  congr 1
  omega

-- An arbitrary proper interval that does not wrap across zero has a unique
-- occupied point whose successor is unoccupied. Rotation must fix that point.
theorem properIntervalNoPeriod (m lo hi u : Nat)
    (hl : lo ≤ hi) (hh : hi+1 < m) (hu : u < m)
    (pres : ∀ x, x < m → ((lo ≤ x ∧ x ≤ hi) ↔
                            (lo ≤ rot m u x ∧ rot m u x ≤ hi))) : u = 0 := by
  have hm : 0 < m := by omega
  have hhi : hi < m := by omega
  have hh1 : ¬ (lo ≤ hi+1 ∧ hi+1 ≤ hi) := by omega
  have hp := (pres hi hhi).mp ⟨hl, Nat.le_refl hi⟩
  have hn := fun h => hh1 ((pres (hi+1) hh).mpr h)
  have hsucc := rot_succ m u hi
  rw [Nat.mod_eq_of_lt hh] at hsucc
  have heq : rot m u hi = hi := by
    apply Classical.byContradiction
    intro hne
    have hb : rot m u hi + 1 ≤ hi := by omega
    have hlt : rot m u hi + 1 < m := by omega
    apply hn
    rw [hsucc, Nat.mod_eq_of_lt hlt]
    omega
  unfold rot at heq
  by_cases hs : hi+u < m
  · rw [Nat.mod_eq_of_lt hs] at heq
    omega
  · have hlt : hi+u-m < m := by omega
    have hsum : hi+u = m+(hi+u-m) := by omega
    rw [hsum, Nat.add_mod, Nat.mod_self, Nat.zero_add, Nat.mod_mod,
      Nat.mod_eq_of_lt hlt] at heq
    omega

-- Literal section: [0,k) × R except remove (0,z) and add (k,z).
def flipSet {R : Type} (z : R) (k x : Nat) (y : R) : Prop :=
    (x < k ∧ (x ≠ 0 ∨ y ≠ z)) ∨ (x = k ∧ y = z)

-- The two lifts of each quotient coordinate x<k differ by k. Exactly one
-- belongs to the modified section, including the flipped distinguished point.
theorem flipSection {R : Type} (z y : R) (k x : Nat) (hx : x < k) :
    flipSet z k x y ↔ ¬ flipSet z k (x+k) y := by
  unfold flipSet
  by_cases h : x=0 <;> by_cases hy : y=z <;> simp_all <;> omega

-- No nontrivial translation of the cyclic factor survives. A permutation f
-- of R that preserves the section together with a rotation must fix z.
-- This is stronger than needed for group translations: no group axioms are
-- assumed here. At k=1 the exact necessary size condition is >=3 elements.
theorem flipNoPeriod {R : Type} (z : R) (k u : Nat) (f : R → R)
    (hk : 0 < k) (hu : u < 2*k)
    (inj : ∀ a b, f a = f b → a=b)
    (surj : ∀ b, ∃ a, f a=b)
    (size : 2 ≤ k ∨ ∃ a b : R, a≠z ∧ b≠z ∧ a≠b)
    (pres : ∀ x, x < 2*k → ∀ y, flipSet z k x y ↔
                                      flipSet z k (rot (2*k) u x) (f y)) :
    u=0 ∧ f z=z := by
  classical
  have hku : k < 2*k := by omega
  have hu0 : u=0 := by
    by_cases h : 2 ≤ k
    · have hproj : ∀ x, x < 2*k →
        ((∃ y, flipSet z k x y) ↔ ∃ y, flipSet z k (rot (2*k) u x) y) := by
          intro x hx
          constructor
          · rintro ⟨y,hy⟩
            exact ⟨f y,(pres x hx y).mp hy⟩
          · rintro ⟨y,hy⟩
            obtain ⟨a,ha⟩ := surj y
            exact ⟨a,(pres x hx a).mpr (ha ▸ hy)⟩
      by_cases hn : ∃ y : R, y ≠ z
      · obtain ⟨w,hw⟩ := hn
        have hs : ∀ x, (∃ y, flipSet z k x y) ↔ (0≤x ∧ x≤k) := by
          intro x
          constructor
          · rintro ⟨y,hy⟩
            unfold flipSet at hy
            omega
          · intro hx
            by_cases hxk : x=k
            · exact ⟨z,Or.inr ⟨hxk,rfl⟩⟩
            · exact ⟨w,Or.inl ⟨by omega,Or.inr hw⟩⟩
        apply properIntervalNoPeriod (2*k) 0 k u (by omega) (by omega) hu
        intro x hx
        rw [← hs, ← hs]
        exact hproj x hx
      · have hall : ∀ y : R, y=z := by
          intro y
          apply Classical.byContradiction
          intro hy
          exact hn ⟨y,hy⟩
        have hs : ∀ x, (∃ y, flipSet z k x y) ↔ (1≤x ∧ x≤k) := by
          intro x
          constructor
          · rintro ⟨y,hy⟩
            rw [hall y] at hy
            unfold flipSet at hy
            simp at hy
            omega
          · intro hx
            by_cases hxk : x=k
            · exact ⟨z,Or.inr ⟨hxk,rfl⟩⟩
            · exact ⟨z,Or.inl ⟨by omega,Or.inl (by omega)⟩⟩
        apply properIntervalNoPeriod (2*k) 1 k u (by omega) (by omega) hu
        intro x hx
        rw [← hs, ← hs]
        exact hproj x hx
    · have hk1 : k=1 := by omega
      have hw : u=0 ∨ u=1 := by omega
      rcases hw with h0|h1
      · exact h0
      · obtain ⟨a,b,ha,hb,hab⟩ := size.resolve_left h
        have pa : flipSet z k 0 a := Or.inl ⟨hk,Or.inr ha⟩
        have pb : flipSet z k 0 b := Or.inl ⟨hk,Or.inr hb⟩
        have hfa := (pres 0 (by omega) a).mp pa
        have hfb := (pres 0 (by omega) b).mp pb
        simp [hk1,h1,rot,flipSet] at hfa hfb
        exact False.elim (hab (inj a b (hfa.trans hfb.symm)))
  refine ⟨hu0,?_⟩
  have hz : flipSet z k k z := Or.inr ⟨rfl,rfl⟩
  have hp := (pres k hku z).mp hz
  simp [hu0,rot,Nat.mod_eq_of_lt hku,flipSet] at hp
  exact hp

#print axioms rot_succ
#print axioms properIntervalNoPeriod
#print axioms flipSection
#print axioms flipNoPeriod
end PrimitiveFlip48
