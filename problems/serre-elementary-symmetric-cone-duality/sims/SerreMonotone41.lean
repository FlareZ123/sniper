import Std

namespace SerreMonotone41

-- Denominator-cleared value at the stationary symmetric parameter.
theorem stationary_value (z e d g : Rat)
    (hs : z^3*(1+e*z) = d*(1-z)^3*(1+z))
    (hg : g*z^2 = (2*z+e*z^2)*z^2+d*(1-z)^4) :
    (g*(1+z)-z*(3+(1+2*e)*z))*z^2=0 := by
  have h : (g*(1+z)-z*(3+(1+2*e)*z))*z^2 =
      (1-z)*(d*(1-z)^3*(1+z)-z^3*(1+e*z)) := by grind
  grind

-- Asymmetric interior stationarity would imply a zero coefficient of P.
theorem asymmetric_stationarity (P W L M D : Rat)
    (h1 : 2*D*W=L*P)
    (h2 : M*P^2+D*(2*P*W-W^2)=0) :
    P^2*(4*D*(M+L)-L^2)=0 := by
  have ha : (2*D*W)^2=(L*P)^2 := by rw [h1]
  have hb : (2*D*W)*(2*D*P)=(L*P)*(2*D*P) := by rw [h1]
  have hc : 4*D*(M*P^2+D*(2*P*W-W^2))=0 := by rw [h2]; grind
  grind

-- The exact derivative identities used in the normalized-gap proof.
theorem d_difference (q e f : Rat) :
    (1-q*e)*(1-f^2)-(1-q*f)*(1-e^2) =
      (f-e)*(q*(1+e*f)-(e+f)) := by grind

theorem K_difference (q e f : Rat) :
    (q+2-q*e)*(1+f)-(q+2-q*f)*(1+e) =
      2*(q+1)*(f-e) := by grind

theorem q_bound (q : Rat) :
    3*(q+1)^2-16*q=(3*q-1)*(q-3) := by grind

theorem K_at_max_e (q : Rat) :
    (q+2)*(q+1)-q=q^2+2*q+2 := by grind

theorem f_derivative_factor (z : Rat) :
    3-4*z+z^4=(1-z)^2*(z^2+2*z+3) := by grind

-- Each rational row bounds d above, the z root above, and K below.
-- The three tests are (i) root upper bound, (ii) derivative sign at b,
-- (iii) strict decrease of the comparison function up to b.
def rowOK (dn dd bn bd kn kd : Int) : Prop :=
    dd*bn^3*bd-dn*(bd-bn)^3*(bd+bn)>0 ∧
    kn*(bd-bn)^4-kd*bn^2*(2*(bd-2*bn)*bd+bn^2)>0 ∧
    2*kn*(bd-bn)^3*(bd+bn)-4*kd*bd*bn^3>0

theorem rows :
    rowOK 3 16 2 5 52 75 ∧
    rowOK 3 16 2 5 37 48 ∧
    rowOK 5 42 37 100 51 80 ∧
    rowOK 2 9 81 200 20 27 ∧
    rowOK 32 189 191 500 28 45 ∧
    rowOK 16 135 9 25 5 9 := by unfold rowOK; decide

-- Fixed-k coefficient decomposition, cleared of denominators.
theorem constant_coefficient (r k : Rat) :
    (r+k-1)*((r+k)*(k-3)+2) =
      (r+k-1)*((k-3)*r+(k-1)*(k-2)) := by grind

theorem D_coefficient (r k : Rat) :
    (r+k-1)^2 = (r+k)*(r+k-2)+1 := by grind

theorem uniform_e_bound (n : Rat) :
    (n-1)^2-n*(n-2)=1 := by grind

-- Algebraic universal constant c_infty(3).
def U (c : Rat) : Rat := 18*c^4-55*c^3+132*c^2-120*c+26

def p (z : Rat) : Rat := 2*z^4+5*z^3+4*z-2

def qpoly (z c : Rat) : Rat := z^2+(3-c)*z-c

def A (c : Rat) : Rat := 2*c^3-9*c^2+17*c-5

def B (c : Rat) : Rat := 2*c^3-5*c^2+3*c-2

theorem division_identity (z c : Rat) :
    p z = (2*c^2+2*c*z-5*c+2*z^2-z+3)*qpoly z c + A c*z+B c := by
  unfold p qpoly A B
  grind

theorem resultant_identity (c : Rat) :
    B c^2-(3-c)*(A c)*(B c)-c*(A c)^2 = -U c := by
  unfold B A U
  grind

theorem universal_elimination (z c : Rat) (hp : p z=0) (hq : qpoly z c=0) : U c=0 := by
  have h := division_identity z c
  rw [hp,hq] at h
  have hh : A c*z = -B c := by grind
  have hsq : (A c*z)^2=(B c)^2 := by rw [hh]; grind
  have hl : (A c*z)*(A c) = -(B c)*(A c) := by rw [hh]
  have hm : (A c)^2*qpoly z c=0 := by rw [hq]; grind
  unfold qpoly at hm
  have hres := resultant_identity c
  grind

def pInt (a b : Int) : Int := 2*a^4+5*a^3*b+4*a*b^3-2*b^4

theorem universal_isolation :
    pInt 4041 10000<0 ∧ pInt 4042 10000>0 ∧
    (10000: Int)*4041*(3*10000+4041)>9797*10000*(10000+4041) ∧
    (100: Int)*4042*(3*10000+4042)<98*10000*(10000+4042) := by unfold pInt; decide

#print axioms stationary_value
#print axioms asymmetric_stationarity
#print axioms d_difference
#print axioms K_difference
#print axioms q_bound
#print axioms K_at_max_e
#print axioms f_derivative_factor
#print axioms rows
#print axioms constant_coefficient
#print axioms D_coefficient
#print axioms uniform_e_bound
#print axioms division_identity
#print axioms resultant_identity
#print axioms universal_elimination
#print axioms universal_isolation
end SerreMonotone41
