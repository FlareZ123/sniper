import Std

namespace ComparableLaplacian97

-- Scalar algebra checks; the spectral proof is analytic.
theorem det_identity (c a b r : Rat) :
    (c-b*b)*(c-a*a) - r*r*(c-a*b)*(c-a*b) =
      (1-r*r)*(c-a*b)*(c-a*b) - (b-a)*(b-a)*c := by
  grind

theorem root_det (c a b r : Rat)
    (h : (1-r*r)*(c-a*b)*(c-a*b) = (b-a)*(b-a)*c) :
    (c-b*b)*(c-a*a) = r*r*(c-a*b)*(c-a*b) := by
  have hd := det_identity c a b r
  grind

theorem square_completion (A B D x y : Rat) :
    A*(A*x*x+B*y*y-2*D*x*y) =
      (A*x-D*y)*(A*x-D*y)+(A*B-D*D)*y*y := by
  grind

theorem angle_cross_multiply (m M c : Rat)
    (h : m*(2-2*c) <= M*(2+2*c)) :
    m-M <= (m+M)*c := by
  grind

#print axioms det_identity
#print axioms root_det
#print axioms square_completion
#print axioms angle_cross_multiply

end ComparableLaplacian97
