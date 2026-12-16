import Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
/-! Scalar identities and inequalities for the threefold chord theorem.
The geometric reduction and exact interval search are separate. -/
section
variable {R : Type} [Lean.Grind.Field R] [Lean.Grind.IsCharP R 0]

def det (a b c d : R) : R := a*d-b*c

theorem normal_endpoint1 (x y : R) :
  (1+y)*x-(x-1/2)*y=x+y/2 := by grind

theorem normal_endpoint2 (x y : R) :
  (1-y)*x+(x-1/2)*y=x-y/2 := by grind

theorem orbit_chord (x y : R) : x*(-3*y/2)+(3*y/4)*(2*x)=0 := by grind

theorem cross_chord (x y : R) : (-y)*(1+x)+(1+x)*y=0 := by grind

theorem normal_budget1 (x y : R) :
  x*(2*x+y)-(x+y/2)=(x-1/2)*(2*x+y) := by grind

theorem normal_budget2 (x y : R) :
  x*(2*x-y)-(x-y/2)=(x-1/2)*(2*x-y) := by grind

theorem triangle_cut (x : R) :
  6*x*x-(2/3)*(2*x-1)*(2*x-1)=(2/3)*(5*x*x+4*x-1) := by grind

theorem cross_combination1 (x y : R) :
  2*(1+x)*(x-1-y/2)+(2*(1+x)*(1-x)-3*y*y/2) =
  -y*(1+x+3*y/2) := by grind

theorem cross_combination2 (x y : R) :
  2*(1+x)*(x-1+y/2)+(2*(1+x)*(1-x)-3*y*y/2) =
  y*(1+x-3*y/2) := by grind

theorem cross_delta (x y : R) :
  2*(1+x)*(1-x)-3*y*y/2=2*(1-x*x-3*y*y/4) := by grind

theorem cross_clear (C B x d H1 H2 : R) :
  (2*C*H1+x*d)*(C-B)+(2*C*H2+x*d)*(C+B) =
  2*C*C*(H1+H2)+2*C*B*(H2-H1)+2*C*x*d := by grind

theorem adjacent_det (a b c d e f : R) :
  det c d e f*(a*c+b*d)+det a b c d*(e*c+f*d) =
  (c*c+d*d)*det a b e f := by unfold det; grind

theorem square_majorant (z L : R) : z*z+L*L-2*L*z=(z-L)*(z-L) := by grind

theorem near_triangle_factor (x : R) :
  (5*(11/16: R)*(11/16)-2*(11/16)-1)-(5*x*x-2*x-1) =
  (11/16-x)*(5*(11/16+x)-2) := by grind
end

section
variable {R : Type} [Lean.Grind.Field R] [Lean.Grind.IsCharP R 0]
  [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem near_triangle_bound (x : R) (hx : 1/2<=x) (hx' : x<=11/16) :
  (2/3)*(5*x*x+4*x-1)<=4*x := by
  have h1 : 0 <= (11/16:R)-x := by grind
  have h2 : 0 < 5*(11/16+x)-2 := by grind
  have h3 : 0 <= (11/16-x)*(5*(11/16+x)-2) := by
    rcases (show 0=11/16-x ∨ 0<11/16-x by grind) with h | h
    · grind
    · have := Lean.Grind.OrderedRing.mul_lt_mul_of_pos_right h h2
      grind
  have h4 := near_triangle_factor x
  grind

theorem cross_den_positive (x y : R) (hx : 11/16<=x) (hy : y<=1) :
  0<1+x-3*y/2 := by grind

theorem cross_delta_nonnegative (x y : R) (h : x*x+3*y*y/4<=1) :
  0<=2*(1+x)*(1-x)-3*y*y/2 := by
  have e := cross_delta x y
  grind

theorem strict_rational_ratio : (1677/1250:R)*(1677/1250) < 9/5 := by grind
end
#print axioms adjacent_det
#print axioms near_triangle_bound
#print axioms cross_delta_nonnegative
#print axioms strict_rational_ratio
