import Std

namespace PeriodCover

-- The two bitplanes encode the value 1 and 2, respectively.
def plane1 (x : Fin 3) : Bool := x == 1
def plane2 (x : Fin 3) : Bool := x == 2

theorem plane_add_one : ∀ a b : Fin 3,
    plane1 (a+b) = ((!plane1 a && !plane2 a && plane1 b) ||
      (plane1 a && !plane1 b && !plane2 b) || (plane2 a && plane2 b)) := by decide

theorem plane_add_two : ∀ a b : Fin 3,
    plane2 (a+b) = ((!plane1 a && !plane2 a && plane2 b) ||
      (plane2 a && !plane1 b && !plane2 b) || (plane1 a && plane1 b)) := by decide

theorem plane_join_support : ∀ a b : Fin 3,
    ((a+b) != 0) = !((!plane1 a && !plane2 a && !plane1 b && !plane2 b) ||
      (plane1 a && plane2 b) || (plane2 a && plane1 b)) := by decide

theorem plane_neg_one : ∀ a : Fin 3, plane1 (0-a) = plane2 a := by decide
theorem plane_neg_two : ∀ a : Fin 3, plane2 (0-a) = plane1 a := by decide

theorem key_condition : ∀ f a b : Fin 3, f ≠ 0 →
    (2 + f*(a+b) = 0 ↔ a = f-b) := by decide

-- Abstract exact coordinate-by-coordinate upward closure.
abbrev Mask (α : Type) := α → Bool

def clear [DecidableEq α] (i : α) (m : Mask α) : Mask α :=
  fun j => if j=i then false else m j

def step [DecidableEq α] (i : α) (F : Mask α → Prop) (m : Mask α) : Prop :=
  F m ∨ (m i = true ∧ F (clear i m))

def close [DecidableEq α] : List α → (Mask α → Prop) → Mask α → Prop
  | [], F => F
  | i::is, F => step i (close is F)

def reaches (is : List α) (s m : Mask α) : Prop :=
  (∀ j, s j = true → m j = true) ∧ (∀ j, j ∉ is → s j = m j)

theorem close_exact [DecidableEq α] (is : List α) (F : Mask α → Prop) (m : Mask α) :
    close is F m ↔ ∃ s, F s ∧ reaches is s m := by
  induction is generalizing m with
  | nil =>
    constructor
    · intro h
      exact ⟨m, h, fun _ hj => hj, fun _ _ => rfl⟩
    · rintro ⟨s, hs, _, heq⟩
      have hsm : s = m := funext (fun j => heq j (by simp))
      simpa [close, ← hsm] using hs
  | cons i is ih =>
    constructor
    · intro h
      change close is F m ∨ (m i = true ∧ close is F (clear i m)) at h
      rcases h with h | ⟨hi, h⟩
      · rcases (ih m).mp h with ⟨s, hs, hsub, heq⟩
        exact ⟨s, hs, hsub, fun j hj => heq j (fun hj' => hj (List.mem_cons_of_mem _ hj'))⟩
      · rcases (ih (clear i m)).mp h with ⟨s, hs, hsub, heq⟩
        refine ⟨s, hs, ?_, ?_⟩
        · intro j hj
          have h := hsub j hj
          by_cases hji : j=i
          · simp [hji, clear] at h
          · simpa [clear, hji] using h
        · intro j hj
          have hji : j ≠ i := fun e => hj (e ▸ List.mem_cons_self)
          have hj' : j ∉ is := fun hmem => hj (List.mem_cons_of_mem _ hmem)
          simpa [clear, hji] using heq j hj'
    · rintro ⟨s, hs, hsub, heq⟩
      change close is F m ∨ (m i = true ∧ close is F (clear i m))
      by_cases hsi : s i = m i
      · left
        apply (ih m).mpr
        refine ⟨s, hs, hsub, ?_⟩
        intro j hj
        by_cases hji : j=i
        · simpa [hji] using hsi
        · exact heq j (by simp [hji, hj])
      · have hsf : s i = false := by
          cases h : s i with
          | false => rfl
          | true => exact False.elim (hsi (by rw [h, hsub i h]))
        have hmt : m i = true := by
          cases h : m i with
          | true => rfl
          | false => exact False.elim (hsi (hsf.trans h.symm))
        right
        refine ⟨hmt, (ih (clear i m)).mpr ⟨s, hs, ?_, ?_⟩⟩
        · intro j hj
          by_cases hji : j=i
          · simp [hji, hsf] at hj
          · simpa [clear, hji] using hsub j hj
        · intro j hj
          by_cases hji : j=i
          · simp [hji, hsf, clear]
          · simpa [clear, hji] using heq j (by simp [hji, hj])

theorem close_all [DecidableEq α] (is : List α) (all : ∀ j, j ∈ is)
    (F : Mask α → Prop) (m : Mask α) :
    close is F m ↔ ∃ s, F s ∧ ∀ j, s j = true → m j = true := by
  rw [close_exact]
  constructor
  · rintro ⟨s, hs, hsub, _⟩
    exact ⟨s, hs, hsub⟩
  · rintro ⟨s, hs, hsub⟩
    exact ⟨s, hs, hsub, fun j hj => False.elim (hj (all j))⟩

#print axioms plane_add_one
#print axioms plane_join_support
#print axioms key_condition
#print axioms close_exact
#print axioms close_all
end PeriodCover
