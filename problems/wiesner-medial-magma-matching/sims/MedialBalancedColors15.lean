import Std

namespace MedialBalancedColors15

def b : Rat := 17/250
def a0 : Rat := 1-2*b
def cutoff : Rat := b^2
def margin : Rat := (a0-b/a0)^4/2 - (b+a0*(1-a0))

theorem parameter_certificate :
    cutoff = 289/62500 ∧ 0 < b ∧ 1/2 < a0 ∧ b < a0^2 ∧
    0 < a0-b/a0 ∧ 0 < margin := by decide +kernel

theorem low_degree_identity (h d phi : Rat)  :
    h*d-phi*d^2 = d*(h-d)+(1-phi)*d^2 := by grind

theorem high_degree_identity (h d phi : Rat) (hphi : phi*d=h) :
    phi*d^2=h*d ∧ (1-phi)*d=d-h := by grind

theorem cover_two (x y : Rat) (hx : 0<=x) (hy : 0<=y) (hx1 : x<=1) (hy1 : y<=1) :
    x<=x+y-x*y ∧ y<=x+y-x*y ∧ x+y-x*y<=1 := by
  have h1 := Rat.mul_nonneg hy (show 0<=1-x by grind)
  have h2 := Rat.mul_nonneg hx (show 0<=1-y by grind)
  have h3 := Rat.mul_nonneg (show 0<=1-x by grind) (show 0<=1-y by grind)
  grind

-- For 0 <= L < m and m >= A^2, the normalized incidence
-- ratio (m-L)^2/m is at least (A^2-L)^2/A^2.  Clear the
-- positive denominators: the difference factors exactly.
theorem monotone_ratio_cross (m A L : Rat)
    (hL : 0<=L) (hAL : L<=A^2) (hm : A^2<=m) :
    m*(A^2-L)^2 <= A^2*(m-L)^2 := by
  have h1 : 0<=m-A^2 := by grind
  have h2 : 0<=m*A^2-L^2 := by
    have H := Rat.mul_nonneg (show 0<=m-L by grind) (show 0<=A^2 by grind)
    have I := Rat.mul_nonneg hL (show 0<=A^2-L by grind)
    grind
  have h := Rat.mul_nonneg h1 h2
  grind

-- Clearing denominators in A-L/A >= a0-b/a0.
theorem lower_ratio_cross (A L : Rat)
    (hA : a0<=A) (hL : L<=b) :
    A*(a0^2-b)<=a0*(A^2-L) := by
  have h0 : 0<a0 := by decide +kernel
  have hb : 0<=b := by decide +kernel
  have hpos := Rat.mul_nonneg (show 0<=a0 by grind) (show 0<=A by grind)
  have h1 := Rat.mul_nonneg (show 0<=A-a0 by grind) (show 0<=a0*A+b by grind)
  have h2 := Rat.mul_nonneg (show 0<=b-L by grind) (show 0<=a0 by grind)
  grind

theorem upper_rhs (A L : Rat) (hA : a0<=A) (hL : L<=b) :
    L + A*(1-A) <= b + a0*(1-a0) := by
  have h0 : 1/2<a0 := by decide +kernel
  have H := Rat.mul_nonneg (show 0<=A-a0 by grind) (show 0<=A+a0-1 by grind)
  grind

-- Sharper denominator, if desired: weighted Cauchy is applied externally
-- to (x-1)/x and x(x-1); their product is (x-1)^2.
theorem reciprocal_factor (x u : Rat) (hu : x*u=1) :
    (1-u)*(x^2-x)=(x-1)^2 := by grind

-- Complete scalar contradiction, with all denominators cleared.
theorem scalar_exclusion (A L m sigma : Rat)
    (hA : a0<=A) (hL0 : 0<=L) (hL : L<=b)
    (hm : A^2<=m) (hs : sigma<=b) :
    2*m^2*(sigma+A-m) < (m-L)^4 := by
  have ha0 : 0<a0 := by decide +kernel
  have hab : b<a0^2 := by decide +kernel
  have hA0 : 0<A := by grind
  have hAsq := Rat.mul_nonneg (show 0<=A-a0 by grind) (show 0<=A+a0 by grind)
  have hAL : L<=A^2 := by grind
  have hm0 : 0<m := by grind
  have hmL : 0<=m-L := by grind
  let q : Rat := a0-b/a0
  have hq : 0<q := by decide +kernel
  have hqeq : a0*q=a0^2-b := by decide +kernel
  have hc := lower_ratio_cross A L hA hL
  have hc1a : a0*(A*q)<=a0*(A^2-L) := by grind
  have hc1 := Rat.le_of_mul_le_mul_left hc1a ha0
  have hqA := Rat.mul_nonneg (show 0<=A by grind) (show 0<=q by grind)
  have hc2 := Rat.mul_nonneg (show 0<=A^2-L-A*q by grind) (show 0<=A^2-L+A*q by grind)
  have hc3 : A^2*q^2<=(A^2-L)^2 := by grind
  have hc4 := Rat.mul_nonneg (show 0<=m by grind) (show 0<=(A^2-L)^2-A^2*q^2 by grind)
  have hc5 := monotone_ratio_cross m A L hL0 hAL hm
  have hc6a : A^2*(m*q^2)<=A^2*(m-L)^2 := by grind
  have hAsqpos : 0<A^2 := by
    have H := Rat.mul_pos hA0 hA0
    grind
  have hc6 := Rat.le_of_mul_le_mul_left hc6a hAsqpos
  have hq2 := Rat.mul_nonneg (show 0<=q by grind) (show 0<=q by grind)
  have hml2 := Rat.mul_nonneg hmL hmL
  have hc7 := Rat.mul_nonneg (show 0<=(m-L)^2-m*q^2 by grind) (show 0<=(m-L)^2+m*q^2 by
    have H := Rat.mul_nonneg (show 0<=m by grind) (show 0<=q^2 by grind)
    grind)
  have hc8 : m^2*q^4<=(m-L)^4 := by grind
  have hr := upper_rhs A sigma hA hs
  have hr1 : sigma+A-m<=b+a0*(1-a0) := by grind
  have hgap : 2*(b+a0*(1-a0))<q^4 := by decide +kernel
  have hr2 : 2*(sigma+A-m)<q^4 := by grind
  have hmsq : 0<m^2 := by
    have H := Rat.mul_pos hm0 hm0
    grind
  have hstrict := Rat.mul_pos hmsq (show 0<q^4-2*(sigma+A-m) by grind)
  grind

#print axioms scalar_exclusion
#print axioms parameter_certificate
#print axioms low_degree_identity
#print axioms high_degree_identity
#print axioms cover_two
#print axioms monotone_ratio_cross
#print axioms lower_ratio_cross
#print axioms upper_rhs
#print axioms reciprocal_factor

end MedialBalancedColors15
