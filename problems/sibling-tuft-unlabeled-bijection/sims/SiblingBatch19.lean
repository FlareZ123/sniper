import Std

namespace SiblingBatch19

-- The stack is newest-first: cons/tail are append/delete-last in the manuscript.
abbrev Vec (d : Nat) := Fin d → Nat

def total {d : Nat} : List (Vec d) → Vec d
  | [] => fun _ => 0
  | v :: vs => fun i => v i + total vs i

def Nonzero {d : Nat} (v : Vec d) : Prop := ∃ i, 0 < v i

def Valid {d : Nat} (k : Vec d) (xs : List (Vec d)) : Prop :=
  (∀ v ∈ xs, Nonzero v) ∧ (∀ i, total xs i ≤ k i)

def Full {d : Nat} (k : Vec d) (xs : List (Vec d)) : Prop := ∀ i, total xs i = k i

instance {d : Nat} (k : Vec d) (xs : List (Vec d)) : Decidable (Full k xs) :=
  inferInstanceAs (Decidable (∀ i, total xs i = k i))

def toggle {d : Nat} (k : Vec d) (xs : List (Vec d)) : List (Vec d) :=
  if Full k xs then xs.tail else (fun i => k i - total xs i) :: xs

theorem append_full {d : Nat} (k : Vec d) (xs : List (Vec d))
    (h : Valid k xs) : Full k ((fun i => k i - total xs i) :: xs) := by
  intro i
  have hi := h.2 i
  simp [total]
  omega

theorem deficit_nonzero {d : Nat} (k : Vec d) (xs : List (Vec d))
    (h : Valid k xs) (hf : ¬ Full k xs) : Nonzero (fun i => k i - total xs i) := by
  unfold Full at hf
  apply Classical.byContradiction
  intro hn
  apply hf
  intro i
  have hi := h.2 i
  have hzero : ¬ 0 < k i - total xs i := fun hz => hn ⟨i, hz⟩
  omega

theorem tail_deficit {d : Nat} (k : Vec d) (v : Vec d) (vs : List (Vec d))
    (h : Valid k (v :: vs)) (hf : Full k (v :: vs)) : ¬ Full k vs := by
  obtain ⟨i, hi⟩ := h.1 v (by simp)
  intro hf'
  have he := hf i
  have he' := hf' i
  simp [total] at he
  omega

theorem tail_valid {d : Nat} (k : Vec d) (xs : List (Vec d))
    (h : Valid k xs) : Valid k xs.tail := by
  cases xs with
  | nil => exact h
  | cons v vs =>
    constructor
    · intro w hw
      exact h.1 w (List.mem_cons_of_mem v hw)
    · intro i
      have hi := h.2 i
      simp [total] at hi
      simp only [List.tail_cons]
      omega

theorem toggle_valid {d : Nat} (k : Vec d) (xs : List (Vec d))
    (h : Valid k xs) : Valid k (toggle k xs) := by
  unfold toggle
  split
  · exact tail_valid k xs h
  · rename_i hf
    constructor
    · intro v hv
      simp only [List.mem_cons] at hv
      rcases hv with rfl | hv
      · exact deficit_nonzero k xs h hf
      · exact h.1 v hv
    · intro i
      exact Nat.le_of_eq (append_full k xs h i)

