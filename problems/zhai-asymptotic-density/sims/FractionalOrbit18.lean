import Lean

namespace FractionalOrbit18

private theorem sqNonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · have hm := Rat.mul_nonneg h h
    grind
  · have hn : 0 <= -x := by grind
    have hm := Rat.mul_nonneg hn hn
    grind

/-- At least three active one-jump columns: sharpening the continuous L-shape bound. -/
theorem sharpenOneJump (M H a : Rat) (h : M+a/2 <= 5*(H+a)/9)
    (ha : 2*a <= H) : M <= 7*H/12 := by grind

/-- The two-column maximum is governed by p+1/(2p) >= sqrt(2). -/
theorem oneJumpSquare (p : Rat) :
    (p^2+1/2)^2-2*p^2=(p^2-1/2)^2 := by grind

/-- The fractional phase introduces exactly one potentially nonzero defect;
    this is the sharp quadratic upper bound for that defect. -/
theorem transitionDefect (phi r e : Rat)
    (hp0 : 0 <= phi) (hp1 : phi <= 1) (hr0 : 0 <= r) (hr1 : r <= 1)
    (he1 : e <= phi*r) (he2 : e <= (1-phi)*(1-r)) :
    4*e <= (1+r-phi)*(1-r+phi) := by
  by_cases hs : phi+r <= 1
  · have hn := Rat.mul_nonneg (a := 1-phi-r) (b := 1+phi+r) (by grind) (by grind)
    grind
  · have hn := Rat.mul_nonneg (a := phi+r-1) (b := 3-phi-r) (by grind) (by grind)
    grind

/-- For the final inverse split, z=(1-phi)+r and the defect is at most z/2. -/
theorem finalSplitDefect (phi r e z : Rat)
    (_hp : 0 <= phi) (hp1 : phi <= 1) (hr : 0 <= r) (_hr1 : r <= 1)
    (h1 : e <= phi*r) (h2 : e <= (1-phi)*(1-r))
    (hz : z=1-phi+r) : 2*e <= z := by
  have p := Rat.mul_nonneg (a := 1-phi) (b := r) (by grind) hr
  grind

/-- The nonfinal inverse split has length at most k+1; the required bound
    is uniform for real k in the full interval, not only integers. -/
theorem splitSize (q k : Rat) (hq : 4 <= q) (hk : 2 <= k) (hkq : k+1 <= q) :
    (k+1)^2 <= (k-1)*(q+5) := by
  by_cases h3 : k <= 3
  · have h1 := Rat.mul_nonneg (a := k-2) (b := 5-k) (by grind) (by grind)
    have h2 := Rat.mul_nonneg (a := k-1) (b := q-4) (by grind) (by grind)
    grind
  · have h1 := Rat.mul_nonneg (a := k-1) (b := q-k-1) (by grind) (by grind)
    grind

/-- Polynomial form of 3(q+5)/8 < q-1/q for q>=4. -/
theorem equalOrderMargin (q : Rat) (hq : 4 <= q) :
    3*q*(q+5) < 8*(q^2-1) := by
  have hm := Rat.mul_nonneg (a := q-4) (b := q-3) (by grind) (by grind)
  grind

/-- Polynomial form of 3 < q-1/q for q>=4. -/
theorem finalOrderMargin (q : Rat) (hq : 4 <= q) : 3*q < q^2-1 := by
  have hm := Rat.mul_nonneg (a := q-4) (b := q-3) (by grind) (by grind)
  grind

/-- Exact direct cubic coefficient after using the last layer. -/
theorem cubicBaseCoefficient (q m : Rat) :
    -3*(q-m+1)*(q-1)+3*q*(q-1)+6*(m-1)-2*(m^2-1)
      = (m-1)*(3*q-2*m+1) := by grind

/-- Exact direct cubic coefficient after using D>=1+h. -/
theorem cubicCapCoefficient (q m : Rat) :
    -3*(q-m+1)*q+3*q*(q-1)+6*(m-1)-2*(m^2-1)
      = q^2-1+(q-m)*(2*m-q-6)-3 := by grind

/-- The troublesome coefficient is always strictly below q^2/8. -/
theorem XBound (q r : Rat) (hq : 2 <= q) :
    8*(r*(q-2*r-6)-3) < q^2 := by
  have hs := sqNonneg (4*r-(q-6))
  grind

/-- For integer r>=1 the coefficient can be positive only when q>=12.
    Integer scope enters through the explicit disjunction r=1,2,or r>=3. -/
theorem XSmallOrder (q r : Rat) (hq : q <= 11)
    (hr : r=1 ∨ r=2 ∨ 3<=r) : r*(q-2*r-6)-3 <= 0 := by
  rcases hr with h | h | h
  · subst r
    grind
  · subst r
    grind
  · have hp := Rat.mul_nonneg (a := r) (b := 2*r+6-q) (by grind) (by grind)
    grind

