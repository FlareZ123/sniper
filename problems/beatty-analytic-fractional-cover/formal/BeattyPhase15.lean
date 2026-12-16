import Std
namespace BeattyPhase15

def total {A : Type} (xs : List A) (f : A → Rat) : Rat := (xs.map f).sum

theorem total_add {A : Type} (xs : List A) (f g : A → Rat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total, Rat.zero_add]
  | cons a xs ih => simp only [total, List.map_cons, List.sum_cons] at *; grind

theorem total_mul {A : Type} (xs : List A) (f : A → Rat) (c : Rat) :
    total xs (fun x => c * f x) = c * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih => simp only [total, List.map_cons, List.sum_cons] at *; grind

theorem total_const {A : Type} (xs : List A) (c : Rat) :
    total xs (fun _ => c) = (xs.length : Rat) * c := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih => simp only [total, List.map_cons, List.sum_cons, List.length_cons] at *; grind

theorem total_congr {A : Type} (xs : List A) (f g : A → Rat)
    (h : ∀ a ∈ xs, f a = g a) : total xs f = total xs g := by
  unfold total
  rw [List.map_congr_left h]

theorem total_swap {A B : Type} (xs : List A) (ys : List B) (f : A → B → Rat) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = total ys (fun _ => 0)
    rw [total_const]
    grind
  | cons a xs ih =>
    change total ys (f a) + total xs (fun x => total ys (f x)) = _
    rw [ih, ← total_add]
    rfl

/-- The additive lift of the product norm, with arbitrary finite lists of
    sheets and monodromy elements.  The integer lifts of the equal phase
    relation are collected into the error list k. -/
theorem norm_average {A B : Type} (gs : List A) (is : List B)
    (a : A → B → Rat) (x : B → Rat) (k : A → Rat) (c M : Rat)
    (hrow : ∀ g ∈ gs, total is (fun i => a g i * x i) = c + k g)
    (hcol : ∀ i ∈ is, total gs (fun g => a g i) = M) :
    (gs.length : Rat) * c + total gs k = M * total is x := by
  calc
    (gs.length : Rat) * c + total gs k = total gs (fun g => c + k g) := by
      rw [total_add, total_const]
    _ = total gs (fun g => total is (fun i => a g i * x i)) :=
      total_congr gs _ _ (fun g hg => (hrow g hg).symm)
    _ = total is (fun i => total gs (fun g => a g i * x i)) := total_swap gs is _
    _ = total is (fun i => M * x i) := by
      apply total_congr
      intro i hi
      have he : total gs (fun g => a g i * x i) = total gs (fun g => x i * a g i) := by
        apply total_congr
        intro g hg
        grind
      rw [he, total_mul, hcol i hi]
      grind
    _ = M * total is x := total_mul is x M

/-- Positive common-slope endpoint orbit gives no actual hit in the
    last q portion of the circle. -/
theorem common_slope_margin (w t A a : Rat)
    (ha : 0 < a ∧ a ≤ A)
    (ht : 0 < t ∧ t*A < w) : 0 < t*a ∧ t*a < w := by
  constructor
  · exact Rat.mul_pos ht.1 ha.1
  · have hh := Rat.mul_le_mul_of_nonneg_left ha.2 (Rat.le_of_lt ht.1)
    grind

/-- Scalar lift of the coefficient-average relation. -/
theorem phase_normalization (n d s h c theta k : Rat)
    (hd : d * h = n) (hrel : n*c + k = h*s*(d*theta)) :
    n*(c-s*theta) = -k := by grind

#print axioms total_swap
#print axioms norm_average
#print axioms common_slope_margin
#print axioms phase_normalization
end BeattyPhase15
