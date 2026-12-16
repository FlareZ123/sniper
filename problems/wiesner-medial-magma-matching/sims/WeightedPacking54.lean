import Std

namespace WeightedPacking54

def total {α : Type} (f : α → Int) : List α → Int
  | [] => 0
  | x :: xs => f x + total f xs

@[simp] theorem total_nil {α : Type} (f : α → Int) : total f [] = 0 := rfl
@[simp] theorem total_cons {α : Type} (f : α → Int) (x : α) (xs : List α) :
    total f (x :: xs) = f x + total f xs := rfl

theorem total_perm {α : Type} (f : α → Int) {xs ys : List α}
    (h : xs.Perm ys) : total f xs = total f ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem total_nonneg {α : Type} (f : α → Int) (xs : List α)
    (hn : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ total f xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := hn x (by simp)
    have hs := ih (fun y hy => hn y (by simp [hy]))
    simp; omega

theorem subset_nonnegative_total {α : Type} [DecidableEq α]
    (f : α → Int) (xs ys : List α) (hx : xs.Nodup)
    (hsub : xs ⊆ ys) (hn : ∀ y ∈ ys, 0 ≤ f y) :
    total f xs ≤ total f ys := by
  induction xs generalizing ys with
  | nil => simpa using total_nonneg f ys hn
  | cons x xs ih =>
    have hmem : x ∈ ys := hsub (by simp)
    have hperm := total_perm f (List.perm_cons_erase hmem)
    have hnod := List.nodup_cons.mp hx
    have hsub' : xs ⊆ ys.erase x := by
      intro y hy
      have hne : y ≠ x := by intro h; subst y; exact hnod.1 hy
      exact (List.mem_erase_of_ne hne).2 (hsub (by simp [hy]))
    have hn' : ∀ y ∈ ys.erase x, 0 ≤ f y := by
      intro y hy
      exact hn y (List.mem_of_mem_erase hy)
    have hle := ih (ys.erase x) hnod.2 hsub' hn'
    simp at hperm ⊢
    omega

def deficit (t c : Int) : Int := max (t-c) 0

theorem deficit_nonneg (t c : Int) : 0 ≤ deficit t c := by
  simp [deficit, Int.max_def]; split <;> omega

theorem scalar_bound (t c : Int) : t - deficit t c ≤ c := by
  simp [deficit, Int.max_def]; split <;> omega

theorem total_threshold {α : Type} (c : α → Int) (t : Int) (xs : List α) :
    (xs.length : Int) * t - total (fun x => deficit t (c x)) xs ≤ total c xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := scalar_bound t (c x)
    simp [Int.add_mul]
    omega

theorem distinct_subset_threshold {α : Type} [DecidableEq α]
    (c : α → Int) (t : Int) (xs ys : List α)
    (hx : xs.Nodup) (hs : xs ⊆ ys) :
    (xs.length : Int) * t - total (fun x => deficit t (c x)) ys ≤ total c xs := by
  have h₁ := total_threshold c t xs
  have h₂ := subset_nonnegative_total (fun x => deficit t (c x)) xs ys hx hs
    (fun x _ => deficit_nonneg t (c x))
  omega

theorem distinct_subset_cardinality {α : Type} [DecidableEq α]
    (xs ys : List α) (hx : xs.Nodup) (hs : xs ⊆ ys) : xs.length ≤ ys.length := by
  have h := subset_nonnegative_total (fun _ : α => 1) xs ys hx hs (fun _ _ => by omega)
  have he (l : List α) : total (fun _ : α => 1) l = (l.length : Int) := by
    induction l with
    | nil => simp
    | cons x l ih => simp [ih]; omega
  rw [he xs, he ys] at h
  omega

-- A selected row must have eleven different compatible neighbors. The
-- relation is deliberately generic; the magma bridge uses histogram overlap.
theorem selected_row_bound {α : Type} [DecidableEq α]
    (c : α → Int) (compatible : α → α → Bool) (domain : List α)
    (h : α) (other : List α) (t b : Int)
    (hn : other.Nodup) (hs : other ⊆ domain)
    (hc : ∀ y ∈ other, compatible h y = true)
    (hsize : other.length = 11)
    (hpop : c h + total c other ≤ b) :
    c h + 11 * t - total (fun y => deficit t (c y)) (domain.filter (compatible h)) ≤ b := by
  have sub : other ⊆ domain.filter (compatible h) := by
    intro y hy
    exact List.mem_filter.mpr ⟨hs hy, hc y hy⟩
  have hl := distinct_subset_threshold c t other (domain.filter (compatible h)) hn sub
  rw [hsize] at hl
  omega

theorem selected_row_count {α : Type} [DecidableEq α]
    (compatible : α → α → Bool) (domain : List α) (h : α) (other : List α)
    (hn : other.Nodup) (hs : other ⊆ domain)
    (hc : ∀ y ∈ other, compatible h y = true)
    (hsize : other.length = 11) :
    11 ≤ (domain.filter (compatible h)).length := by
  have sub : other ⊆ domain.filter (compatible h) := by
    intro y hy
    exact List.mem_filter.mpr ⟨hs hy, hc y hy⟩
  have hl := distinct_subset_cardinality other (domain.filter (compatible h)) hn sub
  omega

#print axioms total_perm
#print axioms subset_nonnegative_total
#print axioms total_threshold
#print axioms distinct_subset_threshold
#print axioms distinct_subset_cardinality
#print axioms selected_row_bound
#print axioms selected_row_count

end WeightedPacking54
