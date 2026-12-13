import Std.Tactic

-- All declarations below are scalar algebra or rational constant checks.
-- The graph and real spectral arguments are in the accompanying manuscript.

theorem variance_gap_identity (c d x y : Int) :
  (x+y)*(c+d-x-y) - 2*(x*(c-x)+y*(d-y)) =
  (x-y)^2+(d-c)*(x-y) := by grind

-- Adjacent-order defect, after clearing denominators.  Here h = y-x,
-- c=d-1; the chord between x=0 and x=c has nonnegative endpoints.
theorem adjacent_defect_chord (d x h : Int) :
  let c := d-1
  c*(d*(h*h-h)+x*(c-x)+(x+h)*(d-x-h)) =
    (c-x)*((d-1)*h*h) + x*((d-1)*(1-h)^2) + 2*c*x*(c-x) := by
  grind

-- For d-c=2, D = T(c+d-T)-4*V_bound.  Multiply by c*d.
theorem two_gap_chord (d x h : Int) :
  let c := d-2
  c*d*(h*h-2*h) + 2*d*x*(c-x) + 2*c*(x+h)*(d-x-h) =
    c*((c-x)*h*h+x*(2-h)^2) + 2*(d+c)*x*(c-x) := by
  grind

-- Lorentz-triangle application: the individual vector norm identity.
theorem local_mass_identity (x y r : Int) :
  (x*x+y*y+r)^2-r*r-4*x*x*y*y =
    (x*x-y*y)^2+2*(x*x+y*y)*r := by grind

theorem cross_overlap_identity (x y u v : Int) :
  (x*u+y*v)^2-(x*y+u*v)^2 = -(x*x-v*v)*(y*y-u*u) := by grind

theorem product_difference (x y : Int) :
  (x-y)^2+4*x*y = (x+y)^2 := by grind

-- Constant bounds for the uniform large-weight theorem.
theorem large_cutoff_constants :
  (2 : Nat)*16^2 < 23^2 ∧
  (2 : Nat)*8^2 < 16*3^2 ∧
  (7 : Nat)-2*3=1 ∧
  (2 : Nat)*17*256 < 178*49 ∧
  (178 : Nat)*2 < 32^2 := by decide

-- For the small-weight comparison with d>=2, the positive margin
-- after replacing r=s^{-1}d by 1/(4d) is represented by this identity.
theorem adjacent_margin_num (d : Int) :
  7*(2*d-1)*(128*d*d-1) - 128*d*(d-1)*(14*d+5) =
    256*d*d+626*d+7 := by grind

#print axioms variance_gap_identity
#print axioms adjacent_defect_chord
#print axioms two_gap_chord
#print axioms local_mass_identity
#print axioms cross_overlap_identity
#print axioms product_difference
#print axioms large_cutoff_constants
#print axioms adjacent_margin_num
