import Std

-- Algebraic and interval-support checks used in the reciprocal reduction.
-- These are not a formalization of the discriminant or complex analysis.
namespace DiscBoundary

-- Cleared barycentric weight identity for knot insertion.
theorem insert_weight (a b u z : Int) :
    (b-u)*(z-a)+(u-a)*(z-b) = (b-a)*(z-u) := by
  grind

-- The two smaller knot windows have no gap in their support.
theorem adjacent_support (z0 z1 zr zlast r : Nat)
    (hr : 1 <= r) (_h0 : z0 < z1) (h1 : z1 + r - 1 <= zr)
    (_h2 : zr < zlast) (h3 : r <= zr) : z1 <= zr-r+1 := by
  omega

-- Identity for the extra even boundary factor's affine change of variable.
theorem even_shift (t w : Int) :
    (1-t*t)*w-(1-t)*(1-t) = (1-t)*((1+t)*w-(1-t)) := by
  grind

theorem square_rotation (a b : Int) :
    (a+b)^2+(a-b)^2 = 2*(a^2+b^2) := by
  grind

-- Difference of opposite normalized local binomial ratios.
theorem ratio_difference (i j k : Int) :
    i^2*(j-k)*(j+k)-j^2*(i-k)*(i+k) = k^2*(j^2-i^2) := by
  grind

theorem root_log_second (a b : Int) :
    2*(2*a+b)*(a-b)-(a-b)^2 = 3*(a^2-b^2) := by
  grind

theorem even_scaling (m : Int) :
    3*(m*m*(4*m-2)-(2*m-1)*(2*m)*(2*m-1))
      +2*(2*m)*(2*m-1)*(2*m-2) = 2*m*(m-1)*(2*m-1) := by
  grind

theorem odd_scaling (m : Int) :
    3*(m*m*(2*m+2)-m*(2*m+1)*(2*m))
      +(2*m+1)*(2*m)*(2*m-1) = 2*m*(m-1)*(m+1) := by
  grind

-- Exact inequalities with denominators cleared, R=1/10.
theorem rouche_bound : 17*100*2 < 4*10*98 := by decide
theorem derivative_bound : 7*10000*4 < 3*10*98*98 := by decide
theorem mismatch_bound : 100*10 < 92*11 := by decide

#print axioms insert_weight
#print axioms adjacent_support
#print axioms even_shift
#print axioms square_rotation
#print axioms ratio_difference
#print axioms root_log_second
#print axioms even_scaling
#print axioms odd_scaling
#print axioms rouche_bound
#print axioms derivative_bound
#print axioms mismatch_bound
end DiscBoundary
