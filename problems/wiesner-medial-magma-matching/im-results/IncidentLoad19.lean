import Std

namespace IncidentLoad19

-- All sums use Int: a diagonal's signed pair deficit is negative.
def sm (xs : List α) (f : α → Int) : Int :=
  match xs with
  | [] => 0
  | x :: rest => f x + sm rest f

theorem sm_add (xs : List α) (f g : α → Int) :
    sm xs (fun x => f x + g x) = sm xs f + sm xs g := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp only [sm, ih]; omega

theorem sm_sub (xs : List α) (f g : α → Int) :
    sm xs (fun x => f x - g x) = sm xs f - sm xs g := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp only [sm, ih]; omega

theorem sm_const (xs : List α) (c : Int) :
    sm xs (fun _ => c) = (xs.length : Int) * c := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih =>
    simp only [sm, ih, List.length_cons]
    have hc : ((xs.length + 1 : Nat) : Int) = (xs.length : Int) + 1 := by omega
    rw [hc, Int.add_mul, Int.one_mul]
    omega

theorem sm_append (xs ys : List α) (f : α → Int) :
    sm (xs ++ ys) f = sm xs f + sm ys f := by
  induction xs with
  | nil => simp [sm]
  | cons x xs ih => simp only [List.cons_append, sm, ih]; omega

theorem sm_congr (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x = g x) : sm xs f = sm xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sm, h x (by simp)]
    rw [ih (fun y hy => h y (by simp [hy]))]

