import Std

namespace Diagram44

variable {α : Type}

/-- Minimum over a nonempty finite list. -/
def minFrom (f : α → Int) (a : α) : List α → Int
  | [] => f a
  | b :: bs => min (f b) (minFrom f a bs)

theorem minFrom_spec (f : α → Int) (a : α) (l : List α) :
    (∀ b ∈ a :: l, minFrom f a l ≤ f b) ∧
      (∃ b ∈ a :: l, minFrom f a l = f b) := by
  induction l with
  | nil => simp [minFrom]
  | cons c cs ih =>
    rcases ih with ⟨hl, b, hb, he⟩
    have hb' : b ∈ a :: c :: cs := by
      simp only [List.mem_cons] at hb ⊢
      rcases hb with h | h
      · exact Or.inl h
      · exact Or.inr (Or.inr h)
    constructor
    · intro d hd
      simp only [List.mem_cons] at hd
      simp only [minFrom]
      rcases hd with h | h | h
      · subst d
        exact Int.le_trans (Int.min_le_right ..) (hl a (by simp))
      · subst d
        exact Int.min_le_left ..
      · exact Int.le_trans (Int.min_le_right ..) (hl d (by simp [h]))
    · by_cases hc : f c ≤ minFrom f a cs
      · exact ⟨c, by simp, by simp [minFrom, Int.min_eq_left hc]⟩
      · have hc' : minFrom f a cs ≤ f c := by omega
        exact ⟨b, hb', by rw [minFrom, Int.min_eq_right hc', he]⟩

/-- Difference-constraint projection: all boundary values satisfying the
    induced pairwise inequalities extend to the entire ambient index type.
    No finiteness of the ambient type is needed, only of the boundary. -/
theorem extend_difference_bounds (w : α → α → Int)
    (tri : ∀ i j k, w i k ≤ w i j + w j k)
    (diag : ∀ i, w i i = 0)
    (a : α) (l : List α) (z : α → Int)
    (boundary : ∀ i ∈ a :: l, ∀ j ∈ a :: l, z j - z i ≤ w i j) :
    ∃ Z : α → Int,
      (∀ i ∈ a :: l, Z i = z i) ∧
      (∀ i j, Z j - Z i ≤ w i j) := by
  let Z := fun j => minFrom (fun i => z i + w i j) a l
  refine ⟨Z, ?_, ?_⟩
  · intro j hj
    obtain ⟨lo, i, hi, he⟩ := minFrom_spec (fun i => z i + w i j) a l
    have hupper := lo j hj
    have hlower := boundary i hi j hj
    have hd := diag j
    change Z j = z j
    change Z j ≤ z j + w j j at hupper
    change Z j = z i + w i j at he
    omega
  · intro i j
    obtain ⟨_, b, hb, he⟩ := minFrom_spec (fun s => z s + w s i) a l
    have hu := (minFrom_spec (fun s => z s + w s j) a l).1 b hb
    have ht := tri b i j
    change Z i = z b + w b i at he
    change Z j ≤ z b + w b j at hu
    omega

/-- Maximal differences satisfy the triangle inequality if each pair has an
    attained maximizing witness (the hypothesis for a finite nonempty family). -/
theorem max_difference_triangle {β : Type} (f : β → α → Int)
    (w : α → α → Int)
    (bound : ∀ b i j, f b j - f b i ≤ w i j)
    (attain : ∀ i j, ∃ b, w i j = f b j - f b i) :
    ∀ i j k, w i k ≤ w i j + w j k := by
  intro i j k
  obtain ⟨b, hb⟩ := attain i k
  have h1 := bound b i j
  have h2 := bound b j k
  omega

end Diagram44
#print axioms Diagram44.minFrom_spec
#print axioms Diagram44.extend_difference_bounds
#print axioms Diagram44.max_difference_triangle
