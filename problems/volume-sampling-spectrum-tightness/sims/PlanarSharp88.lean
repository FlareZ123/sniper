import Lean

/- Scalar algebra for the uniform sharp large-n planar pair theorem.
   The compactness, angular geometry, and local-rigidity arguments are analytic. -/
namespace PlanarSharp88

theorem normalized_coeff (s eta A B tau : Rat)
    (he : 2*(s+1)*eta=s^2+2*s+3/4+tau)
    (ha : A=eta-s) (hb : B=2*s*eta-s^2) :
    2*A+B=3/4+tau := by grind

theorem conditional_weight (A B h x v e tau : Rat)
    (h1 : 2*A+B=3/4+tau) (h2 : h*x=1) :
    x*(A*(h+1-v)+B*h*(1-v)-(3/4+e)) =
      (A+B)*(1-x)+tau*x-e*x-(A*x+B)*v := by grind

theorem integrated_conditional (A B C mw mu v rhs : Rat)
    (hc : C=A+B) (hr : -C*v+(A*mw+B*mu)*v=rhs) :
    C*v-(A*mw+B*mu)*v = -rhs := by grind

theorem coefficient_cleared (s B C : Rat)
    (hb : 4*(s+1)*B=s*(4*s+3))
    (hc : 2*C=3/4+B) :
    4*(s+1)*(3+4*C)=2*(2*s+3)^2 := by grind

theorem coefficient_square (s B C : Rat)
    (hb : 4*(s+1)*B=s*(4*s+3))
    (hc : 2*C=3/4+B) :
    4*(4*C^2+B)*(2*s+3)^2=(3+4*C)^2*(2*s+1)^2 := by
  have h1 : (8*(s+1)*C)=4*s^2+6*s+3 := by grind
  have h2 : (2*(s+1)*(3+4*C))=(2*s+3)^2 := by grind
  have h3 : 16*(s+1)^2*(4*C^2+B)=(2*s+3)^2*(2*s+1)^2 := by grind
  have h4 : 4*(s+1)^2*(3+4*C)^2=(2*s+3)^4 := by grind
  by_cases hz : s+1=0
  · grind
  · grind

-- A rational encoding of the cyclic angular calculation, in coordinates
-- Re(sum u_g z_g) and Im(sum u_g z_g)/sqrt(3), with z_g cube roots.
theorem cyclic_linear (u0 u1 u2 b0 b1 b2 : Rat)
    (hu : u0+u1+u2=0)
    (h0 : 3*(b1-b0)=4*u2)
    (h1 : 3*(b2-b1)=4*u0)
    (_h2 : 3*(b0-b2)=4*u1) :
    -(3/2)*(b1-b2)=(4/3)*(u0-(u1+u2)/2) ∧
      b0-(b1+b2)/2=(2/3)*(u1-u2) := by grind

-- If the group counts are integral and not all equal, their triangular
-- lattice norm is a positive integer; unit norm means balanced counts.
theorem count_norm (a b c : Int) :
    2*(a*a+b*b+c*c-a*b-b*c-c*a)=(a-b)^2+(b-c)^2+(c-a)^2 := by grind

theorem int_square_nonneg (x : Int) : 0 <= x^2 := by
  by_cases hx : 0 <= x
  · simpa [Int.pow_succ] using Int.mul_nonneg hx hx
  · have hn : x <= 0 := by omega
    simpa [Int.pow_succ] using Int.mul_nonneg_of_nonpos_of_nonpos hn hn

theorem int_small_square (x : Int) (h : x^2 <= 2) : -1 <= x ∧ x <= 1 := by
  have hpos : ∀ y : Int, 2 <= y → 4 <= y^2 := by
    intro y hy
    have h1 : 2*y <= y*y := Int.mul_le_mul_of_nonneg_right hy (by omega)
    have h2 : 4 <= 2*y := by omega
    have hp : y^2 = y*y := by grind
    omega
  constructor
  · by_cases hn : -1 <= x
    · exact hn
    · have hm : 2 <= -x := by omega
      have hs := hpos (-x) hm
      have hp : (-x)^2 = x^2 := by grind
      omega
  · by_cases hn : x <= 1
    · exact hn
    · have hm : 2 <= x := by omega
      have hs := hpos x hm
      omega

theorem count_unit (a b c : Int)
    (h : a*a+b*b+c*c-a*b-b*c-c*a=1) :
    -1 <= a-b ∧ a-b <= 1 ∧ -1 <= b-c ∧ b-c <= 1 ∧ -1 <= c-a ∧ c-a <= 1 := by
  have hs := count_norm a b c
  rw [h] at hs
  have h1 := int_square_nonneg (a-b)
  have h2 := int_square_nonneg (b-c)
  have h3 := int_square_nonneg (c-a)
  have ha := int_small_square (a-b) (by omega)
  have hb := int_small_square (b-c) (by omega)
  have hc := int_small_square (c-a) (by omega)
  exact ⟨ha.1,ha.2,hb.1,hb.2,hc.1,hc.2⟩

-- Equality of the two cross ratios and same-direction dominance reduce
-- to simple cross-multiplied identities (denominators are positive analytically).
theorem cross_equation (s x y d e : Rat) :
    (s^2+s*(x+y)+d)*(2*s+2*y)-(s^2+2*s*y+e)*(2*s+x+y)=
      s^2*(x-y)+d*(2*s+2*y)-e*(2*s+x+y) := by grind

theorem within_largest (s x y d e : Rat)
    (h : s^2*(x-y)+d*(2*s+2*y)=e*(2*s+x+y)) :
    d*(2*s+2*x)-s^2*(x-y)=(2*d-e)*(2*s+x+y) := by grind

theorem normalized_contrast_change (s t dC dB dA : Rat)
    (ha : 2*(s+1)*dA=t) (hb : dB=2*s*dA) (hc : dC=dA+dB) :
    2*(s+1)*dC=(1+2*s)*t ∧ 2*(s+1)*dB=2*s*t := by grind

#print axioms normalized_coeff
#print axioms conditional_weight
#print axioms integrated_conditional
#print axioms coefficient_cleared
#print axioms coefficient_square
#print axioms cyclic_linear
#print axioms count_norm
#print axioms int_square_nonneg
#print axioms int_small_square
#print axioms count_unit
#print axioms cross_equation
#print axioms within_largest
#print axioms normalized_contrast_change
end PlanarSharp88
