import Std

namespace Branden28

-- Algebraic cores of the two analytic arguments, over an exact ordered field.
theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have := Rat.mul_nonneg hn hn
    grind

theorem sq_pos (x : Rat) (hx : x ≠ 0) : 0 < x*x := by
  by_cases h : 0 < x
  · exact Rat.mul_pos h h
  · have hn : 0 < -x := by grind
    have := Rat.mul_pos hn hn
    grind

-- Curvature bound for a cluster of L^2 zeros each at distance <= L+1.
theorem cluster_lower_bound (L : Rat) (hL : 2 ≤ L) :
    4/9 ≤ L*L/((L+1)*(L+1)) := by
  have hd : 0 < (L+1)*(L+1) := Rat.mul_pos (by grind) (by grind)
  apply Rat.le_of_mul_le_mul_right (c := (L+1)*(L+1)) _ hd
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hd)]
  have h := Rat.mul_nonneg (show 0 ≤ L-2 by grind) (show 0 ≤ 5*L+2 by grind)
  grind

-- Im(1/(a+ib)) = -b/(a^2+b^2). The bound needed for the Herglotz mass.
theorem reciprocal_im_bound (a b eta : Rat) (hη : 0 < eta) (hb : eta ≤ b) :
    eta*((a/(a*a+b*b))*(a/(a*a+b*b)) + ((-b)/(a*a+b*b))*((-b)/(a*a+b*b))) ≤ b/(a*a+b*b) := by
  have hden : 0 < a*a+b*b := by
    have := sq_nonneg a
    have := sq_pos b (by grind)
    grind
  let d := a*a+b*b
  change eta*((a/d)*(a/d)+((-b)/d)*((-b)/d)) ≤ b/d
  have hd : 0 < d := hden
  have hd2 := Rat.mul_pos hd hd
  have h := Rat.mul_nonneg (show 0 ≤ b-eta by grind) (Rat.le_of_lt hd)
  have hu : (a/d)*d = a := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hv : ((-b)/d)*d = -b := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hw : (b/d)*d = b := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have hdab : d = a*a+b*b := rfl
  apply Rat.le_of_mul_le_mul_right (c := d*d) _ hd2
  have hu2 : (a/d)*(a/d)*(d*d)=a*a := by grind
  have hv2 : ((-b)/d)*((-b)/d)*(d*d)=b*b := by grind
  have hw2 : (b/d)*(d*d)=b*d := by grind
  calc
    eta*((a/d)*(a/d)+((-b)/d)*((-b)/d))*(d*d) = eta*((a/d)*(a/d)*(d*d)+((-b)/d)*((-b)/d)*(d*d)) := by grind
    _ = eta*(a*a+b*b) := by rw [hu2,hv2]
    _ = eta*d := rfl
    _ ≤ b*d := Rat.mul_le_mul_of_nonneg_right hb (Rat.le_of_lt hd)
    _ = (b/d)*(d*d) := hw2.symm

-- Finite exceptional roots contribute at most 4V/x^2; N fixed lower roots
-- each contribute at most -eta/(4x^2), for sufficiently large real |x|.
theorem phase_domination (x V N eta : Rat) (hx : x ≠ 0) (h : 16*V < N*eta) :
    4*V/(x*x) - N*eta/(4*x*x) < 0 := by
  let d := x*x
  let e := 4*x*x
  have hd : 0 < d := sq_pos x hx
  have he : 0 < e := by dsimp [e,d] at *; grind
  have hr : e = 4*d := by dsimp [e,d]; grind
  change 4*V/d - N*eta/e < 0
  have h1 : (4*V/d)*d = 4*V := Rat.div_mul_cancel (Rat.ne_of_gt hd)
  have h2 : (N*eta/e)*e = N*eta := Rat.div_mul_cancel (Rat.ne_of_gt he)
  apply Rat.lt_of_mul_lt_mul_right (c := e)
  · have hh : (4*V/d)*e = 16*V := by grind
    grind
  · exact Rat.le_of_lt he

-- Correctly scaled Blaschke mass bound for zeros above a shifted line.
theorem shifted_count (n k C delta : Rat) (hd : 0 < delta)
    (h : n*(delta/4) ≤ k*C*C/(2*delta)) :
    n ≤ 2*k*C*C/(delta*delta) := by
  have hd2 := Rat.mul_pos hd hd
  apply Rat.le_of_mul_le_mul_right (c := delta*delta) _ hd2
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hd2)]
  have he : 0 < 2*delta := by grind
  have hq : (k*C*C/(2*delta))*(2*delta)=k*C*C := Rat.div_mul_cancel (Rat.ne_of_gt he)
  have hh := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (show 0 < 4*delta by grind))
  grind

-- Logarithmic permanent bound, optimized over the contour height.
theorem optimal_contour (t delta : Rat) : 4*t*(delta-t) ≤ delta*delta := by
  have := sq_nonneg (delta-2*t)
  grind

theorem linear_count (n S delta : Rat) (hd : 0 < delta)
    (h : n*(delta/2) ≤ S/(2*delta)) : n ≤ S/(delta*delta) := by
  have hd2 := Rat.mul_pos hd hd
  apply Rat.le_of_mul_le_mul_right (c := delta*delta) _ hd2
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hd2)]
  have he : 0 < 2*delta := by grind
  have hq : (S/(2*delta))*(2*delta)=S := Rat.div_mul_cancel (Rat.ne_of_gt he)
  have hh := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt he)
  grind

#print axioms optimal_contour
#print axioms linear_count
#print axioms cluster_lower_bound
#print axioms reciprocal_im_bound
#print axioms phase_domination
#print axioms shifted_count
end Branden28
