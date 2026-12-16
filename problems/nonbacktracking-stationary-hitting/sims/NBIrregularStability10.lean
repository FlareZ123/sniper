import Std

namespace NBIrregularStability10

-- All interval-integral identities are cleared of the denominator 3 L^2.
theorem interval_quadrature (L x r : Rat) :
    (3*x*x*r + 3*x*r*r + r*r*r) +
      (3*(L-x-r)*(L-x-r)*r + 3*(L-x-r)*r*r + r*r*r) -
      3*r*(x*x+(L-x-r)*(L-x-r)) = 3*L*r*r-r*r*r := by grind

-- Centered interval gives the minimum integral; outer intervals the maximum.
theorem centered_deficit (E R L : Rat) (hE : 0<=E) (hR : 0<=R)
    (hL : L=E+R) : E*(L*L-E*E)<=2*E*R*L := by
  have h : 0<=E*R*R := Rat.mul_nonneg (Rat.mul_nonneg hE hR) hR
  have he : E*(L*L-E*E)=2*E*R*L-E*R*R := by grind
  rw [he]
  grind

theorem outer_excess (E R L : Rat) (hE : 0<=E) (hR : 0<=R)
    (hL : L=E+R) : R*(L*L-R*R)<=2*E*R*L := by
  have h : 0<=R*E*E := Rat.mul_nonneg (Rat.mul_nonneg hR hE) hE
  have he : R*(L*L-R*R)=2*E*R*L-R*E*E := by grind
  rw [he]
  grind

theorem weighted_class_defect (r E R L o a D : Rat)
    (_hr : 2<=r) (hE : 0<E) (hR : 0<=R) (hL : L=E+R)
    (ho : L*o=E) (ha : a=(r-1)*o) (hD : D=r*(1-o)) :
    0<=o ∧ o<=1 ∧ a+o+D=r ∧ L*D=r*R := by
  have hp : 0<L := by grind
  have h1 : L*0<=L*o := by grind
  have h2 : L*o<=L*1 := by grind
  have h3 := Rat.le_of_mul_le_mul_left h1 hp
  have h4 := Rat.le_of_mul_le_mul_left h2 hp
  grind

theorem weighted_quadrature_loss (L r : Rat) (hL : 0<=L) (hr : 0<=r)
    (h1 : r<=1) (h2 : r<=L) :
    0<=3*L*r*r-r*r*r ∧ 3*L*r*r-r*r*r<=3*L*r := by
  have h3 : 0<=r*r*(3*L-r) := Rat.mul_nonneg (Rat.mul_nonneg hr hr) (by grind)
  have h4 : 0<=3*L*r*(1-r) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) hr) (by grind)
  have h5 : 0<=r*r*r := Rat.mul_nonneg (Rat.mul_nonneg hr hr) hr
  grind

theorem class_total_count (r D O a Q : Rat)
    (h1 : a+O+D=r) (h2 : Q<=O+D/2) :
    Q<=r-a-D/2 := by grind

-- The RSW expansion, followed by the two refined low-cut estimates.
theorem bridge_combination (A B X F N b H q E e : Rat)
    (hx : X<=A+4*B-1-H+e) (hf : F<=A-B+N/2+b/2+e)
    (hq : q<=(X+2*F)/3-A-E+e) :
    q<=(2*B+N+b-1-H)/3-E+2*e := by grind

theorem series_combination (A B X F N s H q E e : Rat)
    (hx : X<=A+4*B-1-H+e) (hf : F<=A-B+N/3+s/6+e)
    (hq : q<=(X+2*F)/3-A-E+e) :
    q<=(2*B+2*N/3+s/3-1-H)/3-E+2*e := by grind

theorem bridge_port (p : Rat) : p*p+(1-p)*(1-p)=1-2*p*(1-p) := by grind

theorem series_lower (A ell D O J q E e : Rat)
    (hj : J>=A+2*ell/3-D/3-O-e)
    (hq : q>=J-A-E-e) : q>=2*ell/3-D/3-O-E-2*e := by grind

theorem necessity_controls (T A D O Q m H e : Rat)
    (ht : T>=1-e) (ha : T=A-D) (hA : A<=1+e)
    (hD : 0<=D) (hO : 0<=O) (hH : O<=3*H)
    (hQ : Q<=O+D/2) (hm : m=T+O+D) :
    D<=2*e ∧ Q<=3*H+e ∧ 1-e<=m ∧ m<=1+e+3*H := by grind

#print axioms interval_quadrature
#print axioms centered_deficit
#print axioms outer_excess
#print axioms weighted_class_defect
#print axioms weighted_quadrature_loss
#print axioms class_total_count
#print axioms bridge_combination
#print axioms series_combination
#print axioms bridge_port
#print axioms series_lower
#print axioms necessity_controls
end NBIrregularStability10
