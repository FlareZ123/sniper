universe u

inductive Tag where
  | none
  | s (k : Nat)
  | t (k : Nat)
  deriving DecidableEq, Repr

namespace Tag

def swap : Tag → Tag
  | .none => .none
  | .s k => .t k
  | .t k => .s k

theorem swap_involutive (a : Tag) : swap (swap a) = a := by
  cases a <;> rfl

def isS : Tag → Prop
  | .s _ => True
  | _ => False

def isT : Tag → Prop
  | .t _ => True
  | _ => False

theorem swap_none (a : Tag) : swap a = .none ↔ a = .none := by
  cases a <;> simp [swap]

theorem swap_isS (a : Tag) : isS (swap a) ↔ isT a := by
  cases a <;> simp [swap, isS, isT]

theorem swap_isT (a : Tag) : isT (swap a) ↔ isS a := by
  cases a <;> simp [swap, isS, isT]

theorem swap_one_exclusions (a : Tag) :
    (swap a ≠ .s 1 ∧ swap a ≠ .t 1) ↔ (a ≠ .s 1 ∧ a ≠ .t 1) := by
  cases a <;> simp [swap]

end Tag

structure Decoration (V : Type u) where
  tag : V → Tag
  sibling : V → V → Prop
  leaf : V → Prop
  parent : V → V
  isolated : V → Prop

namespace Decoration

def Swapped {V : Type u} (d : Decoration V) : Decoration V :=
  { d with tag := fun v => Tag.swap (d.tag v) }

def Valid {V : Type u} (d : Decoration V) : Prop :=
  (∀ v, d.isolated v → d.tag v ≠ .s 1 ∧ d.tag v ≠ .t 1) ∧
  (∀ u v, d.sibling u v → Tag.isT (d.tag u) ∨ Tag.isT (d.tag v)) ∧
  (∀ v, d.leaf v → d.tag v = .none → Tag.isS (d.tag (d.parent v)))

/--
For a decoration already satisfying Proposition 32, swapping all S/T tags
preserves validity exactly when no leaf is untagged and every sibling pair
contains an S-tagged vertex. The original validity supplies the T-tag side.
-/
theorem swap_valid_iff {V : Type u} (d : Decoration V) (h : Valid d) :
    Valid (Swapped d) ↔
      (∀ v, d.leaf v → d.tag v ≠ .none) ∧
      (∀ u v, d.sibling u v → Tag.isS (d.tag u) ∨ Tag.isS (d.tag v)) := by
  constructor
  · intro hs
    constructor
    · intro v hv
      intro hnone
      have hnone' : (Swapped d).tag v = .none := by
        simpa [Swapped, Tag.swap_none] using hnone
      have hS : Tag.isS (d.tag (d.parent v)) := h.2.2 v hv hnone
      have hT : Tag.isT (d.tag (d.parent v)) :=
        (Tag.swap_isS _).mp (hs.2.2 v hv hnone')
      cases htag : d.tag (d.parent v) <;> simp_all [Tag.isS, Tag.isT]
    · intro u v huv
      have hpair := hs.2.1 u v huv
      rcases hpair with hu | hv
      · exact Or.inl ((Tag.swap_isT _).mp hu)
      · exact Or.inr ((Tag.swap_isT _).mp hv)
  · intro hconditions
    refine ⟨?_, ?_, ?_⟩
    · intro v hv
      exact (Tag.swap_one_exclusions (d.tag v)).mpr (h.1 v hv)
    · intro u v huv
      rcases hconditions.2 u v huv with hu | hv
      · exact Or.inl ((Tag.swap_isT _).mpr hu)
      · exact Or.inr ((Tag.swap_isT _).mpr hv)
    · intro v hv hnone
      have hnone' : d.tag v = .none := by
        simpa [Swapped, Tag.swap_none] using hnone
      exact False.elim (hconditions.1 v hv hnone')

end Decoration


namespace DecorationExamples

open Decoration

def pathDecoration : Decoration (Fin 3) where
  tag := fun v => if v = 1 then .s 2 else .none
  sibling := fun _ _ => False
  leaf := fun v => v = 0 ∨ v = 2
  parent := fun _ => 1
  isolated := fun _ => False

theorem pathDecoration_valid : Valid pathDecoration := by
  refine ⟨?_, ?_, ?_⟩
  · intro v hv
    exact False.elim hv
  · intro u v huv
    exact False.elim huv
  · intro v hv hnone
    simp [pathDecoration, Tag.isS]

theorem path_swap_invalid : ¬ Valid (Swapped pathDecoration) := by
  intro hs
  have hcrit := (swap_valid_iff pathDecoration pathDecoration_valid).mp hs
  have hleaf := hcrit.1 0 (by simp [pathDecoration])
  exact hleaf (by simp [pathDecoration])

def pairDecoration : Decoration (Fin 2) where
  tag := fun _ => .t 2
  sibling := fun u v => u ≠ v
  leaf := fun _ => True
  parent := fun _ => 0
  isolated := fun _ => False

theorem pairDecoration_valid : Valid pairDecoration := by
  refine ⟨?_, ?_, ?_⟩
  · intro v hv
    exact False.elim hv
  · intro u v huv
    exact Or.inl (by simp [pairDecoration, Tag.isT])
  · intro v hv hnone
    simp [pairDecoration] at hnone

theorem pair_swap_invalid : ¬ Valid (Swapped pairDecoration) := by
  intro hs
  have hcrit := (swap_valid_iff pairDecoration pairDecoration_valid).mp hs
  have hpair := hcrit.2 0 1 (by simp [pairDecoration])
  simp [pairDecoration, Tag.isS] at hpair

end DecorationExamples


namespace Tag

theorem no_three_pairwise_opposite (a b c : Tag)
    (habT : isT a ∨ isT b) (habS : isS a ∨ isS b)
    (hacT : isT a ∨ isT c) (hacS : isS a ∨ isS c)
    (hbcT : isT b ∨ isT c) (hbcS : isS b ∨ isS c) : False := by
  cases a <;> cases b <;> cases c <;> simp [isS, isT] at *

end Tag


namespace Decoration

theorem no_three_pairwise_siblings {V : Type u} (d : Decoration V)
    (h : Valid d) (hs : Valid (Swapped d)) {a b c : V}
    (hab : d.sibling a b) (hac : d.sibling a c) (hbc : d.sibling b c) : False := by
  have hc := (swap_valid_iff d h).mp hs
  exact Tag.no_three_pairwise_opposite (d.tag a) (d.tag b) (d.tag c)
    (h.2.1 a b hab) (hc.2 a b hab)
    (h.2.1 a c hac) (hc.2 a c hac)
    (h.2.1 b c hbc) (hc.2 b c hbc)

end Decoration
