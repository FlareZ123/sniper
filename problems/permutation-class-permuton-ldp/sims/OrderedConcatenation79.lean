import Std

namespace OrderedConcatenation79

def ordered {A : Type} (fs : List (A → Int)) (xs : List A) : Int :=
  match fs, xs with
  | [], _ => 1
  | _ :: _, [] => 0
  | f :: gs, x :: ys => ordered (f :: gs) ys + f x * ordered gs ys
termination_by xs.length

@[simp] theorem ordered_nil {A : Type} (xs : List A) : ordered [] xs = 1 := by
  cases xs <;> simp [ordered]

def splits {F : Type} : List F → List (List F × List F)
  | [] => [([], [])]
  | f :: fs => ([], f :: fs) :: (splits fs).map (fun (l,r) => (f :: l,r))

def conv {A : Type} (fs : List (A → Int)) (xs ys : List A) : Int :=
  ((splits fs).map fun (l,r) => ordered l xs * ordered r ys).sum

private theorem sum_zero_prefix {A : Type} (ps : List (List (A → Int) × List (A → Int)))
    (f : A → Int) (ys : List A) :
    (ps.map fun (l,r) => ordered (f :: l) [] * ordered r ys).sum = 0 := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rcases p with ⟨l,r⟩
    change ordered (f :: l) [] * ordered r ys + (ps.map fun (l,r) => ordered (f :: l) [] * ordered r ys).sum = 0
    rw [ih]
    simp [ordered]

private theorem sum_step {A : Type} (ps : List (List (A → Int) × List (A → Int)))
    (f : A → Int) (x : A) (xs ys : List A) :
    (ps.map fun (l,r) => ordered (f :: l) (x :: xs) * ordered r ys).sum =
    (ps.map fun (l,r) => ordered (f :: l) xs * ordered r ys).sum +
      f x * (ps.map fun (l,r) => ordered l xs * ordered r ys).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rcases p with ⟨l,r⟩
    simp only [List.map_cons, List.sum_cons]
    change ordered (f :: l) (x :: xs) * ordered r ys + (ps.map fun (l,r) => ordered (f :: l) (x :: xs) * ordered r ys).sum = _
    rw [ih, ordered.eq_3]
    simp only [Int.add_mul, Int.mul_add, Int.mul_assoc]
    omega

private theorem conv_nil_left {A : Type} (fs : List (A → Int)) (ys : List A) :
    conv fs [] ys = ordered fs ys := by
  cases fs with
  | nil => simp [conv, splits]
  | cons f fs =>
    simp only [conv, splits, List.map_cons, List.sum_cons, ordered_nil, Int.one_mul, List.map_map]
    change ordered (f :: fs) ys + ((splits fs).map fun (l,r) => ordered (f :: l) [] * ordered r ys).sum = ordered (f :: fs) ys
    rw [sum_zero_prefix]
    omega

private theorem conv_cons {A : Type} (f : A → Int) (fs : List (A → Int))
    (x : A) (xs ys : List A) :
    conv (f :: fs) (x :: xs) ys = conv (f :: fs) xs ys + f x * conv fs xs ys := by
  simp only [conv, splits, List.map_cons, List.sum_cons, ordered_nil, Int.one_mul, List.map_map]
  change ordered (f :: fs) ys +
    ((splits fs).map fun (l,r) => ordered (f :: l) (x :: xs) * ordered r ys).sum =
    ordered (f :: fs) ys + ((splits fs).map fun (l,r) => ordered (f :: l) xs * ordered r ys).sum +
      f x * ((splits fs).map fun (l,r) => ordered l xs * ordered r ys).sum
  rw [sum_step]
  omega

/-- Exact concatenation of ordered distinct-index statistics: the selected slots
split at the word boundary into an initial and a final contiguous slot list. -/
theorem ordered_append {A : Type} (fs : List (A → Int)) (xs ys : List A) :
    ordered fs (xs ++ ys) = conv fs xs ys := by
  induction xs generalizing fs with
  | nil => simp [conv_nil_left]
  | cons x xs ih =>
    cases fs with
    | nil => simp [conv, splits]
    | cons f fs =>
      simp only [List.cons_append, ordered.eq_3]
      rw [ih (f :: fs), ih fs, conv_cons]

#print axioms ordered_append

end OrderedConcatenation79
