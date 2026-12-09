import Std

namespace AffineRankThree100

def e1 (a b c d : Int) := a+b+c+d
def e2 (a b c d : Int) := a*b+a*c+a*d+b*c+b*d+c*d
def e3 (a b c d : Int) := a*b*c+a*b*d+a*c*d+b*c*d

theorem newton2 (a b c d : Int) :
    a^2+b^2+c^2+d^2 = e1 a b c d ^ 2 - 2*e2 a b c d := by
  unfold e1 e2
  grind

theorem newton3 (a b c d : Int) :
    a^3+b^3+c^3+d^3 = e1 a b c d ^ 3 - 3*e1 a b c d * e2 a b c d + 3*e3 a b c d := by
  unfold e1 e2 e3
  grind

theorem quartic_roots (a b c d x : Int) :
    (x-a)*(x-b)*(x-c)*(x-d) =
      x^4 - e1 a b c d*x^3 + e2 a b c d*x^2 - e3 a b c d*x + a*b*c*d := by
  unfold e1 e2 e3
  grind

theorem pair_cube (a b : Int) :
    a^3+b^3=(a+b)*((a+b)^2-3*a*b) := by grind

theorem pair_difference (a b : Int) :
    b^2-a^2=(b+a)*(b-a) := by grind

theorem divisibility_pair_cube (a b k : Int) (h : a+b=3*k) :
    9 ∣ a^3+b^3 := by
  refine ⟨k*(3*k^2-a*b), ?_⟩
  grind

theorem pair_sum_relation (a b c d e f t : Int) :
    (t^2*(a+b)+c+d+e+f) - (a+b+c+d+e+f) = (t^2-1)*(a+b) := by grind

theorem binary_polar_det (A D alpha beta : Int) :
    (3*A*alpha+D*beta)*0-(D*alpha)^2=-(D*alpha)^2 := by grind

-- Veronese rows for three distinct affine ratios; the determinant is Vandermonde.
theorem veronese_det (a b c : Int) :
    (b*c^2-b^2*c) - (a*c^2-a^2*c) + (a*b^2-a^2*b) = (b-a)*(c-a)*(c-b) := by grind

end AffineRankThree100

#print axioms AffineRankThree100.newton2
#print axioms AffineRankThree100.newton3
#print axioms AffineRankThree100.quartic_roots
#print axioms AffineRankThree100.pair_cube
#print axioms AffineRankThree100.pair_difference
#print axioms AffineRankThree100.divisibility_pair_cube
#print axioms AffineRankThree100.pair_sum_relation
#print axioms AffineRankThree100.binary_polar_det
#print axioms AffineRankThree100.veronese_det
