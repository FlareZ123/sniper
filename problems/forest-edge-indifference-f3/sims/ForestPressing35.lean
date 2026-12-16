import Std

/-! Independent review of Cooper--Liming--Whitlatch, arXiv:2612.12450v1,
Question 1. F3 is represented literally by residues Fin 3; its arithmetic is
modulo 3. No mathlib dependency. The source's pressing operation uses a
positive pivot, and in F3 the unique positive element is 1. -/
namespace ForestPressing35

abbrev F3 := Fin 3
abbrev Mat (V : Type) := V → V → F3

def Positive (a : F3) : Prop := a ≠ 0 ∧ ∃ x : F3, x * x = a

theorem positive_iff_one : ∀ a : F3, Positive a ↔ a = 1 := by
  unfold Positive
  decide

theorem nz_mul : ∀ a b : F3, a ≠ 0 → b ≠ 0 → a * b ≠ 0 := by decide

theorem switch_diag : ∀ a s : F3, s ≠ 0 → s * a * s = a := by decide

theorem switch_zero : ∀ s t : F3, s * 0 * t = 0 := by decide

theorem switch_edge : ∀ a b s : F3, a ≠ 0 → b ≠ 0 → s ≠ 0 →
    s * a * ((a * b) * s) = b := by decide

theorem switch_flip : ∀ a s t : F3, s * a * t = t * a * s := by decide

theorem switch_eq_zero : ∀ a s t : F3, s ≠ 0 → t ≠ 0 →
    (s * a * t = 0 ↔ a = 0) := by decide

theorem switch_press_scalar : ∀ a b c s t u : F3, u ≠ 0 →
    s * a * t - (s * b * u) * (t * c * u) = s * (a - b * c) * t := by decide

def switch {V : Type} (s : V → F3) (A : Mat V) : Mat V :=
  fun i j => s i * A i j * s j

/-- The source operation on all entries, specialized to positive pivot 1. -/
def press {V : Type} (A : Mat V) (v : V) : Mat V :=
  fun i j => A i j - A i v * A j v

/-- Includes the empty sequence, as usual. All nonempty lists are checked
exactly against Definition 4, with no restriction to full permutations. -/
def Valid {V : Type} (A : Mat V) : List V → Prop
  | [] => True
  | v :: vs => Positive (A v v) ∧ Valid (press A v) vs

def Successful {V : Type} (A : Mat V) : List V → Prop
  | [] => ∀ i j, A i j = 0
  | v :: vs => Positive (A v v) ∧ Successful (press A v) vs

theorem diagonal_invariant {V : Type} (s : V → F3) (A : Mat V)
    (hs : ∀ v, s v ≠ 0) (v : V) : switch s A v v = A v v :=
  switch_diag _ _ (hs v)

theorem press_equivariant {V : Type} (s : V → F3) (A : Mat V)
    (hs : ∀ v, s v ≠ 0) (v : V) :
    press (switch s A) v = switch s (press A v) := by
  funext i j
  exact switch_press_scalar _ _ _ _ _ _ (hs v)

theorem valid_invariant {V : Type} (s : V → F3) (hs : ∀ v, s v ≠ 0)
    (A : Mat V) (vs : List V) : Valid (switch s A) vs ↔ Valid A vs := by
  induction vs generalizing A with
  | nil => rfl
  | cons v vs ih =>
    simp only [Valid, diagonal_invariant s A hs v, press_equivariant s A hs v, ih]

theorem successful_invariant {V : Type} (s : V → F3) (hs : ∀ v, s v ≠ 0)
    (A : Mat V) (vs : List V) : Successful (switch s A) vs ↔ Successful A vs := by
  induction vs generalizing A with
  | nil =>
    simp only [Successful, switch]
    constructor
    · intro h i j
      exact (switch_eq_zero _ _ _ (hs i) (hs j)).mp (h i j)
    · intro h i j
      exact (switch_eq_zero _ _ _ (hs i) (hs j)).mpr (h i j)
  | cons v vs ih =>
    simp only [Successful, diagonal_invariant s A hs v, press_equivariant s A hs v, ih]

/-- A rooted forest presentation on arbitrary vertices: roots have no parent;
all parent edges decrease a natural-valued height. In a finite forest, choose
one root in each component and let height be distance to that root. -/
structure Forest (V : Type) where
  parent : V → Option V
  height : V → Nat
  decreases : ∀ u v, parent v = some u → height u < height v

def Forest.Edge {V : Type} (F : Forest V) (i j : V) : Prop :=
  F.parent j = some i ∨ F.parent i = some j

