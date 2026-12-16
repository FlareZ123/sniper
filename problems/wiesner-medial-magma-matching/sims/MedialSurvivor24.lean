import Lean

/-! Survivor-average inequality for weighted finite lists. Repeating each
sample by its positive integral weight gives the probability version.
Rational scaling and real approximation preserve the inequality. The
entropy, real logarithms and integral in the manuscript are analytic. -/
namespace MedialSurvivor24

private theorem sum_le_of_pointwise {X : Type} (xs : List X) (f g : X → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Int.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

private theorem sum_map_add {X : Type} (xs : List X) (f g : X → Int) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

/-- Ordered-pair maximum budget, stated in the exact unnormalized form
used in the unsafe-factor condition. -/
def crossMax (xs ys : List Int) : Int :=
  (xs.map (fun x => (ys.map (fun y => max x y)).sum)).sum

private theorem sum_const (xs : List Int) (a : Int) :
    (xs.map (fun _ => a)).sum = (xs.length : Int)*a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    push_cast
    rw [Int.add_mul]
    omega

private theorem sum_mul (xs : List Int) (a : Int) :
    (xs.map (fun x => a*x)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem crossMax_ge_left (xs ys : List Int) :
    (ys.length : Int)*xs.sum ≤ crossMax xs ys := by
  rw [← sum_mul]
  unfold crossMax
  apply sum_le_of_pointwise
  intro x hx
  rw [← sum_const]
  apply sum_le_of_pointwise
  intro y hy
  exact Int.le_max_left x y

theorem crossMax_ge_right (xs ys : List Int) :
    (xs.length : Int)*ys.sum ≤ crossMax xs ys := by
  rw [← sum_const]
  unfold crossMax
  apply sum_le_of_pointwise
  intro x hx
  have h : (ys.map (fun y => y)).sum ≤ (ys.map (fun y => max x y)).sum := by
    apply sum_le_of_pointwise
    intro y hy
    exact Int.le_max_right x y
  simpa using h

theorem crossMax_append_left (xs ys zs : List Int) :
    crossMax (xs++ys) zs = crossMax xs zs+crossMax ys zs := by
  simp [crossMax,List.map_append,List.sum_append]

theorem crossMax_append_right (xs ys zs : List Int) :
    crossMax xs (ys++zs) = crossMax xs ys+crossMax xs zs := by
  simp only [crossMax,List.map_append,List.sum_append]
  exact sum_map_add xs _ _

/-- Strong survivor form of the maximum bound, avoiding absolute values. -/
theorem survivor_max_budget (keep drop : List Int) :
    ((keep++drop).length : Int)*(keep++drop).sum +
      (keep.length : Int)*(keep++drop).sum -
      ((keep++drop).length : Int)*keep.sum ≤
      crossMax (keep++drop) (keep++drop) := by
  have hk := crossMax_ge_left keep keep
  have hkd := crossMax_ge_right keep drop
  have hdk := crossMax_ge_left drop keep
  have hd := crossMax_ge_left drop drop
  rw [crossMax_append_left,crossMax_append_right,crossMax_append_right]
  simp only [List.sum_append,List.length_append,Int.natCast_add]
  simp only [Int.add_mul,Int.mul_add]
  omega

/-- If the ordered-pair maximum sum is less than the full mass times the
inside sum, every retained sublist pays at most the outside-mass deficit.
This is the manuscript's survivor inequality without divisions. -/
theorem unsafe_survivor (keep drop : List Int) (outside : Nat)
    (h : crossMax (keep++drop) (keep++drop) <
      (((keep++drop).length : Int)+(outside : Int))*(keep++drop).sum) :
    ((keep.length : Int)-(outside : Int))*(keep++drop).sum <
      ((keep++drop).length : Int)*keep.sum := by
  have hm := survivor_max_budget keep drop
  rw [Int.add_mul] at h
  rw [Int.sub_mul]
  omega

#print axioms crossMax_ge_left
#print axioms crossMax_ge_right
#print axioms survivor_max_budget
#print axioms unsafe_survivor
end MedialSurvivor24
