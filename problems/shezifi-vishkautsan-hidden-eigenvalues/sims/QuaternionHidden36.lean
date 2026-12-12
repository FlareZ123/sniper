import Std

namespace QuaternionHidden36

-- Algebraic cores of the slice classification. Quaternion/complex matrix
-- Schur-complement and real spectral arguments are in the manuscript.

theorem realPart (h p q s : Rat) :
    (h+p)*(h+q)*h+s*(h+p+q) =
      h^3+(p+q)*h^2+p*q*h+s*(h+p+q) := by grind

theorem imagPart (h p q : Rat) :
    (h+p)*(h+q)-h*((h+p)+(h+q)) = p*q-h^2 := by grind

theorem twoSupportReduced (h p q u v s : Rat)
    (hi : s = u+v+p*q-h^2)
    (hr : (h+p)*(h+q)*h+s*(h+p+q) = u*(h+p)+v*(h+q)) :
    2*p*q*h+u*q+v*p+p*q*(p+q)=0 := by grind

theorem twoSupportConverse (h p q u v s : Rat)
    (hi : s = u+v+p*q-h^2)
    (hr : 2*p*q*h+u*q+v*p+p*q*(p+q)=0) :
    (h+p)*(h+q)*h+s*(h+p+q) = u*(h+p)+v*(h+q) := by grind

theorem twoSupportSolved (h p q u v : Rat) (hp : p != 0) (hq : q != 0)
    (hr : 2*p*q*h+u*q+v*p+p*q*(p+q)=0) :
    h = -(p+q+u/p+v/q)/2 := by
  grind

theorem repeatedMissingFirst (h q u v : Rat) (hq : q != 0) (hu : u != 0) :
    2*0*q*h+u*q+v*0+0*q*(0+q) != 0 := by grind

theorem repeatedMissingSecond (h p u v : Rat) (hp : p != 0) (hv : v != 0) :
    2*p*0*h+u*0+v*p+p*0*(p+0) != 0 := by grind

theorem extremeGapIdentity (p q z : Rat) :
    4*(q*z+p*q)-(p+q+z)^2 = -(z+p-q)^2 := by grind

theorem positiveGapBound (p q u v s h z : Rat)
    (hp : 0 < p) (hpq : p <= q) (hu : 0 <= u) (_hv : 0 <= v)
    (hz : z = u/p+v/q) (hh : 2*h = -(p+q+z))
    (hs : s = u+v+p*q-h^2) : s <= 0 := by
  have hq : 0 < q := by grind
  have hup : 0 <= u/p := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hu (Rat.le_of_lt (Rat.inv_pos.mpr hp))
  have hpu : p*(u/p) = u := by grind
  have hhq : q*(v/q) = v := by grind
  have hhu : u <= q*(u/p) := by
    have H := Rat.mul_le_mul_of_nonneg_right hpq hup
    rwa [hpu] at H
  have hqz : q*z = q*(u/p)+q*(v/q) := by grind
  have hb : u+v <= q*z := by
    rw [hqz, hhq]
    grind
  have hn : 0 <= (z+p-q)^2 := by
    have H : (z+p-q)^2 = (z+p-q)*(z+p-q) := by grind
    rw [H]
    by_cases hz0 : 0 <= z+p-q
    · exact Rat.mul_nonneg hz0 hz0
    · have hneg : 0 <= -(z+p-q) := by grind
      have H2 := Rat.mul_nonneg hneg hneg
      have he : (-(z+p-q))*(-(z+p-q)) = (z+p-q)*(z+p-q) := by grind
      rwa [he] at H2
  have H : 4*s = -(z+p-q)^2+4*(u+v-q*z) := by grind
  grind

-- An aligned 2x2 block yields the double circle factor. When the
-- opposite transpose is unaligned, its determinant on the circle
-- is a strictly positive constant.
def cubic (d h s a c : Rat) : Rat :=
  (d^2+s)^2*(h^2+s)
    -2*(a*(d^2+s)*(d*h+s)+c*(h^2+s)*(d^2+s))
    +(a*d+c*h)^2+s*(a+c)^2

theorem alignedFactor (d h s c : Rat) :
    cubic d h s 0 c = (d^2+s-c)^2*(h^2+s) := by
  unfold cubic
  grind

theorem circleRestriction (d h a c : Rat) :
    cubic d h (a+c-d^2) a c = a^2*(h-d)^2 := by
  unfold cubic
  grind

theorem circleDisjoint (d h a c : Rat) (ha : a != 0) (hh : h != d) :
    cubic d h (a+c-d^2) a c != 0 := by
  rw [circleRestriction]
  grind

-- Scalar Schur determinant difference for the all-order construction.
theorem signedSchurGap (x y z p : Rat) :
    p*((x-z)*(y-z)-(1+z)^2) - p*((x-z)*(y-z)-(1-z)^2) = -4*p*z := by grind

theorem commonRootImpliesQuadratic (x z : Rat)
    (hplus : (x-z)*(x-2-z)-(1+z)^2=0)
    (hminus : (x-z)*(x-2-z)-(1-z)^2=0) :
    z=0 /\ x*(x-2)-1=0 := by grind

theorem commonRootBelowThree (x : Rat) (hx : x*(x-2)-1=0) : x < 3 := by
  by_cases hh : x < 3
  · exact hh
  · have h1 : 0 <= x-3 := by grind
    have h2 : 0 <= x+1 := by grind
    have hprod := Rat.mul_nonneg h1 h2
    have H : (x-3)*(x+1) = -2 := by grind
    rw [H] at hprod
    grind

#print axioms realPart
#print axioms imagPart
#print axioms twoSupportReduced
#print axioms twoSupportConverse
#print axioms twoSupportSolved
#print axioms repeatedMissingFirst
#print axioms repeatedMissingSecond
#print axioms extremeGapIdentity
#print axioms positiveGapBound
#print axioms alignedFactor
#print axioms circleRestriction
#print axioms circleDisjoint
#print axioms signedSchurGap
#print axioms commonRootImpliesQuadratic
#print axioms commonRootBelowThree

end QuaternionHidden36
