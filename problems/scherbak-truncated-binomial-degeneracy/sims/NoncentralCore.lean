import Lean

/-! Exact scalar core of the noncentral cubic triple-root sieve.
The manuscript supplies the Wronskian reduction, valuation argument,
integer divisor completeness, and real ordering of distinct roots. -/
namespace ScherbakNoncentral18
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def S (H l : Rat) := 3+3*H*l
def V (H l : Rat) := 2+3*H*l+3*H*(H-1)*l^2
def W (H l : Rat) := H*(H-1)*(H-2)*l^3
def A (H l : Rat) := H*l*(l+1)
def L (l : Rat) := 2*l+1

theorem depress (H l y : Rat) :
  (1+H*l+y)^3-S H l*(1+H*l+y)^2+V H l*(1+H*l+y)-W H l =
  y^3-(3*A H l+1)*y-A H l*L l := by
  unfold S V W A L
  grind

theorem scale (a l y : Rat) :
  27*(y^3-(3*a+1)*y-a*l) =
  (3*y)^3-9*(3*a+1)*(3*y)-27*a*l := by grind

theorem middle_eq (a l k : Rat)
  (h : (-k)^3-9*(3*a+1)*(-k)-27*a*l=0) :
  k*(k^2-9)=27*a*(k-l) := by grind

theorem middle_bound_identity (k l : Rat) :
  3*(k-l)*(k^2-3)-k*(k^2-9) = 2*k^3-3*l*k^2+9*l := by grind

theorem divisor_identity (q k ell : Int) :
  q^3*k*(k^2-9)-ell*(ell^2-9*q^2) =
    (q*k-ell)*((q*k)^2+q*k*ell+ell^2-9*q^2) := by grind

theorem upper_factor (l : Rat) :
  27*l^2*(l+1)-2*(2*l+1)^3=(l-1)*(11*l^2+14*l+2) := by grind

theorem upper_positive (l : Rat) (hl : 1<l) :
  2*(2*l+1)^3<27*l^2*(l+1) := by
  have h1 : 0<l-1 := by grind
  have h2 : 0<l*l := Rat.mul_pos (by grind) (by grind)
  have h3 : 0<11*l^2+14*l+2 := by grind
  have h4 : 0<(l-1)*(11*l^2+14*l+2) := Rat.mul_pos h1 h3
  have he := upper_factor l
  grind

theorem remaining_discriminant (k x y a : Rat)
  (hs : x+y=k) (hp : x*y=k^2-9*(3*a+1)) :
  (x-y)^2=36*(3*a+1)-3*k^2 := by grind

theorem integer_end (l : Int) :
  l*(l^2-1)=l*(l+1)*(3*l-(2*l+1)) := by grind

theorem integer_prime_neighbor (l : Int) :
  l*(l-1)*(l-2)+6=(l+1)*(l^2-4*l+6) := by grind

#print axioms depress
#print axioms scale
#print axioms middle_eq
#print axioms middle_bound_identity
#print axioms divisor_identity
#print axioms upper_factor
#print axioms upper_positive
#print axioms remaining_discriminant
#print axioms integer_end
#print axioms integer_prime_neighbor
end ScherbakNoncentral18
