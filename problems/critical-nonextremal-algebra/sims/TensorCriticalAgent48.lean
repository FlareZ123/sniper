import Std

/-
Symbolic word/context certificate for the tensor-critical generator construction.
The arbitrary-field linear-algebra and variety arguments, including the probabilistic
associative maximum, are in the manuscript. This file checks the combinatorial
isolation mechanisms, finite-field-independent coefficient extraction as integer
weights, and the explicit invertible middle pairing.
-/
namespace TensorCritical

/-- The prefix before the first marker is uniquely recoverable. -/
theorem prefix_before_marker {α : Type} [DecidableEq α] (a : α)
    {u v u' v' : List α} (hu : a ∉ u) (hu' : a ∉ u')
    (h : u ++ a :: v = u' ++ a :: v') : u = u' ∧ v = v' := by
  have p : (u ++ a :: v).takeWhile (· != a) = u := by
    rw [List.takeWhile_append_of_pos]
    · simp
    · intro b hb
      simp
      intro e
      exact hu (e ▸ hb)
  have p' : (u' ++ a :: v').takeWhile (· != a) = u' := by
    rw [List.takeWhile_append_of_pos]
    · simp
    · intro b hb
      simp
      intro e
      exact hu' (e ▸ hb)
  have he : u = u' := by rw [← p, ← p', h]
  subst u'
  have ht := (List.append_right_inj u).mp h
  exact ⟨rfl, (List.cons.inj ht).2⟩

/-- In a selected target word containing exactly one marker, another marker-started
    word of the same length can contribute only through the same context and word. -/
theorem unique_marker_context {α : Type} [BEq α] [LawfulBEq α] [DecidableEq α]
    (a : α) {u v w u' v' w' : List α}
    (hu : a ∉ u) (hv : a ∉ v) (hw : a ∉ w) (hw' : a ∉ w')
    (hlen : w.length = w'.length)
    (h : u ++ (a :: w) ++ v = u' ++ (a :: w') ++ v') :
    u = u' ∧ w = w' ∧ v = v' := by
  have hc := congrArg (List.count a) h
  rw [List.count_append, List.count_append, List.count_append, List.count_append] at hc
  simp [List.count_eq_zero_of_not_mem hu, List.count_eq_zero_of_not_mem hv,
    List.count_eq_zero_of_not_mem hw, List.count_eq_zero_of_not_mem hw'] at hc
  have hu0 : a ∉ u' := List.not_mem_of_count_eq_zero (by omega)
  have hv0 : a ∉ v' := List.not_mem_of_count_eq_zero (by omega)
  have he : u ++ a :: (w ++ v) = u' ++ a :: (w' ++ v') := by
    simpa [List.append_assoc] using h
  obtain ⟨hpre, hpost⟩ := prefix_before_marker a hu hu0 he
  obtain ⟨hmid, hsuf⟩ := List.append_inj hpost hlen
  exact ⟨hpre, hmid, hsuf⟩

/-- Repeated-half words are never permutations of distinct letters. -/
theorem repeated_half_not_nodup {α : Type} {u : List α} (h : u ≠ []) :
    ¬ (u ++ u).Nodup := by
  cases u with
  | nil => exact False.elim (h rfl)
  | cons a t =>
    simp only [List.cons_append, List.nodup_cons]
    intro hn
    exact hn.1 (List.mem_append.mpr (Or.inr (by simp)))

/-- The odd-length pairing has the same repeated-half exclusion. -/
theorem repeated_half_middle_not_nodup {α : Type} {u : List α} (a : α) (h : u ≠ []) :
    ¬ (u ++ a :: u).Nodup := by
  cases u with
  | nil => exact False.elim (h rfl)
  | cons b t =>
    simp only [List.cons_append, List.nodup_cons]
    intro hn
    exact hn.1 (List.mem_append.mpr (Or.inr (by simp)))

/-- Identity matrix plus one off-diagonal elementary entry has an explicit inverse.
    Integer scalar version; the proof uses only additive cancellation. -/
def shear {ι : Type} [DecidableEq ι] (a b : ι) (x : ι → Int) (i : ι) : Int :=
  x i + if i = a then x b else 0

def unshear {ι : Type} [DecidableEq ι] (a b : ι) (x : ι → Int) (i : ι) : Int :=
  x i - if i = a then x b else 0

theorem shear_left_inverse {ι : Type} [DecidableEq ι] (a b : ι) (hab : a ≠ b)
    (x : ι → Int) : unshear a b (shear a b x) = x := by
  funext i
  by_cases hi : i = a
  · subst i
    simp [unshear, shear, Ne.symm hab]
  · simp [unshear, shear, hi]

theorem shear_right_inverse {ι : Type} [DecidableEq ι] (a b : ι) (hab : a ≠ b)
    (x : ι → Int) : shear a b (unshear a b x) = x := by
  funext i
  by_cases hi : i = a
  · subst i
    simp [unshear, shear, Ne.symm hab]
  · simp [unshear, shear, hi]

/-- Iterated inclusion-exclusion coefficient of a word with required-label mask.
    At each position, subtract the value with that label forbidden from the value
    with that label allowed. For a required label the forbidden branch is zero;
    for a missing label the two branches agree. -/
def maskCoeff : List Bool → Int
  | [] => 1
  | b :: bs => maskCoeff bs - (if b then 0 else maskCoeff bs)

theorem maskCoeff_full (bs : List Bool) :
    maskCoeff bs = if bs.all id then 1 else 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [maskCoeff, ih]

theorem maskCoeff_missing (bs : List Bool) (h : false ∈ bs) : maskCoeff bs = 0 := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    cases b
    · simp [maskCoeff]
    · simp only [List.mem_cons, Bool.false_eq_true, false_or] at h
      simp [maskCoeff, ih h]

/-- A tensor identity pairing with one off-diagonal entry still distinguishes
    every middle word: the associated map is injective. -/
theorem shear_injective {ι : Type} [DecidableEq ι] (a b : ι) (hab : a ≠ b)
    {x y : ι → Int} (h : shear a b x = shear a b y) : x = y := by
  have hh := congrArg (unshear a b) h
  rw [shear_left_inverse a b hab, shear_left_inverse a b hab] at hh
  exact hh

/-- The key row-count and marker-count margins at n=6 and n=8. -/
theorem even_six_margin : 5^3 - 6 - 3*6^2 = (11 : Nat) := by decide

theorem even_eight_margin : 7^4 - 24 - 4*8^3 = (329 : Nat) := by decide

#print axioms prefix_before_marker
#print axioms unique_marker_context
#print axioms repeated_half_not_nodup
#print axioms repeated_half_middle_not_nodup
#print axioms shear_left_inverse
#print axioms shear_right_inverse
#print axioms maskCoeff_full
#print axioms maskCoeff_missing
#print axioms shear_injective
#print axioms even_six_margin
#print axioms even_eight_margin
end TensorCritical
