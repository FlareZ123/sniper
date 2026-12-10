import Std

/-! Integer algebra in the centered theta expansion. The analytic
Jacobi product, uniform limit and argument-principle steps are in prose. -/
namespace DeformedTheta112

-- Twice the centered exponent A(k)=k(k+1)/2.
def A2 (k : Int) : Int := k*(k+1)
-- Twelve times B(k)=k(k+1)(2k+1)/12.
def B12 (k : Int) : Int := k*(k+1)*(2*k+1)

-- Exponents of q after scaling x=-n q^(1-n) w and dividing
-- by the n-th term: (j-n)(j-n+1)/2.
theorem centered_exponent (j n : Int) :
  j*(j-1)+2*j*(1-n)+n*(n-1) = A2 (j-n) := by
  unfold A2
  grind

theorem even_pair (k : Int) : A2 (-k-1)=A2 k := by
  unfold A2
  grind

theorem odd_pair (k : Int) : B12 (-k-1) = -B12 k := by
  unfold B12
  grind

-- Faulhaber recurrences; signed sums for all integer k.
theorem sum_linear (k : Int) : A2 k - A2 (k-1) = 2*k := by
  unfold A2
  grind

theorem sum_square (k : Int) : B12 k - B12 (k-1) = 6*k*k := by
  unfold B12
  grind

theorem sum_cube (k : Int) : A2 k * A2 k - A2 (k-1)*A2 (k-1) = 4*k*k*k := by
  unfold A2
  grind

-- Theta(t)/Theta'(0) = t - t^2/2 + (1/6-g)t^3 + ... .
-- Twelve times B(D)Theta(0)/Theta'(0) is -12*g.
theorem second_correction (g : Int) :
  2*(1-6*g)+3*(-1)+1 = -12*g := by omega

-- At third order the cross terms cancel using q*d_q Theta=A(D)Theta.
-- If C is the first derivative, Cq its q-log derivative, and dg the
-- q-log derivative of g, the numerator equals -dg*C.
theorem third_correction (g C Cq dg : Int) :
  g*Cq-dg*C-g*Cq = -dg*C := by grind

-- General finite-product defect inequality, numerator-cleared.
-- If 0<=a<=b and 0<=c<=d, then 1-ac/(bd) <= (1-a/b)+(1-c/d).
theorem product_defect (a b c d : Int) (hab : a<=b) (hcd : c<=d) :
  b*d-a*c <= (b*d-a*d)+(b*d-b*c) := by
  have h : 0 <= (b-a)*(d-c) := Int.mul_nonneg (by omega) (by omega)
  grind

-- Exact constants for the phase-aware midcircle estimate.
def r0 : Rat := 66/125
def cMin : Rat := 4*r0^3
def c0 : Rat := 2159/2500
def H (c : Rat) : Rat := 1-2*r0*c+2*r0^4*(8*c^4-8*c^2+1)
def Hp (c : Rat) : Rat := -2*r0+2*r0^4*(32*c^3-16*c)
def tail : Rat := 2*r0^9/(1-r0^7)

theorem disk_constants :
  0 < r0 ∧ r0 < 1 ∧ cMin < c0 ∧ c0 < 1 ∧
  96*cMin^2 > 16 ∧
  1-2*r0*cMin-2*r0^4 > tail ∧
  H c0 + Hp c0*(cMin-c0) > tail ∧
  H c0 + Hp c0*(1-c0) > tail := by decide +kernel

theorem radius_value : r0^2 = (4356:Rat)/15625 := by decide +kernel

#print axioms centered_exponent
#print axioms even_pair
#print axioms odd_pair
#print axioms sum_linear
#print axioms sum_square
#print axioms sum_cube
#print axioms second_correction
#print axioms third_correction
#print axioms product_defect
#print axioms disk_constants
#print axioms radius_value
end DeformedTheta112
