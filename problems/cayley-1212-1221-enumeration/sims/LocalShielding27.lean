import Lean

namespace LocalShielding27

variable (f l : Nat → Nat)

def Inside (x a : Nat) : Prop := f a < x ∧ x < l a

def Contains (a b : Nat) : Prop := f a < f b ∧ l b < l a

def Cross (a b : Nat) : Prop :=
  (f a < f b ∧ f b < l a ∧ l a < l b) ∨
  (f b < f a ∧ f a < l b ∧ l b < l a)

theorem common_position_classification
    {a b x : Nat} (_hab : a ≠ b)
    (hf : f a ≠ f b) (hl : l a ≠ l b)
    (ha : Inside f l x a) (hb : Inside f l x b) :
    Contains f l a b ∨ Contains f l b a ∨ Cross f l a b := by
  unfold Inside at ha hb
  unfold Contains Cross
  omega

theorem inside_container {a b x : Nat}
    (h : Contains f l a b) (hx : Inside f l x b) :
    Inside f l x a := by
  unfold Contains at h
  unfold Inside at hx ⊢
  omega

inductive Ancestor (p : Nat → Nat) : Nat → Nat → Prop
  | refl (a : Nat) : Ancestor p a a
  | step {a b : Nat} : Ancestor p (p a) b → Ancestor p a b

variable (m p : Nat → Nat) (k : Nat)

def LocalRule : Prop := ∀ a b, a ≤ k → b < k →
  Cross f l a b → a < p b → ¬ Inside f l (m b) a

def Geometric : Prop := ∀ a b, a ≤ k → b < k →
  Inside f l (m b) a → a < p b → a = b ∨ Contains f l b a

def Shield : Prop := ∀ a b, a ≤ k → b < k →
  Inside f l (m b) a → a < p b → Ancestor p a b

theorem local_to_geometric
    (distinctF : ∀ a b, a ≤ k → b ≤ k → a ≠ b → f a ≠ f b)
    (distinctL : ∀ a b, a ≤ k → b ≤ k → a ≠ b → l a ≠ l b)
    (markerInside : ∀ b, b < k → Inside f l (m b) b)
    (parentMin : ∀ a b, a < k → b ≤ k → Contains f l b a → p a ≤ b)
    (localRule : LocalRule f l m p k) : Geometric f l m p k := by
  intro a b hak hbk hin hlt
  by_cases hab : a = b
  · exact Or.inl hab
  · have hb : b ≤ k := by omega
    have h := common_position_classification f l hab
      (distinctF a b hak hb hab) (distinctL a b hak hb hab) hin (markerInside b hbk)
    rcases h with habc | hbac | hcross
    · have hmin := parentMin b a hbk hak habc
      omega
    · exact Or.inr hbac
    · exact False.elim (localRule a b hak hbk hcross hlt hin)

theorem geom_to_ancestor_aux
    (containsInc : ∀ a b, a ≤ k → b ≤ k → Contains f l a b → b < a)
    (parentContains : ∀ a, a < k → Contains f l (p a) a)
    (parentMin : ∀ a b, a < k → b ≤ k → Contains f l b a → p a ≤ b)
    (parentGt : ∀ a, a < k → a < p a)
    (geom : Geometric f l m p k)
    (a b : Nat) (hak : a ≤ k) (hbk : b < k)
    (hin : Inside f l (m b) a) (hlt : a < p b) : Ancestor p a b := by
  by_cases hab : a = b
  · subst a
    exact Ancestor.refl b
  · have hc : Contains f l b a := (geom a b hak hbk hin hlt).resolve_left hab
    have hble : b ≤ k := by omega
    have hal : a < b := containsInc b a hble hak hc
    have ha : a < k := by omega
    have hpa : p a ≤ b := parentMin a b ha hble hc
    have hpak : p a ≤ k := by omega
    have hcpa := parentContains a ha
    have hpaGt : a < p a := containsInc (p a) a hpak hak hcpa
    apply Ancestor.step
    by_cases hpb : p a = b
    · rw [hpb]
      exact Ancestor.refl b
    · have hpaLt : p a < b := by omega
      have hbp := parentGt b hbk
      have hpBin : p a < p b := by omega
      have hpinside : Inside f l (m b) (p a) := inside_container f l hcpa hin
      exact geom_to_ancestor_aux containsInc parentContains parentMin parentGt geom (p a) b hpak hbk hpinside hpBin
termination_by b - a
decreasing_by omega

theorem local_to_shield
    (distinctF : ∀ a b, a ≤ k → b ≤ k → a ≠ b → f a ≠ f b)
    (distinctL : ∀ a b, a ≤ k → b ≤ k → a ≠ b → l a ≠ l b)
    (markerInside : ∀ b, b < k → Inside f l (m b) b)
    (containsInc : ∀ a b, a ≤ k → b ≤ k → Contains f l a b → b < a)
    (parentContains : ∀ a, a < k → Contains f l (p a) a)
    (parentMin : ∀ a b, a < k → b ≤ k → Contains f l b a → p a ≤ b)
    (parentGt : ∀ a, a < k → a < p a)
    (localRule : LocalRule f l m p k) : Shield f l m p k := by
  intro a b hak hbk hin hlt
  exact geom_to_ancestor_aux f l m p k containsInc parentContains parentMin parentGt
    (local_to_geometric f l m p k distinctF distinctL markerInside parentMin localRule)
    a b hak hbk hin hlt

#print axioms common_position_classification
#print axioms inside_container
#print axioms local_to_geometric
#print axioms geom_to_ancestor_aux
#print axioms local_to_shield

end LocalShielding27
