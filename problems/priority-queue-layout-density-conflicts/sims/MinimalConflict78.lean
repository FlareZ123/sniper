import Std

namespace MinimalConflict78
abbrev Color := Fin 3
abbrev Relation := Nat → Color → Nat → Color → Prop
abbrev Word := Nat → Color

def Conflict (R : Relation) (f : Word) (m i j : Nat) : Prop :=
  i < j ∧ j < m ∧ R i (f i) j (f j)

def Shortest (R : Relation) (f : Word) (m i j : Nat) : Prop :=
  Conflict R f m i j ∧
  ∀ a b, Conflict R f m a b → j-i ≤ b-a

theorem exists_shortest (R : Relation) (f : Word) (m i j : Nat)
    (h : Conflict R f m i j) : ∃ a b, Shortest R f m a b := by
  have aux : ∀ g : Nat, (∃ a b, Conflict R f m a b ∧ b-a = g) →
      ∃ a b, Shortest R f m a b := by
    intro g
    induction g using Nat.strongRecOn with
    | ind g ih =>
      intro hg
      obtain ⟨a,b,hab,heq⟩ := hg
      by_cases hmin : ∀ c d, Conflict R f m c d → b-a ≤ d-c
      · exact ⟨a,b,hab,hmin⟩
      · obtain ⟨c,hc⟩ := Classical.not_forall.mp hmin
        obtain ⟨d,hd⟩ := Classical.not_forall.mp hc
        obtain ⟨hcd,hdc⟩ := Classical.not_imp.mp hd
        exact ih (d-c) (by omega) ⟨c,d,hcd,rfl⟩
  exact aux (j-i) ⟨i,j,h,rfl⟩

theorem no_shorter_left (R : Relation) (f : Word) (m i j k : Nat)
    (h : Shortest R f m i j) (hik : i < k) (hkj : k < j) :
    ¬ R i (f i) k (f k) := by
  intro hbad
  have hk : Conflict R f m i k := ⟨hik, Nat.lt_trans hkj h.1.2.1,hbad⟩
  have := h.2 i k hk
  omega

theorem no_shorter_right (R : Relation) (f : Word) (m i j k : Nat)
    (h : Shortest R f m i j) (hik : i < k) (hkj : k < j) :
    ¬ R k (f k) j (f j) := by
  intro hbad
  have hk : Conflict R f m k j := ⟨hkj,h.1.2.1,hbad⟩
  have := h.2 k j hk
  omega

theorem third_unique (x y a b : Color) (hxy : x ≠ y)
    (hax : a ≠ x) (hay : a ≠ y) (hbx : b ≠ x) (hby : b ≠ y) : a = b := by
  apply Fin.ext
  have hxyv : x.val ≠ y.val := fun h => hxy (Fin.ext h)
  have haxv : a.val ≠ x.val := fun h => hax (Fin.ext h)
  have hayv : a.val ≠ y.val := fun h => hay (Fin.ext h)
  have hbxv : b.val ≠ x.val := fun h => hbx (Fin.ext h)
  have hbyv : b.val ≠ y.val := fun h => hby (Fin.ext h)
  have hx := x.isLt
  have hy := y.isLt
  have ha := a.isLt
  have hb := b.isLt
  omega

-- A compiled pattern is specified by its two endpoint literals and a
-- deterministic pair of distinct excluded middle colors at each position.
abbrev Witness := Nat → Color → Nat → Color → Nat → Color

def TW (R : Relation) (X Y : Witness) : Prop :=
  ∀ i c j d k, i < k → k < j → R i c j d →
    X i c j d k ≠ Y i c j d k ∧
    R i c k (X i c j d k) ∧ R k (Y i c j d k) j d

def Matches (R : Relation) (X Y : Witness) (f : Word) (m i j : Nat) : Prop :=
  Conflict R f m i j ∧ ∀ k, i < k → k < j →
    f k ≠ X i (f i) j (f j) k ∧ f k ≠ Y i (f i) j (f j) k

theorem shortest_matches (R : Relation) (X Y : Witness) (f : Word)
    (m i j : Nat) (hw : TW R X Y) (h : Shortest R f m i j) :
    Matches R X Y f m i j := by
  refine ⟨h.1, ?_⟩
  intro k hik hkj
  have hmid := hw i (f i) j (f j) k hik hkj h.1.2.2
  constructor
  · intro heq
    have hb := hmid.2.1
    rw [← heq] at hb
    exact no_shorter_left R f m i j k h hik hkj hb
  · intro heq
    have hb := hmid.2.2
    rw [← heq] at hb
    exact no_shorter_right R f m i j k h hik hkj hb

-- Soundness and completeness of position-specific pattern avoidance,
-- including every finite length m and every word.
theorem conflict_iff_pattern (R : Relation) (X Y : Witness) (f : Word)
    (m : Nat) (hw : TW R X Y) :
    (∃ i j, Conflict R f m i j) ↔ ∃ i j, Matches R X Y f m i j := by
  constructor
  · intro h
    obtain ⟨i,j,hij⟩ := h
    obtain ⟨a,b,hab⟩ := exists_shortest R f m i j hij
    exact ⟨a,b,shortest_matches R X Y f m a b hw hab⟩
  · intro h
    obtain ⟨i,j,hij⟩ := h
    exact ⟨i,j,hij.1⟩

-- If two words match the same compiled endpoint pair, all intermediate
-- colors are forced to be equal, so there is at most one literal word.
theorem pattern_unique (R : Relation) (X Y : Witness) (f g : Word)
    (m i j : Nat) (hw : TW R X Y)
    (hf : Matches R X Y f m i j) (hg : Matches R X Y g m i j)
    (hi : f i = g i) (hj : f j = g j) :
    ∀ k, i ≤ k → k ≤ j → f k = g k := by
  intro k hik hkj
  by_cases hk1 : k = i
  · simpa [hk1] using hi
  by_cases hk2 : k = j
  · simpa [hk2] using hj
  have h1 : i < k := by omega
  have h2 : k < j := by omega
  have htw := hw i (f i) j (f j) k h1 h2 hf.1.2.2
  have hfm := hf.2 k h1 h2
  have hgm := hg.2 k h1 h2
  rw [← hi, ← hj] at hgm
  exact third_unique _ _ _ _ htw.1 hfm.1 hfm.2 hgm.1 hgm.2

#print axioms exists_shortest
#print axioms no_shorter_left
#print axioms no_shorter_right
#print axioms third_unique
#print axioms shortest_matches
#print axioms conflict_iff_pattern
#print axioms pattern_unique
end MinimalConflict78
