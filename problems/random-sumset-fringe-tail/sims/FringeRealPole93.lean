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

-- Discrete continuant/Cassini induction and the cancellation factor.
theorem continuant_step (B A u v t s : R) :
    (B*u-A*v)*t-u*(B*t-A*s)=A*(u*s-v*t) := by grind

theorem diophantine_factor (u v X Y Z w a : R)
    (h1 : u*X-v*Z=a*u)
    (h2 : v*X-u*Y= -a*v) :
    u*X-v*Z+w*(v*X-u*Y)=a*(u-w*v) := by grind

end Ring

-- A positive integer dividing a coprime power is necessarily one.
theorem integer_divisor_obstruction (a W v E : Nat)
    (he : W*v*E=a) (hc : Nat.gcd W a=1) : W=1 := by
  have hd : W ∣ a := ⟨v*E, by rw [← he]; ac_rfl⟩
  have h := Nat.dvd_gcd (Nat.dvd_refl W) hd
  rw [hc] at h
  exact Nat.dvd_one.mp h


-- Numeric rational bounds, cleared by their positive common denominators.
theorem log_two_lower : 11*81 < (56*16 : Nat) := by decide
theorem exp_nine_sevenths_lower :
    24*7^4+24*9*7^3+12*9^2*7^2+4*9^3*7+9^4 > (84*7^4 : Nat) := by decide
theorem ratio_bound : 48*8 < (5*77 : Nat) := by decide
theorem root_three_bound : 25 < (9*3 : Nat) := by decide
theorem exp_five_thirds_lower :
    24*3^4+24*5*3^3+12*5^2*3^2+4*5^3*3+5^4 > (120*3^4 : Nat) := by decide
theorem fourth_root_five_bound : 5*2^4 < (3^4 : Nat) := by decide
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
#print axioms continuant_step
#print axioms diophantine_factor
#print axioms integer_divisor_obstruction
end FringeRealPole93
