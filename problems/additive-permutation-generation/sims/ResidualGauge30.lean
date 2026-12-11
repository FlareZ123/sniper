import Std

/-! Exact scalar algebra used in the deletion response and determinant proof.
The real matrix, contraction and probability arguments are separate. -/

theorem resolvent_scalar (t : Int) : t*t - t*(1+t) = -t := by grind

theorem residual_square (g h q v : Int) (hq : h = g*q) :
    h*q = 2*h*v - g*v*v + g*(q-v)*(q-v) := by grind

theorem pair_overlap_moment (a b c q2 q3 q4 : Int) :
    a*q4 + b*q3 + c*q2 =
      (a+b+c)*q4 + (b+2*c)*(q3-q4) + c*(q2-2*q3+q4) := by grind

theorem quadratic_response (tau k d u hq err : Int)
    (h1 : k - tau = d + err) (h2 : d = u - hq) :
    u = k - tau + hq - err := by omega

theorem inclusion_exclusion_cost (n m p l q u : Int)
    (h1 : u = (n-m) - (n-3*m+p-l) + q) :
    u = 2*m - p + l + q := by omega

theorem scaled_constant_mode (n p : Int) :
    3*(2*n*p*p) = 2*(3*n*p*p) := by grind

theorem inverse_remainder (a b : Int) (h : a*b = 1) :
    b - 1 = -(a-1) + (a-1)*b*(a-1) := by grind

#print axioms resolvent_scalar
#print axioms residual_square
#print axioms pair_overlap_moment
#print axioms quadratic_response
#print axioms inclusion_exclusion_cost
#print axioms scaled_constant_mode
#print axioms inverse_remainder