def Supported {V : Type} (F : Forest V) (A : Mat V) : Prop :=
  (∀ i j, A i j = A j i) ∧
  (∀ i j, i ≠ j → (A i j ≠ 0 ↔ F.Edge i j))

/-- Construct the switching signs by well-founded recursion toward roots. -/
def signs {V : Type} (F : Forest V) (A B : Mat V) (v : V) : F3 :=
  match _h : F.parent v with
  | none => 1
  | some u => (A u v * B u v) * signs F A B u
termination_by F.height v
decreasing_by exact F.decreases _ _ (by assumption)

theorem edge_ne {V : Type} (F : Forest V) {u v : V}
    (h : F.parent v = some u) : u ≠ v := by
  intro e
  subst u
  exact Nat.lt_irrefl _ (F.decreases v v h)

theorem signs_nz {V : Type} (F : Forest V) (A B : Mat V)
    (ha : Supported F A) (hb : Supported F B) (v : V) : signs F A B v ≠ 0 := by
  rw [signs]
  split
  · decide
  · rename_i u h
    have he := edge_ne F h
    have hA := (ha.2 u v he).mpr (Or.inl h)
    have hB := (hb.2 u v he).mpr (Or.inl h)
    exact nz_mul _ _ (nz_mul _ _ hA hB) (signs_nz F A B ha hb u)
termination_by F.height v
decreasing_by exact F.decreases _ _ (by assumption)

theorem child_edge_switch {V : Type} (F : Forest V) (A B : Mat V)
    (ha : Supported F A) (hb : Supported F B) {u v : V}
    (h : F.parent v = some u) : switch (signs F A B) A u v = B u v := by
  have he := edge_ne F h
  have hA := (ha.2 u v he).mpr (Or.inl h)
  have hB := (hb.2 u v he).mpr (Or.inl h)
  have hs : signs F A B v = (A u v * B u v) * signs F A B u := by
    rw [signs, h]
  unfold switch
  rw [hs]
  exact switch_edge _ _ _ hA hB (signs_nz F A B ha hb u)

theorem switch_exists {V : Type} (F : Forest V) (A B : Mat V)
    (ha : Supported F A) (hb : Supported F B)
    (hd : ∀ v, A v v = B v v) :
    ∃ s : V → F3, (∀ v, s v ≠ 0) ∧ switch s A = B := by
  refine ⟨signs F A B, signs_nz F A B ha hb, ?_⟩
  funext i j
  by_cases e : i = j
  · subst j
    exact (diagonal_invariant _ _ (signs_nz F A B ha hb) i).trans (hd i)
  · by_cases hp : F.parent j = some i
    · exact child_edge_switch F A B ha hb hp
    · by_cases hq : F.parent i = some j
      · have rev := child_edge_switch F A B ha hb hq
        calc
          switch (signs F A B) A i j = switch (signs F A B) A j i := by
            unfold switch
            rw [ha.1 i j]
            exact switch_flip _ _ _
          _ = B j i := rev
          _ = B i j := hb.1 j i
      · have hnot : ¬ F.Edge i j := fun h => h.elim hp hq
        have az : A i j = 0 := by
          by_cases hn : A i j = 0
          · exact hn
          · exact False.elim (hnot ((ha.2 i j e).mp hn))
        have bz : B i j = 0 := by
          by_cases hn : B i j = 0
          · exact hn
          · exact False.elim (hnot ((hb.2 i j e).mp hn))
        unfold switch
        rw [az, bz]
        exact switch_zero _ _

/-- Full successful-sequence equivalence for all rooted forest presentations,
all symmetric edge-color assignments with the same support, all fixed vertex
colors, and all finite ordered lists. This is the original Question 1 after
the elementary root/height representation of a finite acyclic graph. -/
theorem forest_edge_indifference {V : Type} (F : Forest V) (A B : Mat V)
    (ha : Supported F A) (hb : Supported F B)
    (hd : ∀ v, A v v = B v v) (vs : List V) :
    (Valid A vs ↔ Valid B vs) ∧ (Successful A vs ↔ Successful B vs) := by
  obtain ⟨s, hs, h⟩ := switch_exists F A B ha hb hd
  rw [← h]
  exact ⟨(valid_invariant s hs A vs).symm, (successful_invariant s hs A vs).symm⟩

#print axioms positive_iff_one
#print axioms switch_press_scalar
#print axioms press_equivariant
#print axioms valid_invariant
#print axioms successful_invariant
#print axioms signs_nz
#print axioms switch_exists
#print axioms forest_edge_indifference

end ForestPressing35
