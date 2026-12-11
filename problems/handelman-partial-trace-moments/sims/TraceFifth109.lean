import Lean
namespace TraceFifth109
open Lean.Grind
variable {R : Type} [CommRing R]

theorem fourth_expand (x q w : R) :
    (x+w*q)^4 = x^4+4*w*q*x^3+6*w^2*q^2*x^2+
      4*w^3*q^3*x+w^4*q^4 := by grind

theorem fifth_expand (x q w : R) :
    (x+w*q)^5 = x^5+5*w*q*x^4+10*w^2*q^2*x^3+
      10*w^3*q^3*x^2+5*w^4*q^4*x+w^5*q^5 := by grind

theorem sixth_diff (x v : R) :
    (x+v)^6-(x-v)^6 = 2*(6*x^5*v+20*x^3*v^3+6*x*v^5) := by grind

theorem limit_center_fifth (z r s : R) (h : z*r=1) :
    (z^2+s*r)^5 = z^10+5*s*z^7+10*s^2*z^4+
      10*s^3*z+5*s^4*r^2+s^5*r^5 := by grind

-- a,b,c count powers z^2,z,z^-1; k counts q factors.
-- r is the sum of the k exponents, each in [-8,-3].
theorem support_first_three (a b c k r : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hk : 1 ≤ k) (hdeg : a+b+c+k ≤ 3)
    (hr : -8*k ≤ r ∧ r ≤ -3*k) :
    -40 ≤ 2*a+b-c+r ∧ 2*a+b-c+r ≤ 2 := by omega

theorem support_fourth (a b c k r : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hk : 1 ≤ k) (hdeg : a+b+c+k = 4)
    (hr : -8*k ≤ r ∧ r ≤ -3*k) :
    -40 ≤ 2*a+b-c+r ∧
    (2*a+b-c+r ≤ 2 ∨ (a=3 ∧ b=0 ∧ c=0 ∧ k=1 ∧ r= -3)) := by omega

-- At lambda=0 the z term has coefficient zero (b=0).
theorem support_fifth_limit (a c k r : Int)
    (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hk : 1 ≤ k) (hdeg : a+c+k=5)
    (hr : -8*k ≤ r ∧ r ≤ -3*k) :
    -40 ≤ 2*a-c+r ∧
    (2*a-c+r ≤ 2 ∨ (a=4 ∧ c=0 ∧ k=1 ∧ -5 ≤ r ∧ r ≤ -3)) := by omega

theorem solve_fifth {F : Type} [Field F] [IsCharP F 0]
    (h j k q3 mix l : F) (hd : 20*q3+20*l^2*mix ≠ 0) :
    let w := -(5*h+10*l^2*j+l^4*k)/(20*q3+20*l^2*mix)
    5*(h+4*w*q3)+10*l^2*(j+2*w*mix)+l^4*k=0 := by
  dsimp
  grind

theorem limit_linear {F : Type} [Field F] [IsCharP F 0]
    (H J h2 q3 q5 : F) (hq : q3 ≠ 0) :
    q3*(J+5*(-H/(4*q3))*(h2*q3+q5)) =
      J*q3-(5*H/4)*(h2*q3+q5) := by grind

theorem bad_center {F : Type} [Field F] [IsCharP F 0]
    (H q3 x1 x2 u1 u2 : F) (hq : q3 ≠ 0) :
    q3*((x1-H/(4*q3)*u1)-(x2-H/(4*q3)*u2)) =
      q3*(x1-x2)-(H/4)*(u1-u2) := by grind

theorem block_det (alpha beta : R) :
    alpha*0-beta*beta = -beta^2 := by grind

#print axioms fourth_expand
#print axioms fifth_expand
#print axioms sixth_diff
#print axioms limit_center_fifth
#print axioms support_first_three
#print axioms support_fourth
#print axioms support_fifth_limit
#print axioms solve_fifth
#print axioms limit_linear
#print axioms bad_center
#print axioms block_det
end TraceFifth109
