import TracePairs9

namespace SeparatorTrace6
open TracePairs9

-- A letter belongs to a group; group zero is a universal dependent clique.
-- Each other group is a dependent clique, distinct nonzero groups commute.
def dep (g : Nat → Nat) (a b : Nat) : Bool :=
  g a == g b || g a == 0 || g b == 0

def cluster (g : Nat → Nat) (i : Nat) (w : List Nat) : List Nat :=
  w.filter (fun a => g a == 0 || g a == i)

theorem dep_refl (g : Nat → Nat) (a : Nat) : dep g a a = true := by
  simp [dep]

theorem dep_symm (g : Nat → Nat) (a b : Nat) : dep g a b = dep g b a := by
  apply Bool.eq_iff_iff.mpr
  simp only [dep, Bool.or_eq_true, beq_iff_eq]
  constructor
  · rintro ((h|h)|h)
    · exact Or.inl (Or.inl h.symm)
    · exact Or.inr h
    · exact Or.inl (Or.inr h)
  · rintro ((h|h)|h)
    · exact Or.inl (Or.inl h.symm)
    · exact Or.inr h
    · exact Or.inl (Or.inr h)

theorem swap_cluster (g : Nat → Nat) (a b i : Nat) (w : List Nat)
    (h : dep g a b = false) : cluster g i (a::b::w) = cluster g i (b::a::w) := by
  have hd : g a ≠ g b ∧ g a ≠ 0 ∧ g b ≠ 0 := by
    simpa [dep, Bool.or_eq_false_iff, and_assoc] using h
  simp only [cluster, List.filter_cons, Bool.or_eq_true, beq_iff_eq]
  split <;> split <;> simp_all

theorem sound_cluster (g : Nat → Nat) (w v : List Nat)
    (h : TraceEq (dep g) w v) : ∀ i, cluster g i w = cluster g i v := by
  induction h with
  | refl => intro i; rfl
  | swap a b w h => intro i; exact swap_cluster g a b i w h
  | cons a h ih =>
      intro i
      simp only [cluster, List.filter_cons]
      have hh := ih i
      simp only [cluster] at hh
      rw [hh]
  | trans h1 h2 ih1 ih2 => intro i; exact (ih1 i).trans (ih2 i)

theorem projection_of_cluster (g : Nat → Nat) (i a b : Nat) (w : List Nat)
    (ha : g a = 0 ∨ g a = i) (hb : g b = 0 ∨ g b = i) :
    projection a b (cluster g i w) = projection a b w := by
  unfold projection cluster
  rw [List.filter_filter]
  apply List.filter_congr
  intro x hx
  apply Bool.and_eq_left_iff_imp.mpr
  intro h
  simp only [Bool.or_eq_true, beq_iff_eq] at h ⊢
  rcases h with h|h
  · subst x; exact ha
  · subst x; exact hb

theorem common_cluster (g : Nat → Nat) (a b : Nat) (h : dep g a b = true) :
    ∃ i, (g a = 0 ∨ g a = i) ∧ (g b = 0 ∨ g b = i) := by
  simp only [dep, Bool.or_eq_true, beq_iff_eq] at h
  rcases h with (h|h)|h
  · exact ⟨g a, Or.inr rfl, Or.inr h.symm⟩
  · exact ⟨g b, Or.inl h, Or.inr rfl⟩
  · exact ⟨g a, Or.inr rfl, Or.inl h⟩

theorem complete_cluster (g : Nat → Nat) (w v : List Nat)
    (h : ∀ i, cluster g i w = cluster g i v) : TraceEq (dep g) w v := by
  apply TracePairs9.complete (dep g) (dep_refl g) (dep_symm g)
  intro a b hab
  obtain ⟨i, ha, hb⟩ := common_cluster g a b hab
  rw [← projection_of_cluster g i a b w ha hb, h i, projection_of_cluster g i a b v ha hb]

theorem trace_iff_clusters (g : Nat → Nat) (w v : List Nat) :
    TraceEq (dep g) w v ↔ ∀ i, cluster g i w = cluster g i v :=
  ⟨sound_cluster g w v, complete_cluster g w v⟩

#print axioms trace_iff_clusters
#print axioms projection_of_cluster
#print axioms common_cluster
end SeparatorTrace6