theorem toggle_involutive {d : Nat} (k : Vec d) (xs : List (Vec d))
    (h : Valid k xs) : toggle k (toggle k xs) = xs := by
  by_cases hf : Full k xs
  · simp only [toggle, ite_eq_left hf]
    cases xs with
    | nil => simp [hf]
    | cons v vs =>
      have hn := tail_deficit k v vs h hf
      have he : (fun i => k i - total vs i) = v := by
        funext i
        have hi := hf i
        simp [total] at hi
        omega
      simp [hn, he]
  · have hf' := append_full k xs h
    simp [toggle, hf, hf']

theorem toggle_fixed_iff {d : Nat} (k : Vec d) (xs : List (Vec d))
    (_h : Valid k xs) : toggle k xs = xs ↔ xs = [] ∧ ∀ i, k i = 0 := by
  constructor
  · intro he
    by_cases hf : Full k xs
    · cases xs with
      | nil => exact ⟨rfl, fun i => (hf i).symm⟩
      | cons v vs =>
        simp [toggle, hf] at he
    · have he' := congrArg List.length he
      simp [toggle, hf] at he'
  · rintro ⟨rfl, hk⟩
    have hf : Full k [] := fun i => (hk i).symm
    simp [toggle, hf]

theorem toggle_changes_parity {d : Nat} (k : Vec d) (xs : List (Vec d))
    (hn : toggle k xs ≠ xs) : (toggle k xs).length % 2 ≠ xs.length % 2 := by
  by_cases hf : Full k xs
  · cases xs with
    | nil => exact False.elim (hn (by simp [toggle,hf]))
    | cons v vs => simp only [toggle,ite_eq_left hf,List.tail_cons,List.length_cons]; omega
  · simp only [toggle,ite_eq_right hf,List.length_cons]; omega

-- In the first manuscript, cap = floor(q / w) and residual bare mass = q - w*u.
-- The following checks that the two branch operations preserve exact q.
theorem bare_refill {q w u : Nat} (_hw : 0 < w) (hu : u ≤ q / w) :
    let b := q - w*u
    let k := q / w
    w * (k-u) ≤ b ∧ (b - w*(k-u)) + w*k = q := by
  dsimp
  have hk : w * (q / w) ≤ q := by
    rw [Nat.mul_comm]
    exact Nat.div_mul_le_self q w
  have hu' : w*u ≤ w*(q/w) := Nat.mul_le_mul_left w hu
  have hh : w*(q/w-u) = w*(q/w)-w*u := Nat.mul_sub_left_distrib w (q/w) u
  rw [hh]
  omega

theorem capacity_blocks_fit {m w u : Nat} (hw : 0 < w) (hu : u ≤ m / w) :
    w*u ≤ m ∧ w*(m/w-u) ≤ m-w*u ∧
      m - (w*u + w*(m/w-u)) < w := by
  have hk : w*(m/w) ≤ m := by rw [Nat.mul_comm]; exact Nat.div_mul_le_self m w
  have hu' : w*u ≤ w*(m/w) := Nat.mul_le_mul_left w hu
  have hh : w*(m/w-u) = w*(m/w)-w*u := Nat.mul_sub_left_distrib w (m/w) u
  have hr := Nat.mod_add_div m w
  have hlt := Nat.mod_lt m hw
  rw [hh]
  omega

-- Coordinate permutations represent all possible re-labellings of a patch
-- quotient or of its maximal twin classes. Surjectivity suffices for the
-- branch condition; injectivity is not needed for the algebraic identity.
def reindex {d : Nat} (sigma : Fin d → Fin d) (v : Vec d) : Vec d :=
  fun i => v (sigma i)

theorem total_reindex {d : Nat} (sigma : Fin d → Fin d) (xs : List (Vec d)) (i : Fin d) :
    total (xs.map (reindex sigma)) i = total xs (sigma i) := by
  induction xs with
  | nil => rfl
  | cons v vs ih => simp [total, reindex, ih]

theorem full_reindex_iff {d : Nat} (sigma : Fin d → Fin d)
    (hs : ∀ j, ∃ i, sigma i = j) (k : Vec d) (xs : List (Vec d)) :
    Full (reindex sigma k) (xs.map (reindex sigma)) ↔ Full k xs := by
  constructor
  · intro h j
    obtain ⟨i, hi⟩ := hs j
    have he := h i
    rw [total_reindex] at he
    simpa [reindex, hi] using he
  · intro h i
    rw [total_reindex]
    exact h (sigma i)

theorem toggle_reindex {d : Nat} (sigma : Fin d → Fin d)
    (hs : ∀ j, ∃ i, sigma i = j) (k : Vec d) (xs : List (Vec d)) :
    toggle (reindex sigma k) (xs.map (reindex sigma)) = (toggle k xs).map (reindex sigma) := by
  have he := full_reindex_iff sigma hs k xs
  by_cases hf : Full k xs
  · have hf' := he.mpr hf
    simp only [toggle, ite_eq_left hf, ite_eq_left hf']
    cases xs <;> rfl
  · have hf' : ¬ Full (reindex sigma k) (xs.map (reindex sigma)) := fun h => hf (he.mp h)
    simp only [toggle, ite_eq_right hf, ite_eq_right hf', List.map_cons]
    congr 1
    funext i
    simp [reindex, total_reindex]

-- If the invariant q and token mass are zero at a patch, all bare and
-- token counts are zero, and conversely. This is the exact nonemptiness
-- criterion needed for both interpretations of the signed space.
theorem weighted_patch_nonempty {b u v w z : Nat} (hw : 0 < w) (hz : 0 < z) :
    0 < b + u + v ↔ 0 < b + w*u + z*v := by
  have hu : u ≤ w*u := by
    simpa using Nat.mul_le_mul_right u (show 1 ≤ w by omega)
  have hv : v ≤ z*v := by
    simpa using Nat.mul_le_mul_right v (show 1 ≤ z by omega)
  constructor
  · omega
  · intro hh
    by_cases h : 0 < b + u + v
    · exact h
    · have h1 : b = 0 := by omega
      have h2 : u = 0 := by omega
      have h3 : v = 0 := by omega
      simp [h1,h2,h3] at hh

#print axioms toggle_valid
#print axioms toggle_involutive
#print axioms toggle_fixed_iff
#print axioms toggle_changes_parity
#print axioms bare_refill
#print axioms capacity_blocks_fit
#print axioms toggle_reindex
#print axioms weighted_patch_nonempty
end SiblingBatch19
