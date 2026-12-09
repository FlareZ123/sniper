import Std

namespace CycleIntersection17

universe u
variable {Q : Type u}

def Overlap (R : Q → Q → Prop) (a b : Q) : Prop :=
  ∃ x, R x a ∧ R x b

def Proper (R : Q → Q → Prop) : Prop :=
  ∀ x a, R x a → x ≠ a

def Compatible (R S : Q → Q → Prop) : Prop :=
  ∀ a b, a ≠ b → ¬ (Overlap R a b ∧ Overlap S a b)

theorem join_iff (R S : Q → Q → Prop) (hR : Proper R) (hS : Proper S)
    (fallback : ∀ x y : Q, ∃ z, z ≠ x ∧ z ≠ y) :
    Compatible R S ↔ ∃ f : Q → Q → Q,
      (∀ x y, f x y ≠ x ∧ f x y ≠ y) ∧
      (∀ x y a, R x a → S y a → f x y = a) := by
  classical
  constructor
  · intro hc
    have H (x y : Q) : ∃ z : Q, (z ≠ x ∧ z ≠ y) ∧
        (∀ a, R x a → S y a → z = a) := by
      by_cases hw : ∃ a, R x a ∧ S y a
      · obtain ⟨a, ha, hs⟩ := hw
        refine ⟨a, ⟨(hR x a ha).symm, (hS y a hs).symm⟩, ?_⟩
        intro b hb ht
        by_cases hab : a = b
        · exact hab
        · exact False.elim (hc a b hab ⟨⟨x, ha, hb⟩, ⟨y, hs, ht⟩⟩)
      · obtain ⟨z, hx, hy⟩ := fallback x y
        refine ⟨z, ⟨hx, hy⟩, ?_⟩
        intro a ha hs
        exact False.elim (hw ⟨a, ha, hs⟩)
    exact ⟨fun x y => Classical.choose (H x y),
      fun x y => (Classical.choose_spec (H x y)).1,
      fun x y a => (Classical.choose_spec (H x y)).2 a⟩
  · rintro ⟨f, _, hf⟩ a b hab ⟨⟨x, ha, hb⟩, ⟨y, hs, ht⟩⟩
    exact hab ((hf x y a ha hs).symm.trans (hf x y b hb ht))

def Step (R : Q → Q → Prop) (f : Q → Q → Q) (b c : Q) : Prop :=
  b ≠ c ∧ ∃ x, R x b ∧ f x c ≠ b

def Blocks (T : Q → Q → Prop) (c b : Q) : Prop := b ≠ c ∧ ¬ T b c

theorem step_subset_iff (R T : Q → Q → Prop) (hR : Proper R)
    (fallback : ∀ x y : Q, ∃ z, z ≠ x ∧ z ≠ y) :
    Compatible R (Blocks T) ↔ ∃ f : Q → Q → Q,
      (∀ x y, f x y ≠ x ∧ f x y ≠ y) ∧
      (∀ b c, Step R f b c → T b c) := by
  classical
  have hB : Proper (Blocks T) := fun c b h => h.1.symm
  rw [join_iff R (Blocks T) hR hB fallback]
  constructor
  · rintro ⟨f, hp, hf⟩
    refine ⟨f, hp, ?_⟩
    rintro b c ⟨hbc, x, hx, hmiss⟩
    by_cases ht : T b c
    · exact ht
    · exact False.elim (hmiss (hf x c b hx ⟨hbc, ht⟩))
  · rintro ⟨f, hp, hf⟩
    refine ⟨f, hp, ?_⟩
    rintro x c b hx ⟨hbc, ht⟩
    by_cases hh : f x c = b
    · exact hh
    · exact False.elim (ht (hf b c ⟨hbc, x, hx, hh⟩))

theorem graph_suffices (R S T : Q → Q → Prop) (hR : Proper R) (hS : Proper S)
    (same : ∀ a b, a ≠ b → (Overlap R a b ↔ Overlap S a b))
    (fallback : ∀ x y : Q, ∃ z, z ≠ x ∧ z ≠ y) :
    (∃ f : Q → Q → Q, (∀ x y, f x y ≠ x ∧ f x y ≠ y) ∧
      (∀ b c, Step R f b c → T b c)) ↔
    (∃ f : Q → Q → Q, (∀ x y, f x y ≠ x ∧ f x y ≠ y) ∧
      (∀ b c, Step S f b c → T b c)) := by
  rw [← step_subset_iff R T hR fallback, ← step_subset_iff S T hS fallback]
  constructor
  · intro hc a b hab h
    exact hc a b hab ⟨(same a b hab).mpr h.1, h.2⟩
  · intro hc a b hab h
    exact hc a b hab ⟨(same a b hab).mp h.1, h.2⟩

theorem step_mono (R S : Q → Q → Prop) (f : Q → Q → Q)
    (h : ∀ x b, R x b → S x b) : ∀ b c, Step R f b c → Step S f b c := by
  rintro b c ⟨hbc, x, hx, hm⟩
  exact ⟨hbc, x, h x b hx, hm⟩

#print axioms join_iff
#print axioms step_subset_iff
#print axioms graph_suffices
#print axioms step_mono

end CycleIntersection17
