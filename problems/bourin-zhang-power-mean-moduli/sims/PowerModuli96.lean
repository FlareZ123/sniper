import Std

/-! Rational algebra for the exact two-dimensional arithmetic symmetric
modulus bound. Spectral calculus, convexity, and the supporting-functional
argument remain in the analytic manuscript. -/
namespace PowerModuli96

def sq (x : Rat) : Rat := x*x

theorem sq_nonneg (x : Rat) : 0 ≤ sq x := by
  unfold sq
  by_cases hx : 0 ≤ x
  · exact Rat.mul_nonneg hx hx
  · have hx2 : 0 ≤ -x := by grind
    have hp : 0 ≤ (-x)*(-x) := Rat.mul_nonneg hx2 hx2
    grind

-- The Gram matrix of the supporting functional, multiplied by
-- the first row of the candidate (in SVD coordinates).
theorem gram_first (s d x y : Rat) (h : x*x+y*y=1) :
  (1+s*s*d*d*x*x)*x+(s*d*d*x*y)*(s*y) = (1+s*s*d*d)*x := by
  have h2 : (s*s*d*d*x)*(x*x+y*y-1)=0 := by grind
  grind

theorem gram_second (s d x y : Rat) :
  (s*d*d*x*y)*x+(1-d*d*x*x)*(s*y) = s*y := by grind

-- Both nonzero row coordinates cannot form an eigenvector.
theorem eigen_obstruction (s d x y e : Rat) (hs : 0 < s) (hd : 0 < d)
    (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1+s*s*d*d)*x=e*x) (h2 : s*y=e*(s*y)) : False := by
  have h3 : s*y ≠ 0 := by
    intro h
    have hh := Rat.mul_eq_zero.mp h
    grind
  have h4 : e=1 := by
    have hz : (e-1)*(s*y)=0 := by grind
    have hz2 := Rat.mul_eq_zero.mp hz
    grind
  have h5 : s*s*d*d=0 := by
    have hz : (s*s*d*d)*x=0 := by grind
    have hz2 := Rat.mul_eq_zero.mp hz
    grind
  have h6 : 0 < s*s := Rat.mul_pos hs hs
  have h7 : 0 < d*d := Rat.mul_pos hd hd
  have h8 : 0 < (s*s)*(d*d) := Rat.mul_pos h6 h7
  grind

-- Scalar endpoint: with r^2+z^2=1, Cauchy yields
-- (r+z/2)^2<=5/4.
theorem endpoint_bound (r z : Rat) (h : r*r+z*z=1) :
    (r+z/2)*(r+z/2) ≤ 5/4 := by
  have h2 := sq_nonneg (r/2-z)
  unfold sq at h2
  grind

theorem product_max (a b : Rat) (h : a+b=1) : a*b ≤ 1/4 := by
  have h2 := sq_nonneg (a-b)
  unfold sq at h2
  have h3 : (a+b)*(a+b)=1 := by rw [h]; decide +kernel
  grind

theorem first_scalar_term (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x*x+y*y=1) : 1 ≤ x+y := by
  have h2 : 0 ≤ x*y := Rat.mul_nonneg hx hy
  by_cases hn : 1 ≤ x+y
  · exact hn
  · have h3 : 0 < (1-x-y)*(1+x+y) := Rat.mul_pos (by grind) (by grind)
    grind

theorem denom_bound (t x : Rat) (ht : 0 ≤ t) (ht4 : t ≤ 1/4)
    (hx : 0 ≤ x) : 1/2 ≤ 1-2*t*(1-x) := by
  have h2 : 0 ≤ t*x := Rat.mul_nonneg ht hx
  grind

-- Squared sharp witness: h^2=4/5, d=1/5, hence F^2=5/4.
theorem sharp_witness : (4/5 : Rat)+2*(1/5)+(1/5)*(1/5)/(4/5)=5/4 := by decide +kernel

-- B=(2/5,-3/10;3/10,2/5), C=(0,0;1,0).
-- B is a scalar multiple of a rotation, and the sum's real
-- Pauli parameters have a=2/5, b=4/5, v=1/2.
theorem witness_parameters :
    (2/5 : Rat)*(2/5)+(3/10)*(3/10)=1/4 ∧
    (2/5 : Rat)*(2/5)+(4/5)*(4/5)=4/5 ∧
    (2/5 : Rat)*(1/2)=1/5 := by decide +kernel

#print axioms gram_first
#print axioms gram_second
#print axioms eigen_obstruction
#print axioms endpoint_bound
#print axioms product_max
#print axioms first_scalar_term
#print axioms denom_bound
#print axioms sharp_witness
#print axioms witness_parameters
end PowerModuli96
