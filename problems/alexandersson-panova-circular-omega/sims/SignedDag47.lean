import Std
namespace SignedDag47

def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (x :: ·)

def sign {α : Type} : List α → Int
  | [] => 1
  | _ :: xs => - sign xs

def nonemptySubsets {α : Type} (xs : List α) := (subsets xs).filter (!·.isEmpty)

theorem sublist_of_mem_subsets {α : Type} {s xs : List α} (h : s ∈ subsets xs) : s.Sublist xs := by
  induction xs generalizing s with
  | nil => simp [subsets] at h; simp [h]
  | cons x xs ih =>
    simp only [subsets, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨t, ht, rfl⟩
    · exact (ih h).cons x
    · exact (ih ht).cons_cons x

theorem sum_neg_map {α : Type} (xs : List α) (f : α → Int) :
  (xs.map (fun x => - f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem sum_subsets_sign {α : Type} (xs : List α) :
  ((subsets xs).map sign).sum = if xs.isEmpty then 1 else 0 := by
  cases xs with
  | nil => rfl
  | cons x xs =>
    simp only [subsets, List.map_append, List.sum_append, List.map_map, Function.comp_def, sign, List.isEmpty_cons, Bool.false_eq_true, ite_false]
    rw [sum_neg_map]; omega

theorem sum_filter_nonempty {α : Type} (xs : List (List α)) :
  (xs.map sign).sum = ((xs.filter (!·.isEmpty)).map sign).sum + (xs.countP List.isEmpty : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | nil => simp [sign, ih]; omega
    | cons a as => simp [ih]; omega

theorem count_empty_subsets {α : Type} (xs : List α) : (subsets xs).countP List.isEmpty = 1 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [subsets, List.countP_append, List.countP_map, Function.comp_def, ih]

theorem sum_nonempty_weights {α : Type} (xs : List α) (hn : xs ≠ []) :
  ((nonemptySubsets xs).map (fun s => -sign s)).sum = 1 := by
  rw [sum_neg_map]
  have h := sum_subsets_sign xs
  have h' := sum_filter_nonempty (subsets xs)
  rw [count_empty_subsets] at h'
  cases xs with
  | nil => contradiction
  | cons x xs => simp only [List.isEmpty_cons, Bool.false_eq_true, ite_false] at h; unfold nonemptySubsets; omega

def minima (e : Nat → Nat → Bool) (V : List Nat) := V.filter (fun v => !V.any (fun u => e u v))
def remove (s V : List Nat) := V.filter (fun v => !s.contains v)
def HasMin (e : Nat → Nat → Bool) (V : List Nat) : Prop :=
  ∀ X : List Nat, X.Sublist V → X ≠ [] → minima e X ≠ []

def dagSigned (e : Nat → Nat → Bool) : Nat → List Nat → Int
  | 0, V => if V.isEmpty then 1 else 0
  | k+1, V => if V.isEmpty then 1 else
    ((nonemptySubsets (minima e V)).map (fun s => -sign s * dagSigned e k (remove s V))).sum

theorem remove_length_lt {s V : List Nat} (hs : s.Sublist V) (hne : s ≠ []) : (remove s V).length < V.length := by
  have hsub : (remove s V).Sublist V := List.filter_sublist
  have hne' : remove s V ≠ V := by
    intro h
    cases s with
    | nil => contradiction
    | cons a as =>
      have ha : a ∈ V := hs.subset (by simp)
      have ha' := (List.filter_eq_self.mp h) a ha
      simp at ha'
  have hle := hsub.length_le
  have hnl : (remove s V).length ≠ V.length := fun h => hne' (hsub.length_eq.mp h)
  omega

theorem dagSigned_eq_one (e : Nat → Nat → Bool) (k : Nat) (V : List Nat)
    (hk : V.length ≤ k) (hm : HasMin e V) : dagSigned e k V = 1 := by
  induction k generalizing V with
  | zero =>
    cases V with
    | nil => rfl
    | cons a as => simp at hk
  | succ k ih =>
    cases V with
    | nil => rfl
    | cons a as =>
      simp only [dagSigned, List.isEmpty_cons, Bool.false_eq_true, ite_false]
      have h := List.map_congr_left (l := nonemptySubsets (minima e (a::as)))
        (f := fun s => -sign s * dagSigned e k (remove s (a::as)))
        (g := fun s => -sign s) (by
          intro s hs
          have hs' := List.mem_filter.mp hs
          have hmin : s.Sublist (minima e (a::as)) := sublist_of_mem_subsets hs'.1
          have hsub : s.Sublist (a::as) := hmin.trans List.filter_sublist
          have hne : s ≠ [] := by intro h; simp [h] at hs'
          have hlen := remove_length_lt hsub hne
          have hr : HasMin e (remove s (a::as)) := fun X hX hn => hm X (hX.trans List.filter_sublist) hn
          rw [ih _ (by omega) hr]; simp)
      rw [h]
      exact sum_nonempty_weights _ (hm _ (List.Sublist.refl _) (by simp))

#print axioms sublist_of_mem_subsets
#print axioms sum_nonempty_weights
#print axioms dagSigned_eq_one
end SignedDag47
