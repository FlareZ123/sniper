import Lean

/-! Algebraic core of the endpoint criterion. The analytic input (trigamma
comparison and differentiation) is proved in the accompanying manuscript. -/
namespace GammaEndpoint150

-- t = s-1 >= 0, b = a+2 > 0.  This is the exact scaled
-- difference between the linearized logarithmic derivative and Q'/Q.
theorem quadratic_cross (b t : Rat) :
    (b + 2*t) * (b*(1+t)+t*t) - (b+2*t)*(b*(1+t)) =
      (b+2*t)*t*t := by
  grind

theorem quadratic_dom (b t : Rat) (hb : 0 < b) (ht : 0 <= t) :
    (b+2*t)*(b*(1+t)) <= (b+2*t)*(b*(1+t)+t*t) := by
  have h1 : 0 <= b+2*t := by grind
  have hsq := Rat.mul_nonneg ht ht
  have h2 : b*(1+t) <= b*(1+t)+t*t := by grind
  exact Rat.mul_le_mul_of_nonneg_left h2 h1

theorem linear_cross (c t : Rat) :
    (1+t)*(1+c) - (1+c+t) = c*t := by
  grind

-- A difference of reciprocal squares, cross-multiplied. This supplies
-- the termwise trigamma comparison for positive arguments >= 1.
theorem shift_product (x t : Rat) (hx : 1 <= x) (ht : 0 <= t) :
    x+t <= x*(1+t) := by
  have hx' : 0 <= x-1 := by grind
  have h : 0 <= (x-1)*t := Rat.mul_nonneg hx' ht
  grind

theorem square_compare (x t : Rat) (hx : 1 <= x) (ht : 0 <= t) :
    (x+t)*(x+t) <= (x*(1+t))*(x*(1+t)) := by
  have h : x+t <= x*(1+t) := shift_product x t hx ht
  have hp : 0 <= x+t := by grind
  have hp' : 0 <= x*(1+t) := by grind
  calc
    (x+t)*(x+t) <= (x+t)*(x*(1+t)) := Rat.mul_le_mul_of_nonneg_left h hp
    _ <= (x*(1+t))*(x*(1+t)) := Rat.mul_le_mul_of_nonneg_right h hp'

-- Sufficient algebraic half of the sharp quadratic endpoint test.
theorem quadratic_endpoint (b t h d : Rat) (hb : 0 < b) (ht : 0 < t)
    (hh : 0 < h) (hd : 2 <= b*(1+d))
    (hbound : (1+d)*t <= h*(1+t)-1) :
    b+2*t < h*(b*(1+t)+t*t) := by
  have ht0 : 0 <= t := Rat.le_of_lt ht
  have hb0 : 0 <= b := Rat.le_of_lt hb
  have h1 := Rat.mul_le_mul_of_nonneg_left hbound hb0
  have h2 := Rat.mul_le_mul_of_nonneg_right hd ht0
  have h3 := Rat.mul_pos (Rat.mul_pos hh ht) ht
  grind

-- Finite sum closure of factor-wise bounds: if each factor's log derivative
-- has the endpoint affine-majorant in (s-1)/s, the product does too.
def fold (l : List (Rat × Rat × Rat)) : Rat × Rat × Rat :=
  l.foldr (fun p a => (p.1+a.1, p.2.1+a.2.1, p.2.2+a.2.2)) (0,0,0)

theorem sum_majorant (l : List (Rat × Rat × Rat)) (t : Rat)
    (h : ∀ p ∈ l, p.1 <= p.2.1+p.2.2*t) :
    (fold l).1 <= (fold l).2.1+(fold l).2.2*t := by
  induction l with
  | nil => simp [fold]; grind
  | cons p l ih =>
    have hp := h p (by simp)
    have hl := ih (fun q hq => h q (by simp [hq]))
    simp only [fold, List.foldr_cons] at *
    grind

#print axioms quadratic_cross
#print axioms quadratic_dom
#print axioms linear_cross
#print axioms shift_product
#print axioms square_compare
#print axioms quadratic_endpoint
#print axioms sum_majorant
end GammaEndpoint150
