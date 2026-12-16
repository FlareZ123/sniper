import Std
namespace ConditionalHall54

theorem filter_mono_length {α : Type} (xs : List α) (p q : α → Bool)
    (h : ∀ x ∈ xs, p x = true → q x = true) :
    (xs.filter p).length ≤ (xs.filter q).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have ht := ih (fun y hy hp => h y (by simp [hy]) hp)
    have hh := h x (by simp)
    cases hp : p x <;> cases hq : q x <;> simp [hp,hq] at * <;> omega

theorem filter_singleton_bound {α : Type} [DecidableEq α] (xs : List α)
    (x : α) (nd : xs.Nodup) : (xs.filter (fun y => decide (y = x))).length ≤ 1 := by
  have hn : (xs.filter (fun y => decide (y = x))).Nodup := List.filter_sublist.nodup nd
  have hs : xs.filter (fun y => decide (y = x)) ⊆ [x] := by
    intro y hy
    have he := (List.mem_filter.mp hy).2
    simp_all
  exact hn.length_le_of_subset hs

theorem filter_partition {α : Type} (xs : List α) (p q : α → Bool) :
    (xs.filter p).length = (xs.filter (fun x => p x && q x)).length +
      (xs.filter (fun x => p x && !q x)).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [hp,hq] at * <;> omega

theorem one_row_hall {α : Type} [DecidableEq α] (xs : List α) (x : α)
    (nd : xs.Nodup) (edge eligible : α → Bool)
    (h : ∀ y ∈ xs, y ≠ x → edge y = true → eligible y = true) :
    (xs.filter edge).length - 1 ≤ (xs.filter eligible).length := by
  have hp := filter_partition xs edge (fun y => decide (y = x))
  have hs := filter_singleton_bound xs x nd
  have hself := filter_mono_length xs (fun y => edge y && decide (y = x)) (fun y => decide (y = x)) (by simp)
  have hoff := filter_mono_length xs (fun y => edge y && !(decide (y = x))) eligible (by
    intro y hy he
    have hy' : edge y = true ∧ y ≠ x := by simpa using he
    exact h y hy hy'.2 hy'.1)
  omega

theorem conditional_hall {α : Type} [DecidableEq α] (xs : List α)
    (nd : xs.Nodup) (anchor eligible : α → Bool) (edge : α → α → Bool)
    (hu : (xs.filter anchor).length ≤ 1)
    (h : ∀ x ∈ xs, anchor x = true → ∀ y ∈ xs, y ≠ x → edge x y = true → eligible y = true) :
    ((xs.filter anchor).map (fun x => (xs.filter (edge x)).length - 1)).sum ≤
      (xs.filter eligible).length := by
  cases he : xs.filter anchor with
  | nil => simp
  | cons x ys =>
    have hys : ys = [] := by
      have hl : ys.length + 1 ≤ 1 := by simpa [he] using hu
      exact List.length_eq_zero_iff.mp (by omega)
    subst ys
    have hm : x ∈ xs.filter anchor := by rw [he]; simp
    have hmem := List.mem_filter.mp hm
    simpa using one_row_hall xs x nd (edge x) eligible (h x hmem.1 hmem.2)

inductive ZipLE : List Nat → List Nat → Prop where
  | nil : ZipLE [] []
  | cons {x y xs ys} : x ≤ y → ZipLE xs ys → ZipLE (x::xs) (y::ys)

def overlap (x y : List Nat) := (List.zipWith min x y).sum
def envelope (x y : List Nat) := (List.zipWith max x y).sum

theorem overlap_mono_left {w x : List Nat} (h : ZipLE w x) (y : List Nat) :
    overlap w y ≤ overlap x y := by
  induction h generalizing y with
  | nil => simp [overlap]
  | cons hw ht ih =>
    cases y with
    | nil => simp [overlap]
    | cons b ys =>
      have hi := ih ys
      simp only [overlap, List.zipWith_cons_cons, List.sum_cons] at hi ⊢
      omega

theorem envelope_mono_left {x w : List Nat} (h : ZipLE x w) (y : List Nat) :
    envelope x y ≤ envelope w y := by
  induction h generalizing y with
  | nil => simp [envelope]
  | cons hw ht ih =>
    cases y with
    | nil => simp [envelope]
    | cons b ys =>
      have hi := ih ys
      simp only [envelope, List.zipWith_cons_cons, List.sum_cons] at hi ⊢
      omega

-- Each subset of incident slots contains at most the selected degree or
-- its own cardinality: integer basis of the edge-subset cuts.
theorem edge_subset_capacity {α : Type} (xs : List α) (selected subset : α → Bool) :
    (xs.filter (fun x => selected x && subset x)).length ≤
      min (xs.filter selected).length (xs.filter subset).length := by
  have h1 := filter_mono_length xs (fun x => selected x && subset x) selected (by
    intro x hx h
    have hh : selected x = true ∧ subset x = true := by simpa using h
    exact hh.1)
  have h2 := filter_mono_length xs (fun x => selected x && subset x) subset (by
    intro x hx h
    have hh : selected x = true ∧ subset x = true := by simpa using h
    exact hh.2)
  omega

#print axioms edge_subset_capacity

#print axioms filter_mono_length
#print axioms filter_singleton_bound
#print axioms filter_partition
#print axioms one_row_hall
#print axioms conditional_hall
#print axioms overlap_mono_left
#print axioms envelope_mono_left
end ConditionalHall54