theorem sm_map (xs : List α) (f : α → β) (g : β → Int) :
    sm (xs.map f) g = sm xs (fun x => g (f x)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [sm, ih]

theorem sm_perm (xs ys : List α) (h : xs.Perm ys) (f : α → Int) :
    sm xs f = sm ys f := by
  induction h with
  | nil => rfl
  | cons x h ih => simp [sm, ih]
  | swap x y l => simp only [sm]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sm_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    sm xs (fun x => sm ys (f x)) = sm ys (fun y => sm xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [sm, sm_const]
  | cons x xs ih =>
    simp only [sm]
    rw [ih, sm_add]

-- Ordered cross-pair sum and unordered internal pair sum.
def cross (f : α → α → Int) (xs ys : List α) : Int :=
  sm xs (fun x => sm ys (f x))

def pairs (f : α → α → Int) (xs : List α) : Int :=
  match xs with
  | [] => 0
  | x :: rest => sm rest (f x) + pairs f rest

theorem cross_cons_right (f : α → α → Int) (xs ys : List α) (y : α) :
    cross f xs (y :: ys) = sm xs (fun x => f x y) + cross f xs ys := by
  unfold cross
  simp only [sm]
  exact sm_add xs _ _

theorem cross_append_right (f : α → α → Int) (xs ys zs : List α) :
    cross f xs (ys ++ zs) = cross f xs ys + cross f xs zs := by
  unfold cross
  simp only [sm_append]
  exact sm_add xs _ _

theorem pairs_append (f : α → α → Int) (xs ys : List α) :
    pairs f (xs ++ ys) = pairs f xs + cross f xs ys + pairs f ys := by
  induction xs with
  | nil => simp [pairs, cross, sm]
  | cons x xs ih => simp only [List.cons_append, pairs, cross, sm, sm_append] at *; omega

theorem square_sym (f : α → α → Int) (sym : ∀ x y, f x y = f y x) (xs : List α) :
    cross f xs xs = 2 * pairs f xs + sm xs (fun x => f x x) := by
  induction xs with
  | nil => simp [cross, pairs, sm]
  | cons x xs ih =>
    have hs : sm xs (fun y => f y x) = sm xs (f x) :=
      sm_congr xs _ _ (fun y _ => sym y x)
    change sm (x :: xs) (f x) + cross f xs (x :: xs) =
      2 * (sm xs (f x) + pairs f xs) + (f x x + sm xs (fun y => f y y))
    rw [cross_cons_right, hs, ih]
    simp only [sm]
    omega

-- Deficits of all pairs incident to a selected set, with internal pairs counted once.
theorem incident_identity (f : α → α → Int) (sym : ∀ x y, f x y = f y x)
    (xs ys : List α) :
    pairs f xs + cross f xs ys =
      cross f xs (xs ++ ys) - sm xs (fun x => f x x) - pairs f xs := by
  rw [cross_append_right, square_sym f sym xs]
  omega

abbrev Hist (β : Type) := β → Nat

def overlap (colors : List β) (x y : Hist β) : Int :=
  sm colors (fun z => (min (x z) (y z) : Nat))

def deficit (colors : List β) (x y : Hist β) : Int := 9 - overlap colors x y

theorem overlap_sym (colors : List β) (x y : Hist β) :
    overlap colors x y = overlap colors y x := by
  apply sm_congr
  intro z _
  rw [Nat.min_comm]

theorem deficit_sym (colors : List β) (x y : Hist β) :
    deficit colors x y = deficit colors y x := by
  unfold deficit
  rw [overlap_sym]

def load (prof : β → List Nat) (x : Hist β) (colors : List β) : Int :=
  sm colors (fun z => sm (prof z) (fun h => (min (x z) h : Nat)))

-- Sorting a coordinate does not change the sum of overlaps to a selected row.
theorem profile_load (colors : List β) (rows : List (Hist β)) (prof : β → List Nat)
    (x : Hist β) (hprof : ∀ z ∈ colors, (rows.map (fun y => y z)).Perm (prof z)) :
    sm rows (overlap colors x) = load prof x colors := by
  unfold overlap load
  rw [sm_swap]
  apply sm_congr
  intro z hz
  rw [← sm_map rows (fun y => y z) (fun h => ((min (x z) h : Nat) : Int))]
  exact sm_perm _ _ (hprof z hz) _

-- At n=19, a=11, R=9, every row has self-overlap 19 and every other
-- A-row overlap is at most 9 in a counterexample. Profiles can be any
-- permutations of the true coordinate counts.
theorem selected_load_identity (colors : List β) (xs ys : List (Hist β))
    (prof : β → List Nat) (hlen : (xs ++ ys).length = 11)
    (hmass : ∀ x ∈ xs, overlap colors x x = 19)
    (hprof : ∀ z ∈ colors, ((xs ++ ys).map (fun y => y z)).Perm (prof z)) :
    pairs (deficit colors) xs + cross (deficit colors) xs ys =
      109 * (xs.length : Int) - sm xs (fun x => load prof x colors) -
      pairs (deficit colors) xs := by
  rw [incident_identity _ (deficit_sym colors)]
  have hd : sm xs (fun x => deficit colors x x) = (xs.length : Int) * (-10) := by
    rw [← sm_const xs (-10)]
    apply sm_congr
    intro x hx
    simp [deficit, hmass x hx]
  have hc : cross (deficit colors) xs (xs ++ ys) =
      (xs.length : Int) * 99 - sm xs (fun x => load prof x colors) := by
    unfold cross
    have he : ∀ x ∈ xs, sm (xs ++ ys) (deficit colors x) = 99 - load prof x colors := by
      intro x _
      unfold deficit
      rw [sm_sub, sm_const, hlen, profile_load colors (xs ++ ys) prof x hprof]
      omega
    rw [sm_congr xs _ _ he, sm_sub, sm_const]
  rw [hd, hc]
  omega

-- Exact shared budget: P is the (undoubled) total signed slot regret.
-- All unselected internal deficits are nonnegative in a counterexample.
theorem selected_load_bound (colors : List β) (xs ys : List (Hist β))
    (prof : β → List Nat) (P S : Int) (hlen : (xs ++ ys).length = 11)
    (hmass : ∀ x ∈ xs, overlap colors x x = 19)
    (hprof : ∀ z ∈ colors, ((xs ++ ys).map (fun y => y z)).Perm (prof z))
    (hbudget : P + pairs (deficit colors) (xs ++ ys) ≤ S)
    (hrest : 0 ≤ pairs (deficit colors) ys) :
    P - sm xs (fun x => load prof x colors) ≤
      S - 109 * (xs.length : Int) + pairs (deficit colors) xs := by
  rw [pairs_append] at hbudget
  have h := selected_load_identity colors xs ys prof hlen hmass hprof
  omega

end IncidentLoad19

#print axioms IncidentLoad19.pairs_append
#print axioms IncidentLoad19.square_sym
#print axioms IncidentLoad19.incident_identity
#print axioms IncidentLoad19.profile_load
#print axioms IncidentLoad19.selected_load_identity
#print axioms IncidentLoad19.selected_load_bound
