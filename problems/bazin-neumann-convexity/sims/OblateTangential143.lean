import Std
set_option autoImplicit false

theorem confocal_gradient (A z g h : Int) :
    z*((A-1)*g+(1-z)*h)+(1-z)*(A*g-z*h)=(A-z)*g := by grind

theorem confocal_angular (A z g h : Int) :
    A*((A-1)*g+(1-z)*h)-(A-1)*(A*g-z*h)=(A-z)*h := by grind

theorem short_oblique (A z P Q l m t p q gp tr : Int)
    (_trace : 4*A*z*l+4*(A-1)*(1-z)*t+2*p*P+2*q*Q=tr)
    (_flux : gp=4*(P-Q+z*(A*l-(A-1)*m)+(1-z)*(A*m-(A-1)*t))) :
    4*((z*(A-1)-(1-z)*A)*m+2*(A-1)*(1-z)*t)=
      tr-gp+(4-2*p)*P-(4+2*q)*Q := by grind

theorem outward_obliqueness (A z : Int) :
    (A-1)*(z*(A-1)-(1-z)*A)+2*A*(A-1)*(1-z)=
      (A-1)*(z*(A-1)+(1-z)*A) := by grind

theorem root_ratio_cross (A xi : Int) : A-xi=(1-xi)+(A-1) := by grind

theorem positive_short_residual (p q G P Q gp : Int)
    (hp : 2 <= p) (hq : 1 <= q)
    (hQ : 2*(p+q)*Q <= G)
    (hPmax : 2*(p+q)*P <= G) (hg : gp < 0) :
    0 < (p+q)*G-(p+q)*gp+(p+q)*(4-2*p)*P-(p+q)*(4+2*q)*Q := by
  have hn : 0 < p+q := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hPmax (show 0 <= p-2 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hQ (show 0 <= q+2 by omega)
  have h3 := Int.mul_pos hn (show 0 < -gp by omega)
  grind

theorem meridian_T_numerator (e z : Int) :
    (1-2*z)*(1-e*z)+e*z*(1-z)=1-2*z+e*z*z := by grind

#print axioms confocal_gradient
#print axioms confocal_angular
#print axioms short_oblique
#print axioms outward_obliqueness
#print axioms root_ratio_cross
#print axioms positive_short_residual
#print axioms meridian_T_numerator
