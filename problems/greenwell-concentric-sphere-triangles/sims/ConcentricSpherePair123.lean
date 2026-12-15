import Std

/-! Exact algebra underlying the log-radius pair comparison for concentric
sphere triangles. Analytic differentiability and the real spherical-density
comparison are proved in the accompanying manuscript, not assumed in Lean. -/
namespace ConcentricSpherePair123
set_option maxHeartbeats 0

theorem common_log_deriv_num (A B q s : Rat) (hs : s = A+B-2*q) :
    -q*s-(A-q)*(B-q) = q*q-A*B := by grind

theorem threshold_gap (A B q s : Rat) (hs : s = A+B-2*q) :
    (B-q)*(B-q)-(A-q)*(A-q) = (B-A)*s := by grind

theorem strict_square_order (A B q s : Rat) (hs : s = A+B-2*q)
    (hspos : 0 < s) (hAB : A < B) :
    (A-q)*(A-q) < (B-q)*(B-q) := by
  have h : 0 < B-A := by grind
  have h' := Rat.mul_pos h hspos
  have hg := threshold_gap A B q s hs
  grind

def capBase (s : Rat) : Rat := max 0 (1-s)

theorem capBase_antitone (x y : Rat) (h : x ≤ y) :
    capBase y ≤ capBase x := by
  unfold capBase
  grind

theorem strict_capBase (x y : Rat) (h : x < y) (hx : x < 1) :
    capBase y < capBase x := by
  unfold capBase
  grind

theorem strict_kernel (A B q : Rat) (h : q*q < A*B) :
    0 < A*B-q*q := by grind

theorem sum_pair_derivative (own out1 out2 in1 in2 : Rat)
    (h : own+out1+out2=0) :
    own+in1+in2=(in1-out1)+(in2-out2) := by grind

theorem strict_min_derivative (own out1 out2 in1 in2 : Rat)
    (h : own+out1+out2=0) (h1 : in1 < out1) (h2 : in2 < out2) :
    own+in1+in2 < 0 := by grind

theorem strict_max_derivative (own out1 out2 in1 in2 : Rat)
    (h : own+out1+out2=0) (h1 : out1 < in1) (h2 : out2 < in2) :
    0 < own+in1+in2 := by grind

#print axioms common_log_deriv_num
#print axioms threshold_gap
#print axioms strict_square_order
#print axioms capBase_antitone
#print axioms strict_capBase
#print axioms strict_kernel
#print axioms sum_pair_derivative
#print axioms strict_min_derivative
#print axioms strict_max_derivative
end ConcentricSpherePair123
