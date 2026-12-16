import Std

/- Scalar algebra for the rank-lag likelihood-ratio theorem.
   Infinite products, inductions and stochastic-kernel arguments are in the manuscript. -/
namespace RankLikelihood61

theorem twoStep (b Q x z y w : Rat)
    (hy : y*(1-x*z)=b*(1-z))
    (hw : w*(1-Q*x*y)=b*(1-y)) :
    w*(1-x*(b*Q+(1-b*Q)*z)) = b*((1-b)+(b-x)*z) := by
  have hh := congrArg (fun t : Rat => t*(1-x*z)) hw
  have h1 := congrArg (fun t : Rat => Q*x*w*t) hy
  grind

theorem xDerivativeNumerator (b Q z : Rat) :
    ((1-b)+b*z)*(b*Q+(1-b*Q)*z)-z =
      b*(1-z)*(Q*(1-b)-(1-b*Q)*z) := by grind

theorem fixedReference (b Q x s : Rat) (hs : s*(1+b)=b) :
    b*((1-b)+(b-x)*s)-s*(1-x*(b*Q+(1-b*Q)*s)) =
      -b*x*s*(1-s)*(b-Q) := by
  have h1 := congrArg (fun t : Rat => t*x*s*Q) hs
  have h2 := congrArg (fun t : Rat => t*s*x*b*Q) hs
  have h3 := congrArg (fun t : Rat => t*b) hs
  grind

theorem firstReference (b Q x z : Rat) (hz : z*(1-b*Q)=b*(1-b)) :
    b*((1-b)+(b-x)*z)-z*(1-x*(b*Q+(1-b*Q)*z)) =
      b*(b-Q)*z*(1-x) := by
  have h1 := congrArg (fun t : Rat => t*z*x) hz
  have h2 := congrArg (fun t : Rat => t*b) hz
  grind

theorem gapDerivative (a X h : Rat) (hh : h ≤ X/2)
    (hX : 0 < X) (hX1 : X < 1) : 1-X < (1-h)*(1-h) := by
  have h0 : 0 < X/2 := by grind
  have h1 := Rat.mul_pos h0 h0
  have h2 : 1-X/2 ≤ 1-h := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 (by grind : 0 ≤ 1-X/2)
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 (by grind : 0 ≤ 1-h)
  grind

theorem logRatioBound (b Q : Rat) (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hb : Q ≤ b) (hb1 : b < 1) : (1-b)*(1-b*Q) < 1-Q := by
  have hb0 : 0 < b := by grind
  have h := Rat.mul_pos hb0 hQ0
  have hp := Rat.mul_lt_mul_of_pos_right (by grind : (1-b*Q : Rat)<1)
    (by grind : 0 < 1-b)
  grind

theorem deltaSquare (a Q : Rat) (ha0 : 0 ≤ a) (haQ : a ≤ Q) :
    (Q-a)*(Q-a)+a*Q ≤ Q*Q := by
  have h := Rat.mul_nonneg ha0 (by grind : 0 ≤ Q-a)
  grind

theorem deltaSquareSymm (a Q : Rat) (hQ0 : 0 ≤ Q) (hQa : Q ≤ a) :
    (a-Q)*(a-Q)+a*Q ≤ a*a := by
  have h := Rat.mul_nonneg hQ0 (by grind : 0 ≤ a-Q)
  grind

theorem oddGapBound (a Q : Rat) (ha0 : 0 ≤ a) (ha : a ≤ 1/2)
    (hQ0 : 0 ≤ Q) (hQ : Q ≤ 1/2) :
    a*a ≤ (2/3)*(1-Q*Q)*(1-a) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right ha ha0
  have h2 := Rat.mul_le_mul_of_nonneg_left ha (by grind : (0:Rat) ≤ 1/2)
  have h3 := Rat.mul_le_mul_of_nonneg_right hQ (by grind : (0:Rat) ≤ Q)
  have h4 := Rat.mul_le_mul_of_nonneg_left hQ (by grind : (0:Rat) ≤ 1/2)
  have h5 := Rat.mul_le_mul_of_nonneg_right (by grind : (3/4:Rat) ≤ 1-Q*Q)
    (by grind : (0:Rat) ≤ 1-a)
  have h6 := Rat.mul_le_mul_of_nonneg_left (by grind : (1/2:Rat) ≤ 1-a)
    (by grind : (0:Rat) ≤ 3/4)
  grind

theorem lowBGap (Q a : Rat) (hQ0 : 0 < Q) (hQ : Q ≤ 1/2)
    (ha0 : 0 < a) (haQ : a ≤ Q*Q) :
    (Q-a)*(Q-a)+a*Q ≤ (1-Q*Q)*(Q-a) := by
  have hp := Rat.mul_le_mul_of_nonneg_right hQ (by grind : (0:Rat) ≤ Q)
  have hp2 := Rat.mul_le_mul_of_nonneg_left hQ (by grind : (0:Rat) ≤ 1/2)
  have haQ' : a < Q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right haQ (by grind : 0 ≤ 1-Q)
  have h2 := Rat.mul_le_mul_of_nonneg_right haQ (by grind : 0 ≤ Q)
  -- Difference is decreasing in a on this interval; use the endpoint and a positive residual.
  have h3 := Rat.mul_nonneg (by grind : 0 ≤ Q*Q-a) (by grind : 0 ≤ a+1-Q)
  have h4 := Rat.mul_nonneg (by grind : 0 ≤ 1-2*Q) (by grind : 0 ≤ Q)
  grind

#print axioms twoStep
#print axioms xDerivativeNumerator
#print axioms fixedReference
#print axioms firstReference
#print axioms gapDerivative
#print axioms logRatioBound
#print axioms deltaSquare
#print axioms deltaSquareSymm
#print axioms oddGapBound
#print axioms lowBGap
end RankLikelihood61
