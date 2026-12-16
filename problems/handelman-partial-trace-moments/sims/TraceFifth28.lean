import Lean
namespace TraceFifth28
open Lean.Grind

-- The correction direction contains z^(-1),...,z^(-6).
-- For total degrees <= 4, every term involving >= 2 such factors
-- has exponent in the trace-dual zero window [-24,2].
theorem support_multiple (a b c k r : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hk : 2 ≤ k) (hdeg : a+b+c+k ≤ 4)
    (hr : -6*k ≤ r ∧ r ≤ -k) :
    -24 ≤ 2*a+b-c+r ∧ 2*a+b-c+r ≤ 2 := by omega

theorem support_linear_first_two (a b c r : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hdeg : a+b+c ≤ 1) (hr : -6 ≤ r ∧ r ≤ -1) :
    -12 ≤ 2*a+b-c+r ∧ 2*a+b-c+r ≤ 2 := by omega

theorem support_linear_third (a b c r : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hdeg : a+b+c=2) (hr : -6 ≤ r ∧ r ≤ -1) :
    -18 ≤ 2*a+b-c+r ∧
    (2*a+b-c+r ≤ 2 ∨ (a=2 ∧ b=0 ∧ c=0 ∧ r= -1)) := by omega

-- For the limiting nonvanishing witness we may use q supported
-- only in z^(-2),z^(-3),z^(-4), making the fifth power safe.
theorem witness_multiple_fifth (a c k r : Int)
    (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hk : 2 ≤ k) (hdeg : a+c+k=5)
    (hr : -4*k ≤ r ∧ r ≤ -2*k) :
    -20 ≤ 2*a-c+r ∧ 2*a-c+r ≤ 2 := by omega

theorem witness_linear_fourth (a c r : Int)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hdeg : a+c=3)
    (hr : -4 ≤ r ∧ r ≤ -2) :
    -16 ≤ 2*a-c+r ∧
    (2*a-c+r ≤ 2 ∨ (a=3 ∧ c=0 ∧ (r= -2 ∨ r= -3))) := by omega

theorem witness_linear_fifth (a c r : Int)
    (ha : 0 ≤ a) (hc : 0 ≤ c) (hdeg : a+c=4)
    (hr : -4 ≤ r ∧ r ≤ -2) :
    -20 ≤ 2*a-c+r ∧
    (2*a-c+r ≤ 2 ∨ (a=4 ∧ c=0) ∨ (a=3 ∧ c=1 ∧ r= -2)) := by omega

variable {F : Type} [Field F] [IsCharP F 0]

theorem quartic_direction (l L D : F) (hd : 3+l^2*D ≠ 0) :
    let eta := -l^2*L/(3+l^2*D)
    3*eta+l^2*(L+eta*D)=0 := by
  dsimp
  grind

theorem solve_fifth (h j k b mix l : F) (hd : 20*b+20*l^2*mix ≠ 0) :
    let w := -(5*h+10*l^2*j+l^4*k)/(20*b+20*l^2*mix)
    5*(h+4*w*b)+10*l^2*(j+2*w*mix)+l^4*k=0 := by
  dsimp
  grind

theorem witness_sixth_linear (H J h2 h3 q2 q3 : F) (hq : q3 ≠ 0) :
    let s0 := -h3/3
    q3*(J+5*(-H/(4*q3))*((h3+4*s0)*q2+h2*q3)) =
      J*q3-(5*H/4)*((-h3/3)*q2+h2*q3) := by
  dsimp
  grind

#print axioms support_multiple
#print axioms support_linear_first_two
#print axioms support_linear_third
#print axioms witness_multiple_fifth
#print axioms witness_linear_fourth
#print axioms witness_linear_fifth
#print axioms quartic_direction
#print axioms solve_fifth
#print axioms witness_sixth_linear
end TraceFifth28
