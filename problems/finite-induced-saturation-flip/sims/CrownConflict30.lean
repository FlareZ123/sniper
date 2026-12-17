import Std

namespace CrownConflict30

/-- Integer summation over a finite list, with repetition permitted. -/
def isum (xs : List α) (f : α → Int) : Int := (xs.map f).sum

@[simp] theorem isum_nil (f : α → Int) : isum [] f = 0 := rfl
@[simp] theorem isum_cons (x : α) (xs : List α) (f : α → Int) :
    isum (x::xs) f = f x + isum xs f := rfl

theorem isum_congr (xs : List α) (f g : α → Int) (h : ∀ a, f a = g a) :
    isum xs f = isum xs g := by
  rw [funext h]

@[simp] theorem isum_zero (xs : List α) : isum xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [ih]

theorem isum_add (xs : List α) (f g : α → Int) :
    isum xs (fun a => f a + g a) = isum xs f + isum xs g := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [isum_cons, ih]; omega

theorem isum_mul_left (xs : List α) (c : Int) (f : α → Int) :
    isum xs (fun a => c*f a) = c*isum xs f := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [isum_cons, ih, Int.mul_add]

theorem isum_mul_right (xs : List α) (c : Int) (f : α → Int) :
    isum xs (fun a => f a*c) = isum xs f*c := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [isum_cons, ih, Int.add_mul]

theorem isum_append (xs ys : List α) (f : α → Int) :
    isum (xs++ys) f = isum xs f + isum ys f := by
  simp [isum, List.sum_append]

theorem isum_flatMap (xs : List α) (ys : α → List β) (f : β → Int) :
    isum (xs.flatMap ys) f = isum xs (fun a => isum (ys a) f) := by
  induction xs with
  | nil => simp [isum]
  | cons a xs ih => simp only [List.flatMap_cons, isum_append, isum_cons, ih]

theorem isum_map (xs : List α) (g : α → β) (f : β → Int) :
    isum (xs.map g) f = isum xs (fun a => f (g a)) := by
  simp [isum, List.map_map, Function.comp_def]

theorem isum_swap (xs : List α) (ys : List β) (f : α → β → Int) :
    isum xs (fun a => isum ys (fun b => f a b)) =
    isum ys (fun b => isum xs (fun a => f a b)) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [isum_cons, ih]
    rw [isum_add]

theorem isum_nonneg (xs : List α) (f : α → Int) (h : ∀ a, 0 ≤ f a) :
    0 ≤ isum xs f := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [isum_cons]; exact Int.add_nonneg (h a) ih

/-- All words of length p over the coordinate list. -/
def words (cols : List β) : Nat → List (List β)
  | 0 => [[]]
  | p+1 => cols.flatMap (fun c => (words cols p).map (List.cons c))

def feature (M : α → β → Int) (a : α) (w : List β) : Int :=
    (w.map (M a)).prod

@[simp] theorem feature_nil (M : α → β → Int) (a : α) : feature M a [] = 1 := rfl
@[simp] theorem feature_cons (M : α → β → Int) (a : α) (c : β) (w : List β) :
    feature M a (c::w) = M a c * feature M a w := rfl

/-- Exact tensor power expansion of an arbitrary integer row inner product. -/
theorem word_inner (M : α → β → Int) (cols : List β) (a b : α) (p : Nat) :
    isum (words cols p) (fun w => feature M a w * feature M b w) =
    (isum cols (fun c => M a c * M b c))^p := by
  induction p with
  | zero => simp [words]
  | succ p ih =>
    rw [words, isum_flatMap]
    simp only [isum_map, feature_cons]
    have h : ∀ c, isum (words cols p) (fun w => (M a c * feature M a w) * (M b c * feature M b w)) =
        (M a c * M b c) * (isum cols (fun d => M a d * M b d))^p := by
      intro c
      rw [← ih, ← isum_mul_left]
      apply isum_congr
      intro w
      ac_rfl
    calc
      _ = isum cols (fun c => (M a c * M b c) * (isum cols (fun d => M a d * M b d))^p) := by
        apply isum_congr; exact h
      _ = _ := by rw [isum_mul_right, Int.pow_succ]; ac_rfl

/-- Pairwise products sum to the square of the one-row sum. -/
theorem row_product_square (rows : List α) (f : α → Int) :
    isum rows (fun a => isum rows (fun b => f a * f b)) = (isum rows f)^2 := by
  calc
    _ = isum rows (fun a => f a * isum rows f) := by
      apply isum_congr; intro a; exact isum_mul_left rows (f a) f
    _ = _ := by rw [isum_mul_right]; grind

/-- Full odd-tensor identity; actually valid for every natural power p. -/
theorem tensor_square_identity (M : α → β → Int) (rows : List α) (cols : List β) (p : Nat) :
    isum rows (fun a => isum rows (fun b => (isum cols (fun c => M a c * M b c))^p)) =
    isum (words cols p) (fun w => (isum rows (fun a => feature M a w))^2) := by
  calc
    _ = isum rows (fun a => isum rows (fun b => isum (words cols p) (fun w => feature M a w * feature M b w))) := by
      apply isum_congr; intro a
      apply isum_congr; intro b
      exact (word_inner M cols a b p).symm
    _ = isum rows (fun a => isum (words cols p) (fun w => isum rows (fun b => feature M a w * feature M b w))) := by
      apply isum_congr; intro a
      exact isum_swap rows (words cols p) (fun b w => feature M a w * feature M b w)
    _ = isum (words cols p) (fun w => isum rows (fun a => isum rows (fun b => feature M a w * feature M b w))) := by
      exact isum_swap rows (words cols p) (fun a w => isum rows (fun b => feature M a w * feature M b w))
    _ = _ := by
      apply isum_congr; intro w
      exact row_product_square rows (fun a => feature M a w)

/-- Tensor Gram moments are nonnegative without any sign-matrix hypothesis. -/
theorem tensor_moment_nonneg (M : α → β → Int) (rows : List α) (cols : List β) (p : Nat) :
    0 ≤ isum rows (fun a => isum rows (fun b => (isum cols (fun c => M a c * M b c))^p)) := by
  rw [tensor_square_identity]
  apply isum_nonneg
  intro w
  let z := isum rows (fun a => feature M a w)
  change 0 ≤ z^2
  rw [show z^2 = z*z by grind]
  rcases Int.le_total 0 z with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

/-- The two conflicting column-pattern products, expressed as squared sums. -/
theorem conflict_same (a b c d : Int) :
    16*a*d = ((a+b+c+d)+(a-b-c+d))^2 - ((c+d-a-b)+(b+d-a-c))^2 := by grind

theorem conflict_opposite (a b c d : Int) :
    16*b*c = ((a+b+c+d)-(a-b-c+d))^2 - ((c+d-a-b)-(b+d-a-c))^2 := by grind

/-- The absolute-difference term in the min-conflict formula. -/
theorem conflict_difference (a b c d : Int) :
    (a+b+c+d)*(a-b-c+d)-(c+d-a-b)*(b+d-a-c) = 4*(a*d-b*c) := by grind

#print axioms word_inner
#print axioms tensor_square_identity
#print axioms tensor_moment_nonneg
#print axioms conflict_same
#print axioms conflict_opposite
#print axioms conflict_difference

end CrownConflict30
