import Std

/-- The two-term Cauchy--Binet identity, the algebraic core of the
ordered-overlap determinant argument. -/
theorem detTwoOuter (a b c d e f g h s t : Int) :
    (s*a*e+t*c*g)*(s*b*f+t*d*h)
      -(s*a*f+t*c*h)*(s*b*e+t*d*g)
      = s*t*(a*d-b*c)*(e*h-f*g) := by grind

/-- A symmetric 2-by-2 matrix of trace zero cannot have positive determinant. -/
theorem traceZeroDet (a b d : Int) (ht : a+d=0) : a*d-b*b <= 0 := by
  have ha : 0 <= a*a := by
    simpa [Int.pow_succ, Int.pow_zero] using Int.sq_nonneg a
  have hb : 0 <= b*b := by
    simpa [Int.pow_succ, Int.pow_zero] using Int.sq_nonneg b
  have hd : d = -a := by omega
  subst d
  grind [Int.mul_neg]

/-- A positive contribution and nonnegative remainder give strictly positive determinant. -/
theorem positiveDetFromPair (w1 w2 d1 d2 rest : Int)
    (h1 : 0 < w1) (h2 : 0 < w2) (h3 : 0 < d1) (h4 : 0 < d2)
    (hr : 0 <= rest) : 0 < w1*w2*d1*d2+rest := by
  have h12 := Int.mul_pos h1 h2
  have h123 := Int.mul_pos h12 h3
  have h1234 := Int.mul_pos h123 h4
  omega

#print axioms detTwoOuter
#print axioms traceZeroDet
#print axioms positiveDetFromPair
