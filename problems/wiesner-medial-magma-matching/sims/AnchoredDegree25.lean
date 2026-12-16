import Std

namespace AnchoredDegree25

variable {V L : Type}

def cellScore (weight : V → L → Int) (ends : List V) (label : L) : Int :=
  (ends.map (fun v => weight v label)).sum

def maxList : List Int → Int
  | [] => 0
  | [x] => x
  | x :: y :: xs => max x (maxList (y :: xs))

theorem member_le_maxList (x : Int) (xs : List Int) (h : x ∈ xs) :
    x ≤ maxList xs := by
  induction xs with
  | nil => simp at h
  | cons y ys ih =>
      cases ys with
      | nil =>
          simp only [List.mem_cons, List.not_mem_nil, or_false] at h
          exact Int.le_of_eq h
      | cons z zs =>
          simp only [maxList, List.mem_cons] at h ⊢
          rcases h with rfl | h
          · exact Int.le_max_left _ _
          · exact Int.le_trans (ih (List.mem_cons.mpr h)) (Int.le_max_right _ _)

def cellCapacity (weight : V → L → Int) (labels : List L) (ends : List V) : Int :=
  maxList (labels.map (fun label => cellScore weight ends label))

def cellsScore (weight : V → L → Int) (cells : List (List V × L)) : Int :=
  (cells.map (fun c => cellScore weight c.1 c.2)).sum

def cellsCapacity (capacity : List V → Int) (cells : List (List V × L)) : Int :=
  (cells.map (fun c => capacity c.1)).sum

theorem sum_map_le_of_pointwise
    (xs : List α) (f g : α → Int)
    (h : ∀ x, x ∈ xs → f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons]
      have hx : f x ≤ g x := h x (by simp)
      have ht : (xs.map f).sum ≤ (xs.map g).sum := by
        apply ih
        intro y hy
        exact h y (by simp [hy])
      omega

theorem finite_label_capacity (weight : V → L → Int) (labels : List L)
    (ends : List V) (label : L) (hlabel : label ∈ labels) :
    cellScore weight ends label ≤ cellCapacity weight labels ends := by
  unfold cellCapacity
  apply member_le_maxList
  exact List.mem_map.mpr ⟨label, hlabel, rfl⟩

theorem free_cells_exact_support_bound
    (weight : V → L → Int) (labels : List L)
    (free : List (List V × L))
    (hlabel : ∀ c ∈ free, c.2 ∈ labels) :
    cellsScore weight free ≤ (free.map (fun c => cellCapacity weight labels c.1)).sum := by
  unfold cellsScore
  apply sum_map_le_of_pointwise
  intro c hc
  exact finite_label_capacity weight labels c.1 c.2 (hlabel c hc)

theorem free_cells_support_bound
    (weight : V → L → Int)
    (free : List (List V × L))
    (capacity : List V → Int)
    (hcapacity : ∀ ends label, cellScore weight ends label ≤ capacity ends) :
    cellsScore weight free ≤ cellsCapacity capacity free := by
  unfold cellsScore cellsCapacity
  apply sum_map_le_of_pointwise
  intro c hc
  exact hcapacity c.1 c.2

theorem anchored_cells_support_bound
    (weight : V → L → Int)
    (fixed free : List (List V × L))
    (capacity : List V → Int)
    (hcapacity : ∀ ends label, cellScore weight ends label ≤ capacity ends) :
    cellsScore weight (fixed ++ free) ≤
      cellsScore weight fixed + cellsCapacity capacity free := by
  unfold cellsScore
  rw [List.map_append, List.sum_append]
  simp only [cellsCapacity]
  exact Int.add_le_add_left (free_cells_support_bound weight free capacity hcapacity) _

theorem anchored_cells_exact_support_bound
    (weight : V → L → Int) (labels : List L)
    (fixed free : List (List V × L))
    (hlabel : ∀ c ∈ free, c.2 ∈ labels) :
    cellsScore weight (fixed ++ free) ≤
      cellsScore weight fixed +
        (free.map (fun c => cellCapacity weight labels c.1)).sum := by
  unfold cellsScore
  rw [List.map_append, List.sum_append]
  exact Int.add_le_add_left
    (free_cells_exact_support_bound weight labels free hlabel) _

end AnchoredDegree25
