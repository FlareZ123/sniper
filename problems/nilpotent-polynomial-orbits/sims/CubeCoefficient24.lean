import Std
namespace CubeCoefficient24

def R (a : Int) (n : Nat) : Int := (List.range n).foldl (fun z i => z + a^i) 0

def r4 (a : Int) : Int := 1+a+a^2+a^3

def r14 (a : Int) : Int := 1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11+a^12+a^13

def D (a c : Int) : Int := (a-1)*(1+c*a*(a-1))
def E (a c : Int) : Int := 1+(a-1)*(c-1)

theorem cubic_identity (a k c : Int) :
  k*(a*k-1)*(1+(a-1)*(k-1+c*(1+a*(a-1)*k))) =
  a*D a c*k^3+(a*E a c-D a c)*k^2-E a c*k := by
  unfold D E
  grind

theorem zero_modulus (a k c : Int)
    (h : r14 a = a*D a c*k^3+(a*E a c-D a c)*k^2-E a c*k) :
    a ∣ k*(k+c-2)-1 := by
  refine ⟨1+a+a^2+a^3+a^4+a^5+a^6+a^7+a^8+a^9+a^10+a^11+a^12 -
    ((D a c)*k^3 + ((E a c)-1-c*(a-1)^2)*k^2 - (c-1)*k), ?_⟩
  unfold r14 D E at *
  grind

theorem residual_identity (a k d : Int) :
  let r := 3*d^3*r4 a-a-2-3*d^4*k
  let j := r4 a-d*k
  a+2+r=3*d^3*j := by
  dsimp
  grind

theorem residual_congruence (a k d r j : Int)
    (ha : a+2+r=3*d^3*j) (hj : j=r4 a-d*k) :
    d ∣ j-r4 (-2-r) := by
  have hdiv : a-(-2-r)=d*(3*d^2*j) := by grind
  have hpoly : r4 a-r4 (-2-r) = (a-(-2-r))*(1+a+(-2-r)+a^2+a*(-2-r)+(-2-r)^2) := by
    unfold r4
    grind
  refine ⟨3*d^2*j*(1+a+(-2-r)+a^2+a*(-2-r)+(-2-r)^2)-k, ?_⟩
  grind

theorem zero_residual_center (a k d : Int)
    (hj : r4 a=d*k) (h : a ∣ k*(k+d^3-2)-1) :
    a ∣ d^4-d^2-2*d+1 := by
  obtain ⟨v,hv⟩ := h
  have hk : d*k=1+a*(1+a+a^2) := by unfold r4 at hj; grind
  refine ⟨d^2*v-(1+a+a^2)*(2+a*(1+a+a^2)+d*(d^3-2)), ?_⟩
  grind

theorem cube_difference (k r : Int) : k^3-r^3=(k-r)*(k^2+k*r+r^2) := by grind

theorem positive_quadratic (k r : Int) : 4*(k^2+k*r+r^2)-3*k^2=(k+2*r)^2 := by grind

end CubeCoefficient24
#print axioms CubeCoefficient24.cubic_identity
#print axioms CubeCoefficient24.zero_modulus
#print axioms CubeCoefficient24.residual_identity
#print axioms CubeCoefficient24.residual_congruence
#print axioms CubeCoefficient24.zero_residual_center
#print axioms CubeCoefficient24.cube_difference
#print axioms CubeCoefficient24.positive_quadratic
