import Lean

namespace PS4MarkedMoments139

def sm (f : α → Rat) : List α → Rat
  | [] => 0
  | a::as => f a + sm f as

theorem row_sum_linear (xs : List (Rat × Rat × Rat)) (a b : Rat) :
    sm (fun x => x.1*(a+b*x.2.1+b*x.2.2)) xs =
      a*sm (fun x => x.1) xs + b*sm (fun x => x.1*x.2.1) xs +
        b*sm (fun x => x.1*x.2.2) xs := by
  induction xs with
  | nil => simp [sm] <;> grind
  | cons x xs ih => simp only [sm]; grind

theorem cross_zero (xs : List (Rat × Rat × Rat)) (a b : Rat)
    (h0 : sm (fun x => x.1) xs=0)
    (h1 : sm (fun x => x.1*x.2.1) xs=0)
    (h2 : sm (fun x => x.1*x.2.2) xs=0) :
    sm (fun x => x.1*(a+b*x.2.1+b*x.2.2)) xs=0 := by
  rw [row_sum_linear,h0,h1,h2]
  grind

theorem second_moment_algebra (xs : List (Rat × Rat)) :
    sm (fun p => (p.1-p.2/3)*(p.1-p.2/3)-p.1*p.1) xs =
      -(2/3 : Rat)*sm (fun p => p.1*p.2) xs + (1/9 : Rat)*sm (fun p => p.2*p.2) xs := by
  induction xs with
  | nil => simp [sm] <;> grind
  | cons x xs ih => simp only [sm]; grind

theorem square_nonneg (a : Rat) : 0≤a*a := by
  rcases (Rat.le_total : (0 : Rat) ≤ a ∨ a ≤ 0) with ha|ha
  · exact Rat.mul_nonneg ha ha
  · have hn : 0 ≤ -a := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem sum_squares_nonneg (xs : List (Rat × Rat)) :
    0≤sm (fun p => p.2*p.2) xs := by
  induction xs with
  | nil => simp [sm] <;> grind
  | cons p xs ih => simp only [sm]; have hh := square_nonneg p.2; grind

theorem sum_squares_zero (xs : List (Rat × Rat))
    (h : sm (fun p => p.2*p.2) xs=0) : ∀ p∈xs, p.2=0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [sm] at h
    have ha := square_nonneg a.2
    have hs := sum_squares_nonneg xs
    have ha0 : a.2*a.2=0 := by grind
    have hs0 : sm (fun p => p.2*p.2) xs=0 := by grind
    have haz : a.2=0 := by grind
    intro p hp
    rcases List.mem_cons.mp hp with he|he
    · simpa [he] using haz
    · exact ih hs0 p he

theorem second_moment_rigidity (xs : List (Rat × Rat))
    (cross : sm (fun p => p.1*p.2) xs=0)
    (equal : sm (fun p => (p.1-p.2/3)*(p.1-p.2/3)-p.1*p.1) xs=0) :
    ∀ p∈xs, p.2=0 := by
  rw [second_moment_algebra,cross] at equal
  have hs : sm (fun p => p.2*p.2) xs=0 := by grind
  exact sum_squares_zero xs hs

#print axioms row_sum_linear
#print axioms cross_zero
#print axioms second_moment_algebra
#print axioms sum_squares_zero
#print axioms second_moment_rigidity

end PS4MarkedMoments139
