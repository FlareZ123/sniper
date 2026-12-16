import Std

/- Finite rational algebra behind the surface-area sandwich.
   The real geometric bridge and Alexandrov--Fenchel inequality are external
   to this certificate; it does not claim to formalize convex geometry. -/
namespace SurfaceAreaCritic

def moments (xs : List (Rat × Rat)) : Rat × Rat × Rat :=
  match xs with
  | [] => (0, 0, 0)
  | (w,t) :: rest => (w+(moments rest).1, w*t+(moments rest).2.1, w*t*t+(moments rest).2.2)

def squares (m : Rat) (xs : List (Rat × Rat)) : Rat :=
  match xs with
  | [] => 0
  | (w,t) :: rest => w*(t-m)*(t-m) + squares m rest

 theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  have ht : 0 ≤ x ∨ x ≤ 0 := Rat.le_total
  rcases ht with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have h := Rat.mul_nonneg hn hn
    grind

 theorem weighted_square_nonneg (w x : Rat) (hw : 0 ≤ w) : 0 ≤ w*x*x := by
  have h := Rat.mul_nonneg hw (sq_nonneg x)
  grind

 theorem squares_nonneg (m : Rat) (xs : List (Rat × Rat))
    (hp : ∀ a ∈ xs, 0 < a.1) : 0 ≤ squares m xs := by
  induction xs with
  | nil => simp [squares]
  | cons a xs ih =>
    rcases a with ⟨w,t⟩
    have hw : 0 < w := hp (w,t) (by simp)
    have hr : ∀ a ∈ xs, 0 < a.1 := by
      intro a ha
      exact hp a (by simp [ha])
    have h1 := weighted_square_nonneg w (t-m) (Rat.le_of_lt hw)
    have h2 := ih hr
    simpa [squares] using Rat.add_nonneg h1 h2

 theorem centered_identity (m : Rat) (xs : List (Rat × Rat)) :
    squares m xs = (moments xs).2.2 - 2*m*(moments xs).2.1 + m*m*(moments xs).1 := by
  induction xs with
  | nil => simp [moments, squares] <;> grind
  | cons a xs ih =>
    rcases a with ⟨w,t⟩
    cases h : moments xs with
    | mk x bc =>
      rcases bc with ⟨y,z⟩
      simp [moments, squares, h] at ih ⊢
      grind

 theorem zero_squares_forces (m : Rat) (xs : List (Rat × Rat))
    (hp : ∀ a ∈ xs, 0 < a.1) (hz : squares m xs = 0) :
    ∀ a ∈ xs, a.2 = m := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rcases a with ⟨w,t⟩
    have hw : 0 < w := hp (w,t) (by simp)
    have hr : ∀ a ∈ xs, 0 < a.1 := by
      intro a ha
      exact hp a (by simp [ha])
    have h1 := weighted_square_nonneg w (t-m) (Rat.le_of_lt hw)
    have h2 := squares_nonneg m xs hr
    simp [squares] at hz
    have h3 : w*(t-m)*(t-m)=0 := by grind
    have h4 : squares m xs = 0 := by grind
    have h5 : t = m := by
      rcases Rat.mul_eq_zero.mp h3 with h | h
      · rcases Rat.mul_eq_zero.mp h with h | h
        · grind
        · grind
      · grind
    intro a ha
    rcases List.mem_cons.mp ha with h | h
    · simpa [h] using h5
    · exact ih hr h4 a h

 theorem surface_sandwich (xs : List (Rat × Rat)) (m : Rat)
    (hp : ∀ a ∈ xs, 0 < a.1)
    (hW : 0 < (moments xs).1)
    (hMean : m*(moments xs).1 = (moments xs).2.1)
    (hAF : (moments xs).1*(moments xs).2.2 ≤ (moments xs).2.1*(moments xs).2.1) :
    ∀ a ∈ xs, a.2 = m := by
  let W := (moments xs).1
  let U := (moments xs).2.1
  let T := (moments xs).2.2
  change 0 < W at hW
  change m*W = U at hMean
  change W*T ≤ U*U at hAF
  have hid := centered_identity m xs
  change squares m xs = T-2*m*U+m*m*W at hid
  have hm : W*squares m xs = W*T-U*U := by grind
  have hnon := squares_nonneg m xs hp
  have hz : squares m xs = 0 := by
    by_cases hn : squares m xs = 0
    · exact hn
    · have hpos : 0 < squares m xs := by grind
      have hprod := Rat.mul_pos hW hpos
      grind
  exact zero_squares_forces m xs hp hz

#print axioms sq_nonneg
#print axioms weighted_square_nonneg
#print axioms squares_nonneg
#print axioms centered_identity
#print axioms zero_squares_forces
#print axioms surface_sandwich
end SurfaceAreaCritic
