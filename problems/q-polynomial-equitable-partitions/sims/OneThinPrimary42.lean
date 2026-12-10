import Std

set_option warningAsError true

namespace OneThinPrimary42

inductive Label where
  | theta | eta | xi | zeta
  deriving DecidableEq, Repr

def value (t e x z : Int) : Label -> Int
  | .theta => t
  | .eta => e
  | .xi => x
  | .zeta => z

def residue (r t e x z : Int) (l : Label) : Int := value t e x z l % r

def samePair {A : Type} (f : Label -> A) (a b : Label × Label) : Prop :=
  (f a.1 = f b.1 ∧ f a.2 = f b.2) ∨
  (f a.1 = f b.2 ∧ f a.2 = f b.1)

theorem pair_cancel {A : Type} (f : Label -> A) (a b c : Label)
    (h : samePair f (a,b) (b,c)) : f a = f c := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,_⟩
  · exact h1.trans h2
  · exact h1

theorem pair_refl {A : Type} (f : Label -> A) (a : Label × Label) : samePair f a a :=
  Or.inl ⟨rfl,rfl⟩

theorem pair_symm {A : Type} (f : Label -> A) {a b : Label × Label}
    (h : samePair f a b) : samePair f b a := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem pair_trans {A : Type} (f : Label -> A) {a b c : Label × Label}
    (h : samePair f a b) (k : samePair f b c) : samePair f a c := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩
  · exact Or.inl ⟨h1.trans k1,h2.trans k2⟩
  · exact Or.inr ⟨h1.trans k1,h2.trans k2⟩
  · exact Or.inr ⟨h1.trans k2,h2.trans k1⟩
  · exact Or.inl ⟨h1.trans k2,h2.trans k1⟩

def coarsens {A B : Type} (f : Label -> A) (g : Label -> B) : Prop :=
  ∀ a b, g a = g b -> f a = f b

theorem pair_coarsen {A B : Type} (f : Label -> A) (g : Label -> B)
    (h : coarsens f g) {a b : Label × Label} (k : samePair g a b) : samePair f a b := by
  rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩
  · exact Or.inl ⟨h _ _ k1,h _ _ k2⟩
  · exact Or.inr ⟨h _ _ k1,h _ _ k2⟩

-- If both maps identify theta with xi and eta with zeta, their
-- equivalence relations are comparable: either two pairs or one class.
theorem paired_partitions_comparable {A B : Type} (f : Label -> A) (g : Label -> B)
    (hf1 : f .theta = f .xi) (hf2 : f .eta = f .zeta)
    (hg1 : g .theta = g .xi) (hg2 : g .eta = g .zeta) :
    coarsens f g ∨ coarsens g f := by
  classical
  by_cases hf : f .theta = f .eta
  · left
    intro a b _
    cases a <;> cases b <;> simp_all
  · by_cases hg : g .theta = g .eta
    · right
      intro a b _
      cases a <;> cases b <;> simp_all
    · left
      intro a b hab
      cases a <;> cases b <;> simp_all

-- A punctured two-coordinate product is connected to any anchor with
-- both coordinates nonzero via at most two single-coordinate moves.
theorem punctured_grid_pair {U V A : Type} (u0 ua : U) (v0 va : V)
    (hua : ua ≠ u0) (_hva : va ≠ v0)
    (f : Label -> A) (B : U -> V -> Label × Label)
    (rows : ∀ u v w, (u ≠ u0 ∨ v ≠ v0) -> (u ≠ u0 ∨ w ≠ v0) ->
       samePair f (B u v) (B u w))
    (cols : ∀ u w v, (u ≠ u0 ∨ v ≠ v0) -> (w ≠ u0 ∨ v ≠ v0) ->
       samePair f (B u v) (B w v)) :
    ∀ u v, (u ≠ u0 ∨ v ≠ v0) -> samePair f (B u v) (B ua va) := by
  intro u v hn
  rcases hn with hu | hv
  · exact pair_trans f (rows u v va (Or.inl hu) (Or.inl hu))
      (cols u ua va (Or.inl hu) (Or.inl hua))
  · exact pair_trans f (cols u ua v (Or.inr hv) (Or.inl hua))
      (rows ua v va (Or.inl hua) (Or.inl hua))

-- The exact four witness pairs used in the one-thin-primary proof.
theorem witnesses_force_comparable (p q t e x z : Int)
    (hp1 : samePair (residue p t e x z) (.theta,.eta) (.eta,.xi))
    (hp2 : samePair (residue p t e x z) (.eta,.xi) (.xi,.zeta))
    (hq1 : samePair (residue q t e x z) (.theta,.eta) (.eta,.xi))
    (hq2 : samePair (residue q t e x z) (.eta,.xi) (.xi,.zeta)) :
    coarsens (residue p t e x z) (residue q t e x z) ∨
    coarsens (residue q t e x z) (residue p t e x z) :=
  paired_partitions_comparable _ _ (pair_cancel _ _ _ _ hp1) (pair_cancel _ _ _ _ hp2)
    (pair_cancel _ _ _ _ hq1) (pair_cancel _ _ _ _ hq2)

theorem pair_trace_residue (r t e x z : Int) (a b : Label × Label)
    (h : samePair (residue r t e x z) a b) :
    (value t e x z a.1 + value t e x z a.2) % r =
    (value t e x z b.1 + value t e x z b.2) % r := by
  unfold samePair residue at h
  calc
    _ = (value t e x z a.1 % r + value t e x z a.2 % r) % r := Int.add_emod ..
    _ = (value t e x z b.1 % r + value t e x z b.2 % r) % r := by
      rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
      · rw [h1,h2]
      · rw [h1,h2,Int.add_comm]
    _ = _ := (Int.add_emod ..).symm

theorem small_divisible_digit (r f : Int) (hr : 3 ≤ r) (hf : -2 ≤ f ∧ f ≤ 2)
    (hd : r ∣ f) : f = 0 := by
  obtain ⟨k,hk⟩ := hd
  by_cases h0 : k = 0
  · simp [h0] at hk
    exact hk
  · have hk' : k ≤ -1 ∨ 1 ≤ k := by omega
    rcases hk' with hk' | hk'
    · have hmul := Int.mul_le_mul_of_nonneg_left hk' (by omega : 0 ≤ r)
      simp at hmul
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_left hk' (by omega : 0 ≤ r)
      simp at hmul
      omega

#print axioms pair_cancel
#print axioms pair_trans
#print axioms pair_coarsen
#print axioms paired_partitions_comparable
#print axioms punctured_grid_pair
#print axioms witnesses_force_comparable
#print axioms pair_trace_residue
#print axioms small_divisible_digit

end OneThinPrimary42
