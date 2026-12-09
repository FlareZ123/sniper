import Std

namespace ClusterOverlap27

structure Interval where
  l : Int
  r : Int
  h : Int

def Valid (a : Interval) : Prop := a.l < a.r

def Separate (a b : Interval) : Prop :=
  a.l ≠ b.l ∧ a.l ≠ b.r ∧ a.r ≠ b.l ∧ a.r ≠ b.r

def Contains (a b : Interval) : Prop := a.l < b.l ∧ b.r < a.r

def Disjoint (a b : Interval) : Prop := a.r < b.l ∨ b.r < a.l

def Cross (a b : Interval) : Prop :=
  (a.l < b.l ∧ b.l < a.r ∧ a.r < b.r) ∨
  (b.l < a.l ∧ a.l < b.r ∧ b.r < a.r)

def Edge (a b : Interval) : Prop :=
  (a.l < b.l ∧ b.l < a.r ∧ a.h ≤ b.h) ∨
  (b.l < a.l ∧ a.l < b.r ∧ b.h ≤ a.h)

 theorem noncross_classification (a b : Interval) (ha : Valid a) (hb : Valid b)
    (hs : Separate a b) (hn : ¬ Cross a b) :
    Contains a b ∨ Contains b a ∨ Disjoint a b := by
  simp only [Valid, Separate, Cross, Contains, Disjoint] at *
  omega

 theorem containment_propagates (a b c : Interval)
    (ha : Valid a) (hb : Valid b) (hc : Valid c)
    (hs : Separate c b) (hab : Cross a b) (hca : Contains c a)
    (hn : ¬ Cross c b) : Contains c b := by
  simp only [Valid, Separate, Cross, Contains] at *
  omega

 theorem no_endpoint_inside (a b : Interval)
    (ha : Valid a) (hb : Valid b) (hs : Separate a b)
    (hn : ¬ Cross a b) (hnc : ¬ Contains a b) :
    ¬ (a.l < b.l ∧ b.l < a.r) ∧ ¬ (a.l < b.r ∧ b.r < a.r) := by
  simp only [Valid, Separate, Cross, Contains] at *
  omega

 theorem clique_order (a b : Interval) (hl : a.l < b.l)
    (hc : Cross a b) : b.l < a.r ∧ a.r < b.r := by
  simp only [Cross] at hc
  omega

 theorem nested_edge (a b : Interval) (hb : Valid b)
    (hc : Contains a b) : Edge a b ↔ a.h ≤ b.h := by
  simp only [Valid, Contains, Edge] at *
  omega

 theorem clique_edge (a b : Interval) (hl : a.l < b.l)
    (hc : Cross a b) : Edge a b ↔ a.h ≤ b.h := by
  simp only [Cross, Edge] at *
  omega

-- A proper color sequence within a crossing clique is strictly decreasing.
 theorem latest_minimum (h : Nat → Int) (P : Nat → Prop) (j : Nat)
    (hm : ∀ i, P i → i ≤ j)
    (hd : ∀ i t, P i → P t → i < t → h t < h i)
    (hj : P j) : ∀ i, P i → h j ≤ h i := by
  intro i hi
  have hle := hm i hi
  by_cases he : i = j
  · subst i; exact Int.le_refl _
  · have hh := hd i j hi hj (by omega)
    omega

 theorem suffix_nonempty (P : Nat → Prop) (j cut : Nat)
    (hm : ∀ i, P i → i ≤ j) (hj : P j) :
    (∃ i, P i ∧ cut < i) ↔ cut < j := by
  constructor
  · rintro ⟨i, hi, hci⟩
    have hle := hm i hi
    omega
  · intro h; exact ⟨j, hj, h⟩

 theorem suffix_minimum (h : Nat → Int) (P : Nat → Prop) (j cut : Nat)
    (hm : ∀ i, P i → i ≤ j)
    (hd : ∀ i t, P i → P t → i < t → h t < h i)
    (hj : P j) (hc : cut < j) :
    (P j ∧ cut < j) ∧ ∀ i, P i ∧ cut < i → h j ≤ h i := by
  refine ⟨⟨hj,hc⟩, ?_⟩
  intro i hi
  exact latest_minimum h P j hm hd hj i hi.1

 theorem last_color_transition (h : Nat → Int) (P : Nat → Prop) (j v : Nat)
    (hm : ∀ i, P i → i ≤ j)
    (hd : ∀ i t, P i → P t → i < t → h t < h i)
    (hj : P j) :
    (∀ i, P i → h v < h i) ↔ h v < h j := by
  constructor
  · intro hs; exact hs j hj
  · intro hs i hi
    have hl := latest_minimum h P j hm hd hj i hi
    omega

 theorem inherited_threshold (x a b : Int) : x < min a b ↔ x < a ∧ x < b := by
  omega

 theorem filtered_list_equivalence {V C : Type} (edge : V → V → Prop)
    (old : V → C → Prop) (fixed : V → Prop) (f : V → C) :
    (∀ v, ¬ fixed v → (old v (f v) ∧ ∀ u, fixed u → edge u v → f u ≠ f v)) ↔
    ((∀ v, ¬ fixed v → old v (f v)) ∧
      (∀ u v, fixed u → ¬ fixed v → edge u v → f u ≠ f v)) := by
  constructor
  · intro h
    refine ⟨?_, ?_⟩
    · intro v hv; exact (h v hv).1
    · intro u v hu hv he; exact (h v hv).2 u hu he
  · rintro ⟨h₁,h₂⟩ v hv
    exact ⟨h₁ v hv, fun u hu he => h₂ u v hu hv he⟩

#print axioms noncross_classification
#print axioms containment_propagates
#print axioms no_endpoint_inside
#print axioms clique_order
#print axioms nested_edge
#print axioms clique_edge
#print axioms latest_minimum
#print axioms suffix_nonempty
#print axioms suffix_minimum
#print axioms last_color_transition
#print axioms inherited_threshold
#print axioms filtered_list_equivalence
end ClusterOverlap27
