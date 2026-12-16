import Std

namespace Compactness58

abbrev SSet (α : Type) := α → Prop

def subset {α : Type} (s t : SSet α) : Prop := ∀ x, s x → t x
def union {α : Type} (s t : SSet α) : SSet α := fun x => s x ∨ t x
def inter {α : Type} (s t : SSet α) : SSet α := fun x => s x ∧ t x
def remove {α : Type} (s : SSet α) (a : α) : SSet α := fun x => s x ∧ x ≠ a

def drop {α : Type} (f : SSet α → Rat) (s : SSet α) (a : α) : Rat := f s - f (remove s a)

def monotone {α : Type} (f : SSet α → Rat) : Prop := ∀ s t, subset s t → f s ≤ f t
def submodular {α : Type} (f : SSet α → Rat) : Prop :=
  ∀ s t, f (union s t) + f (inter s t) ≤ f s + f t

theorem remove_subset {α : Type} (s : SSet α) (a : α) : subset (remove s a) s := by
  intro x hx
  exact hx.1

theorem drop_nonneg {α : Type} (f : SSet α → Rat) (h : monotone f) (s : SSet α) (a : α) :
    0 ≤ drop f s a := by
  have hm := h (remove s a) s (remove_subset s a)
  unfold drop
  grind

/-- Diminishing returns for deletion marginals of two distinct elements. -/
theorem drop_DR {α : Type} (f : SSet α → Rat) (h : submodular f)
    (s : SSet α) (a b : α) (hab : a ≠ b) :
    drop f s b ≤ drop f (remove s a) b := by
  classical
  have hu : union (remove s a) (remove s b) = s := by
    funext x
    apply propext
    simp only [union, remove]
    constructor
    · intro hx; rcases hx with hx | hx <;> exact hx.1
    · intro hx
      by_cases hxa : x = a
      · right; exact ⟨hx,fun hxb => hab (hxa.symm.trans hxb)⟩
      · left; exact ⟨hx,hxa⟩
  have hi : inter (remove s a) (remove s b) = remove (remove s a) b := by
    funext x
    apply propext
    simp only [inter, remove]
    constructor
    · rintro ⟨⟨hs,ha⟩,⟨_,hb⟩⟩; exact ⟨⟨hs,ha⟩,hb⟩
    · rintro ⟨⟨hs,ha⟩,hb⟩; exact ⟨⟨hs,ha⟩,⟨hs,hb⟩⟩
  have hs := h (remove s a) (remove s b)
  rw [hu,hi] at hs
  unfold drop
  grind

def drops {α : Type} (f : SSet α → Rat) (s : SSet α) (xs : List α) : Rat :=
  (xs.map (drop f s)).sum

def removeAll {α : Type} (s : SSet α) (xs : List α) : SSet α :=
  match xs with
  | [] => s
  | a::ys => removeAll (remove s a) ys

theorem drops_DR {α : Type} (f : SSet α → Rat) (h : submodular f)
    (s : SSet α) (a : α) (xs : List α) (ha : a ∉ xs) :
    drops f s xs ≤ drops f (remove s a) xs := by
  induction xs with
  | nil => simp [drops]
  | cons b ys ih =>
    have hb : a ≠ b := by intro e; exact ha (by simp [e])
    have ht : a ∉ ys := fun hm => ha (by simp [hm])
    have hd := drop_DR f h s a b hb
    have he := ih ht
    simp [drops] at he ⊢
    grind

/-- Self-bounding: sum of all leave-one-out losses is bounded by the total gain. -/
theorem self_bounding {α : Type} (f : SSet α → Rat) (h : submodular f)
    (xs : List α) (hn : xs.Nodup) (s : SSet α) :
    drops f s xs ≤ f s - f (removeAll s xs) := by
  induction xs generalizing s with
  | nil => simp [drops, removeAll]; grind
  | cons a ys ih =>
    have hnd := List.nodup_cons.mp hn
    have hd := drops_DR f h s a ys hnd.1
    have ht := ih hnd.2 (remove s a)
    simp [drops, removeAll] at hd ht ⊢
    unfold drop at *
    grind

theorem removeAll_member {α : Type} (xs : List α) (s : SSet α) (a : α) :
    removeAll s xs a ↔ s a ∧ a ∉ xs := by
  induction xs generalizing s with
  | nil => simp [removeAll]
  | cons b ys ih =>
    simp only [removeAll, ih, remove, List.mem_cons, not_or]
    constructor
    · rintro ⟨⟨hs,hb⟩,hy⟩; exact ⟨hs,hb,hy⟩
    · rintro ⟨hs,hb,hy⟩; exact ⟨⟨hs,hb⟩,hy⟩

theorem selected_self_bounding {α : Type} (f : SSet α → Rat) (h : submodular f)
    (xs : List α) (hn : xs.Nodup) (hz : f (fun _ => False) = 0) :
    drops f (fun x => x ∈ xs) xs ≤ f (fun x => x ∈ xs) := by
  have he : removeAll (fun x => x ∈ xs) xs = (fun _ => False) := by
    funext a
    apply propext
    rw [removeAll_member]
    simp
  have hb := self_bounding f h xs hn (fun x => x ∈ xs)
  rw [he,hz] at hb
  grind

def squares (xs : List Rat) : Rat := (xs.map (fun x => x*x)).sum

theorem square_budget (xs : List Rat) (eta : Rat) (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ eta) :
    squares xs ≤ eta * xs.sum := by
  induction xs with
  | nil => simp [squares]
  | cons x ys ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hm := Rat.mul_le_mul_of_nonneg_right hx.2 hx.1
    simp [squares] at ht ⊢
    grind

/-- A rank difference is controlled by one of the doubling increments. -/
def increments (x : Rat) (xs : List Rat) : List Rat :=
  match xs with
  | [] => []
  | y::ys => (y-x)::increments y ys

def endpoint (x : Rat) (xs : List Rat) : Rat :=
  match xs with
  | [] => x
  | y::ys => endpoint y ys

theorem telescope (x : Rat) (xs : List Rat) : (increments x xs).sum = endpoint x xs - x := by
  induction xs generalizing x with
  | nil => simp [increments, endpoint]; grind
  | cons y ys ih =>
    simp [increments,endpoint,ih]
    grind

theorem all_lt_sum (xs : List Rat) (delta : Rat) (h : ∀ x ∈ xs, x < delta) (hne : xs ≠ []) :
    xs.sum < (xs.length : Rat)*delta := by
  induction xs with
  | nil => contradiction
  | cons x ys ih =>
    have hx := h x (by simp)
    cases ys with
    | nil => simp; grind
    | cons y zs =>
      have ht := ih (fun v hv => h v (by simp [hv])) (by simp)
      simp at ht ⊢
      grind

#print axioms drop_DR
#print axioms drops_DR
#print axioms self_bounding
#print axioms selected_self_bounding
#print axioms square_budget
#print axioms telescope
#print axioms all_lt_sum
end Compactness58
