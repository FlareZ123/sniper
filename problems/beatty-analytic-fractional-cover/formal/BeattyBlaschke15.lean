import Std

-- Algebra for the explicit finite-Blaschke directed-ratio construction.
theorem ratioQuadratic15 (a z u p : Rat) :
    p * (z*u-a) * (1-a*u) - (u-a)*(1-a*z*u) =
      a*z*(1-p)*u*u + (p*(z+a*a)-(1+a*a*z))*u + a*(1-p) := by
  grind

theorem ratioDenominator15 (a z s sp sm : Rat)
    (hp : sp = z*s+1) (hm : s = z*sm+1) :
    (z+a*a)*s-(sp+a*a*z*sm)=a*a-1 := by
  grind

theorem powerSumStep15 (u v p q : Rat) :
    (u+v)*(u*p+v*q)-u*v*(p+q) = u*u*p+v*v*q := by
  grind

theorem blaschkeSymmetricNumerator15 (a u v p q : Rat) :
    u*p*(u-a)*(1-a*v)+v*q*(v-a)*(1-a*u) =
      u*u*p+v*v*q-a*(1+u*v)*(u*p+v*q)+a*a*u*v*(p+q) := by
  grind

theorem foldIdentity15 (c x y : Rat) :
    (x+c)*(y-c)+(y+c)*(x-c) = 2*(x*y-c*c) := by
  grind

theorem zeroPoleLeading15 (a : Rat) (h : a*a < 1) : 1-a*a ≠ 0 := by
  grind

#print axioms ratioQuadratic15
#print axioms ratioDenominator15
#print axioms powerSumStep15
#print axioms blaschkeSymmetricNumerator15
#print axioms foldIdentity15
#print axioms zeroPoleLeading15
