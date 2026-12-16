import Std
namespace UpperSecond67
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem endpoint_inside (q r lam : Int) :
  (q-2)*r-r*(r-1)-lam*(q-2)*(q-r-1) =
  (q-r-1)*(r-lam*(q-2)) := by grind

theorem endpoint_outside (q r lam : Int) :
  -r*(r+1)+lam*(q-2)*(r+1) = -(r+1)*(r-lam*(q-2)) := by grind

theorem high7 : (17:Nat)^5 > 2^8*5040 := by decide
theorem high9 : (11:Nat)^7*7^2 > 2^10*362880 := by decide

theorem congruence_first (q a l : Int) :
  a*(a-q)+(q-1)*(q*l+a)^2 =
  q*(a*(a-1)+2*a*(q-1)*l+q*(q-1)*l*l) := by grind

def poly (a t : Int) : Int := 3*a*a-(4*t+2)*a-1

theorem congruence_second (q a l t : Int) (hl : 2*l=a-1+q*t) :
  4*(a*(a-1)+2*a*(q-1)*l+q*(q-1)*l*l) =
  q*(poly a t+q*(4*a*t+(a-1)^2+2*(q-1)*(a-1)*t+q*(q-1)*t*t)) := by
  unfold poly
  have h : 4*l*l=(a-1+q*t)^2 := by grind
  grind

theorem poly_nonzero (a t : Int) (ha : 2<=a) : Not (poly a t = 0) := by
  intro h
  unfold poly at h
  let c := 3*a-4*t-2
  have hc : a*c=1 := by dsimp [c]; grind
  have hpos : 1<=c := by
    by_cases hc0 : c<=0
    · have hle : a*c<=0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hc0
      omega
    · omega
  have hge : 2<=a*c := by
    have hx : 0<=a*(c-1) := Int.mul_nonneg (by omega) (by omega)
    grind
  omega

theorem poly_square (a t : Int) :
  12*poly a t=(6*a-(4*t+2))^2-(4*t+2)^2-12 := by
  unfold poly
  grind

theorem scalar_quadratic (q a t m : Int) :
  let L:=a-1+q*t
  let A:=2*a*(a-1)
  2*a*(a-1)*(m-1)*(m-2)-(q-1)*L*((q+2*a)*m-4*a-q*L) =
  A*m*m+(-3*A-(q-1)*L*(q+2*a))*m+2*A+(q-1)*L*(4*a+q*L) := by
  dsimp
  grind

theorem div_factor1 (s q : Int) : s*(q-1)+(s+1)=s*q+1 := by grind
theorem div_factor2 (s q t : Int) : s*(-1+q*t)+(s+t)=t*(s*q+1) := by grind
theorem div_factor3 (N s q t : Int) :
  s^3*(N*q^3+q-q^2*t)+(N+s^2+s*t) =
  (s*q+1)*(N*((s*q)^2-s*q+1)+s^2-s*t*(s*q-1)) := by grind

theorem f_as_product (a t : Int) : poly a t+1=a*(3*a-4*t-2) := by
  unfold poly
  grind

#print axioms endpoint_inside
#print axioms endpoint_outside
#print axioms high7
#print axioms high9
#print axioms congruence_first
#print axioms congruence_second
#print axioms poly_nonzero
#print axioms poly_square
#print axioms scalar_quadratic
#print axioms div_factor1
#print axioms div_factor2
#print axioms div_factor3
#print axioms f_as_product
end UpperSecond67