/-- If the Farey envelope slope is too high, the direct cubic inequality
    has an absolute margin. X8=8X, scaledErr8=8 times the exceptional term. -/
theorem slopeComplement (q h eps X err : Rat)
    (hq : 12 <= q) (hh : 0 < h) (_he0 : 0 < eps) (_he2 : eps < 2)
    (hX : 8*X < q^2) (hs : h < 3*eps)
    (herr : 8*err <= 3*eps*(2-eps)*q^2) :
    h*X+err < q^2-1 := by
  have hq2 := sqNonneg q
  have h1 := Rat.mul_le_mul_of_nonneg_right (show 8*X <= q^2 by grind) (show 0 <= h by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right (show h <= 3*eps by grind) hq2
  have hs2 := sqNonneg (2*eps-3)
  have h3 := Rat.mul_le_mul_of_nonneg_right (show 4*eps*(3-eps) <= 9 by grind) hq2
  have h4 := Rat.mul_nonneg (a := q-12) (b := q+12) (by grind) (by grind)
  grind

/-- Algebraic complement when the Farey base bound fails. Multiply by q
    to eliminate the only reciprocal in the proof. -/
theorem baseComplement (q eps : Rat)
    (hq : 12 <= q) (he0 : 1/2 <= eps) (he2 : eps <= 2) :
    (eps*q*(q+3)-q^2+1)*(q-6)+3*eps*(2-eps)*q^3/8 < q*(q^2-1) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right (show (1/4:Rat) <= 1-3*eps/8 by grind) (show 0<=q by grind)
  have h2 : 0 <= (1-3*eps/8)*q-3 := by grind
  have hq2 := sqNonneg q
  have h3 := Rat.mul_nonneg (a := 2-eps) (b := q^2) (by grind) hq2
  have h4 := Rat.mul_nonneg h3 h2
  have h5 := Rat.mul_nonneg (a := 18*eps-2) (b := q) (by grind) (by grind)
  grind

/-- In the order-m=q-1 last-transition branch, the untruncated bound
    already suffices when D>=q-2+1/q. Polynomially cleared. -/
theorem lastTransitionHigh (q : Rat) (hq : 3 <= q) :
    (q^2-2*q+1)*(q^2-1) > (q-2)*q^3 := by grind

/-- Remaining last-transition margin dominates the exceptional contribution
    for q>=5 after multiplication by 2 q^3 (q-1). -/
theorem lastTransitionLow (q : Rat) (hq : 5 <= q) :
    2*(q-1)^2*(5*q-1) > 3*q^2 := by
  have h1 := Rat.mul_nonneg (a := q-5) (b := q-1) (by grind) (by grind)
  have h2 : 0<=q-1 := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 := Rat.mul_nonneg (a := q-1) (b := q-1) h2 h2
  have h5 := Rat.mul_nonneg (a := q-5) (b := q) (by grind) (by grind)
  grind

/-- The m=q+1 branch: D>=2+(q-1)a and a<(q+1)/q imply a unit margin. -/
theorem nextOrderMargin (q a : Rat) (hq : 2 <= q) (ha : 0 < a) (hh : q*a < q+1) :
    2+(q-1)*a <= q^2 := by
  have h1 := Rat.mul_le_mul_of_nonneg_left (show q*a <= q+1 by grind) (show 0 <= q-1 by grind)
  have h2 := Rat.mul_nonneg (a := q-2) (b := q+1) (by grind) (by grind)
  have h3 := Rat.mul_nonneg (a := q-2) (b := q^2) (by grind) (sqNonneg q)
  have h4 := Rat.mul_nonneg (a := q-2) (b := q) (by grind) (by grind)
  by_cases hn : 2+(q-1)*a <= q^2
  · exact hn
  · have h5 := Rat.mul_lt_mul_of_pos_left (show q^2 < 2+(q-1)*a by grind) (show 0 < q by grind)
    grind

/-- Exact square for the one-component two-phase balanced maximum. -/
theorem oneComponentSquare (s : Rat) :
    (s^2+2*s+3)^2-8*(1+s)^2 = ((1+s)^2-2)^2 := by grind

#print axioms sharpenOneJump
#print axioms oneJumpSquare
#print axioms transitionDefect
#print axioms finalSplitDefect
#print axioms splitSize
#print axioms equalOrderMargin
#print axioms finalOrderMargin
#print axioms cubicBaseCoefficient
#print axioms cubicCapCoefficient
#print axioms XBound
#print axioms XSmallOrder
#print axioms slopeComplement
#print axioms baseComplement
#print axioms lastTransitionHigh
#print axioms lastTransitionLow
#print axioms nextOrderMargin
#print axioms oneComponentSquare

end FractionalOrbit18
