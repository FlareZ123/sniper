import Std

/-! Exact algebra behind the exceptional real-pole classification.
The analytic monotonicity and asymptotic argument is in the manuscript. -/
namespace FringeRealPole93
open Lean.Grind
section Ring
variable {R : Type u} [CommRing R]

theorem adjacent_residue_factor (t r h Delta A B delta : R)
    (hh : h=1-t) (hd : Delta=t-r) :
    (A*r+B*t+delta*Delta)*(h+delta*Delta)
      +(A+B)*(-h*r-delta*Delta) =
    Delta*(B*h*(1-delta)-delta*((1-delta)*Delta+(A-1)*(1-r))) := by
  grind (splits := 0)

theorem real_normalization (S e X delta d Q K Delta eps h r : R)
    (h0 : S*e*X=delta) (h1 : d*X=1-delta)
    (h2 : Q*d*K=(1-delta)*Delta) :
    S*(eps*Q*e*h*(1-delta)-delta*((1-delta)*Delta+eps*Q*d*(1-r))) =
    (-delta)*Q*d*(S*K+eps*S*(1-r)-eps*h) := by
  have h3 : S*e*(1-delta)=delta*d := calc
    S*e*(1-delta)=S*e*(d*X) := by rw [h1]
    _=(S*e*X)*d := by grind
    _=delta*d := by rw [h0]
  grind (splits := 0)

theorem normalized_even_poly (s S L X : R) :
    S*((1+s)*L*X+1-s^2*L^2)-(1-L^2)=
    (1-S*s^2)*L^2+(1+s)*S*L*X+S-1 := by grind

theorem geometric_block_factor (G x y T : R)
    (hg : G-1=x*(1+y)*T) (ht : 1-y=(1-x)*T) :
    (G-1)*(1-y)=x*(1-x)*(1+y)*T^2 := by grind

theorem k2_sign_identity (x t : R) :
    x*(1-x*t)-(1-t)=(1-x)*((1+x)*t-1) := by grind

theorem positive_pole_quadratic_square (a b c A z : R)
    (h : a*z^2+b+c*z=0) (hc : c^2=A) :
    a^2*z^4+(2*a*b-A)*z^2+b^2=0 := by
  have h' : (a*z^2+b)^2=c^2*z^2 := by grind
  grind (splits := 0)

end Ring

theorem log_two_lower : (11/16 : Rat)<56/81 := by decide
theorem exp_nine_sevenths_lower :
    (1 : Rat)+9/7+(9/7)^2/2+(9/7)^3/6+(9/7)^4/24>7/2 := by decide
theorem ratio_bound : (48/77 : Rat)<5/8 := by decide
theorem root_three_bound : (1/3 : Rat)<9/25 := by decide
theorem exp_five_thirds_lower :
    (1 : Rat)+5/3+(5/3)^2/2+(5/3)^3/6+(5/3)^4/24>5 := by decide
theorem fourth_root_five_bound : (5 : Rat)<(3/2)^4 := by decide
theorem final_square_bound : (25 : Nat)^2*5<64^2 := by decide

#print axioms adjacent_residue_factor
#print axioms real_normalization
#print axioms normalized_even_poly
#print axioms geometric_block_factor
#print axioms k2_sign_identity
#print axioms positive_pole_quadratic_square
#print axioms log_two_lower
#print axioms exp_nine_sevenths_lower
#print axioms ratio_bound
#print axioms root_three_bound
#print axioms exp_five_thirds_lower
#print axioms fourth_root_five_bound
#print axioms final_square_bound
end FringeRealPole93
