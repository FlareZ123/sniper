import Std

/-- The two row recurrences add to the convexity of the join sequence. -/
theorem joinConvex (x1 x2 x3 y0 y1 y2 : Int)
    (hx : 2*x2 <= x1+x3) (hy : 2*y1 <= y0+y2) :
    2*(x2+y1) <= (x1+y0)+(x3+y2) := by omega

/-- An isolated excluded join cannot be at an interior index. -/
theorem isolatedClipEndpoint (a b c T : Int)
    (hc : 2*b <= a+c) (ha : a <= T) (hz : c <= T) : b <= T := by omega

/-- Smooth-fan recurrence propagates the positive level outwards. -/
theorem positiveOutward (a b c k : Int)
    (hk : 2 <= k) (hb : 0 < b) (hc : c <= b) (hr : a+c = k*b) :
    b <= a := by
  have h := Int.mul_le_mul_of_nonneg_right hk (Int.le_of_lt hb)
  omega

/-- A positive sum of squared evaluations has no nonzero summand at zero. -/
theorem positiveSquareZero (a b s t : Int)
    (ha : 0 < a) (hb : 0 < b) (h : a*s*s+b*t*t = 0) :
    s = 0 ∧ t = 0 := by
  have hss : 0 <= s*s := by
    by_cases hs : 0 <= s
    · exact Int.mul_nonneg hs hs
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have htt : 0 <= t*t := by
    by_cases ht : 0 <= t
    · exact Int.mul_nonneg ht ht
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h1 : 0 <= a*(s*s) := Int.mul_nonneg (Int.le_of_lt ha) hss
  have h2 : 0 <= b*(t*t) := Int.mul_nonneg (Int.le_of_lt hb) htt
  have h' : a*(s*s)+b*(t*t)=0 := by
    simpa [Int.mul_assoc] using h
  have h3 : a*(s*s)=0 := by omega
  have h4 : b*(t*t)=0 := by omega
  constructor
  · rcases Int.mul_eq_zero.mp h3 with hz | hz
    · omega
    · rcases Int.mul_eq_zero.mp hz with hz | hz <;> exact hz
  · rcases Int.mul_eq_zero.mp h4 with hz | hz
    · omega
    · rcases Int.mul_eq_zero.mp hz with hz | hz <;> exact hz

/-- On a full overlap the diagonal terms cancel, leaving the cross term. -/
theorem overlapRefine (l f g : Int) :
    -(l*(f*f))-(l*(g*g))+l*((f+g)*(f+g)) = 2*l*f*g := by
  grind [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm]

#print axioms joinConvex
#print axioms isolatedClipEndpoint
#print axioms positiveOutward
#print axioms positiveSquareZero
#print axioms overlapRefine
