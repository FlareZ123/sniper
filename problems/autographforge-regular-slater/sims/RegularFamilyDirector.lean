import Std

namespace RegularFamilyDirector
inductive V (h : Nat) where
  | cell (i j : Fin 3)
  | hub (j : Fin 3) (a : Fin (h+2))
  deriving DecidableEq

def Adj {h : Nat} : V h → V h → Prop
  | .cell i j, .cell k l => i = k ∧ j ≠ l
  | .cell _ j, .hub l _ => j = l
  | .hub j _, .cell _ l => j = l
  | .hub j a, .hub l b => j = l ∧ a ≠ b

inductive Reach {h : Nat} : Nat → V h → V h → Prop where
  | refl (r : Nat) (u : V h) : Reach r u u
  | step {r : Nat} {u w v : V h} : Adj u w → Reach r w v → Reach (r+1) u v

theorem simple (h : Nat) : (∀ u : V h, ¬ Adj u u) ∧ (∀ u v : V h, Adj u v ↔ Adj v u) := by
  constructor
  · intro u; cases u <;> simp [Adj]
  · intro u v; cases u <;> cases v <;> simp [Adj, eq_comm]

theorem reach1 {h : Nat} (u v : V h) : Reach 1 u v ↔ u = v ∨ Adj u v := by
  constructor
  · intro hr; cases hr with
    | refl => exact Or.inl rfl
    | step ha hz => cases hz; exact Or.inr ha
  · rintro (rfl | ha)
    · exact .refl _ _
    · exact .step ha (.refl 0 _)

theorem cell_far {h : Nat} {i j k l : Fin 3} (hi : i ≠ k) (hj : j ≠ l) :
    ¬ Reach 2 (V.cell i j : V h) (.cell k l) := by
  intro hr
  cases hr with
  | refl => exact hi rfl
  | step ha hr =>
    rename_i w
    have hb := (reach1 w (.cell k l)).mp hr
    cases w <;> simp [Adj] at ha hb <;> grind

theorem hub_far {h : Nat} {j l : Fin 3} {a b : Fin (h+2)} (hj : j ≠ l) :
    ¬ Reach 2 (V.hub j a) (.hub l b) := by
  intro hr
  cases hr with
  | refl => exact hj rfl
  | step ha hr =>
    rename_i w
    have hb := (reach1 w (.hub l b)).mp hr
    cases w <;> simp [Adj] at ha hb <;> grind

theorem cell_not_row {h : Nat} {i j k l : Fin 3} (hi : i ≠ k) :
    ¬ Reach 1 (V.cell i j : V h) (.cell k l) := by
  rw [reach1]; simp [Adj, hi]

theorem hub_not_col_cell {h : Nat} {j k l : Fin 3} {a : Fin (h+2)} (hj : j ≠ l) :
    ¬ Reach 1 (V.hub j a) (.cell k l) := by
  rw [reach1]; simp [Adj, hj]

theorem cell_not_col_hub {h : Nat} {i j l : Fin 3} {b : Fin (h+2)} (hj : j ≠ l) :
    ¬ Reach 1 (V.cell i j) (.hub l b) := by
  rw [reach1]; simp [Adj, hj]

theorem hub_not_col {h : Nat} {j l : Fin 3} {a b : Fin (h+2)} (hj : j ≠ l) :
    ¬ Reach 1 (V.hub j a) (.hub l b) := by
  rw [reach1]; simp [Adj, hj]

theorem third : ∀ i j : Fin 3, ∃ k : Fin 3, k ≠ i ∧ k ≠ j := by decide

theorem two_other : ∀ i : Fin 3, ∃ k l : Fin 3, k ≠ i ∧ l ≠ i ∧ k ≠ l := by decide

