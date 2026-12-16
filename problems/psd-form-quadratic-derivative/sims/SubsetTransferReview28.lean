import Std

-- The exact polynomial identity underlying the discriminant test.
theorem transfer_dual_square (a b c h w : Int) :
  15 * (2*a*c + 30*a*w*h*h - 4*w*b*h) * a =
  2 * (15*a*a*c - w*b*b) + 2*w*(15*a*h-b)*(15*a*h-b) := by
  grind

-- Sum the sixteen paired inequalities and compare to the singleton.
-- A = sum of the 16 paired weights, B = last singleton weight.
theorem cover_dual_zero (A B : Int) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (pairs : 17*A ≥ 16*(A+B)) (single : 2*A ≤ 31*B) : A=0 ∧ B=0 := by
  omega

-- The weighted pure-derivative minor has a strictly positive diagonal excess.
theorem weighted_excess (cross diag : Int) (hc : 0 < cross) :
    0 < (12*cross + 2*diag) - 2*diag := by omega

#print axioms transfer_dual_square
#print axioms cover_dual_zero
#print axioms weighted_excess