theorem pair_misses {h : Nat} (x y : V h) :
    ∃ u v : V h, u ≠ v ∧ ¬ Reach 2 x u ∧ ¬ Reach 1 y u ∧ ¬ Reach 2 x v ∧ ¬ Reach 1 y v := by
  cases x with
  | cell i j =>
    cases y with
    | cell k l =>
      obtain ⟨r, hri, hrk⟩ := third i k
      obtain ⟨c,d,hcj,hdj,hcd⟩ := two_other j
      exact ⟨.cell r c, .cell r d, by simp [hcd], cell_far (Ne.symm hri) (Ne.symm hcj),
        cell_not_row (Ne.symm hrk), cell_far (Ne.symm hri) (Ne.symm hdj), cell_not_row (Ne.symm hrk)⟩
    | hub k a =>
      obtain ⟨c,hcj,hck⟩ := third j k
      obtain ⟨r,s,hri,hsi,hrs⟩ := two_other i
      exact ⟨.cell r c, .cell s c, by simp [hrs], cell_far (Ne.symm hri) (Ne.symm hcj),
        hub_not_col_cell (Ne.symm hck), cell_far (Ne.symm hsi) (Ne.symm hcj), hub_not_col_cell (Ne.symm hck)⟩
  | hub j a =>
    cases y with
    | cell i k =>
      obtain ⟨c,hcj,hck⟩ := third j k
      exact ⟨.hub c ⟨0,by omega⟩, .hub c ⟨1,by omega⟩, by simp, hub_far (Ne.symm hcj),
        cell_not_col_hub (Ne.symm hck), hub_far (Ne.symm hcj), cell_not_col_hub (Ne.symm hck)⟩
    | hub k b =>
      obtain ⟨c,hcj,hck⟩ := third j k
      exact ⟨.hub c ⟨0,by omega⟩, .hub c ⟨1,by omega⟩, by simp, hub_far (Ne.symm hcj),
        hub_not_col (Ne.symm hck), hub_far (Ne.symm hcj), hub_not_col (Ne.symm hck)⟩

theorem no_three {h : Nat} (x y z : V h) : ¬ ∀ v : V h, Reach 2 x v ∨ Reach 1 y v ∨ z = v := by
  intro hc
  obtain ⟨u,v,huv,hu2,hu1,hv2,hv1⟩ := pair_misses x y
  have hzu : z = u := (hc u).resolve_left hu2 |>.resolve_left hu1
  have hzv : z = v := (hc v).resolve_left hv2 |>.resolve_left hv1
  exact huv (hzu.symm.trans hzv)

theorem reach_mono {h r : Nat} {u v : V h} (hr : Reach r u v) : Reach (r+1) u v := by
  induction hr with
  | refl => exact .refl _ _
  | step ha _ ih => exact .step ha ih

theorem all_pairs_radius_three {h : Nat} (x y : V h) : Reach 3 x y := by
  cases x with
  | cell i j =>
    cases y with
    | cell k l =>
      by_cases hj : j = l
      · subst l
        exact reach_mono (.step (show Adj (.cell i j : V h) (.hub j ⟨0, by omega⟩) by simp [Adj])
          (.step (show Adj (.hub j ⟨0, by omega⟩ : V h) (.cell k j) by simp [Adj]) (.refl 0 _)))
      · exact .step (show Adj (.cell i j : V h) (.cell i l) by simp [Adj,hj])
          (.step (show Adj (.cell i l : V h) (.hub l ⟨0,by omega⟩) by simp [Adj])
          (.step (show Adj (.hub l ⟨0,by omega⟩ : V h) (.cell k l) by simp [Adj]) (.refl 0 _)))
    | hub l b =>
      by_cases hj : j = l
      · subst l; exact .step (show Adj (.cell i j : V h) (.hub j b) by simp [Adj]) (.refl 2 _)
      · exact .step (show Adj (.cell i j : V h) (.cell i l) by simp [Adj,hj])
          (.step (show Adj (.cell i l : V h) (.hub l b) by simp [Adj]) (.refl 1 _))
  | hub j a =>
    cases y with
    | cell k l =>
      by_cases hj : j = l
      · subst l; exact .step (show Adj (.hub j a : V h) (.cell k j) by simp [Adj]) (.refl 2 _)
      · exact .step (show Adj (.hub j a : V h) (.cell k j) by simp [Adj])
          (.step (show Adj (.cell k j : V h) (.cell k l) by simp [Adj,hj]) (.refl 1 _))
    | hub l b =>
      by_cases hj : j = l
      · subst l
        by_cases hab : a = b
        · subst b; exact .refl _ _
        · exact .step (show Adj (.hub j a : V h) (.hub j b) by simp [Adj,hab]) (.refl 2 _)
      · exact .step (show Adj (.hub j a : V h) (.cell 0 j) by simp [Adj])
          (.step (show Adj (.cell 0 j : V h) (.cell 0 l) by simp [Adj,hj])
          (.step (show Adj (.cell 0 l : V h) (.hub l b) by simp [Adj]) (.refl 0 _)))

#print axioms simple
#print axioms cell_far
#print axioms hub_far
#print axioms pair_misses
#print axioms no_three
#print axioms all_pairs_radius_three
end RegularFamilyDirector
