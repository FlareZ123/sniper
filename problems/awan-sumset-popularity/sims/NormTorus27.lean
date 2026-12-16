import Lean

namespace NormTorus27

theorem quadratic_norm_mul (d a b c e : Int) :
    (a*c+d*b*e)^2-d*(a*e+b*c)^2 = (a*a-d*b*b)*(c*c-d*e*e) := by grind

theorem third_support_norms (x y : Int) :
    let S := x*x+y*y
    let T := x*x-y*y
    let P := x*y
    let E := x^4+y^4-10*S
    (S-10)^2+T^2-100=2*E ∧ (S-5)^2-2*P^2-25=E := by
  dsimp
  constructor <;> grind

theorem gaussian_split_factor (x y r : Int) :
    x*x+y*y-5+5*r-(1+r)*x*x = y*y-5-r*(x*x-5) := by grind

theorem real_split_factor (x y r : Int) :
    (1+r)*(x*x+y*y-10+5*r)-(x+y)^2 =
      r*(x*x+y*y-5-r*x*y)+(r*r-2)*(x*y+5) := by grind

theorem real_split_degenerate (r : Int) :
    2+r-r*(1+r)=2-r*r := by grind

theorem height_difference (a b : Int) :
    (a^4-10*a*a)-(b^4-10*b*b)=(a*a-b*b)*(a*a+b*b-10) := by grind

theorem divisible_level (h a b : Int) :
    (h*a)^4+(h*b)^4-10*((h*a)^2+(h*b)^2) =
      h*h*(h*h*(a^4+b^4)-10*(a*a+b*b)) := by grind

theorem forced_projection (mu g1 g2 r1 r2 : Bool)
    (h : (mu ^^ g1 ^^ g2 ^^ r1 ^^ r2) = false)
    (h' : (mu ^^ r1 ^^ r2) = false) : g1=g2 := by
  cases mu <;> cases g1 <;> cases g2 <;> cases r1 <;> cases r2 <;> simp_all

theorem certificate_factor_products :
    (252029 : Nat)*924906283798229=233103205799383856641 ∧
    (24635364839 : Nat)*302788395233=7459302585580283412487 ∧
    (2 : Nat)*3*163*2269*122147^2*225299=7459302585580283412462 := by decide

theorem certificate_height :
    (7459302585580283412462 : Nat) < 82*122147^4-100*122147^2 := by decide

theorem certificate_level :
    (258741 : Nat)^4+233593^4-10*(258741^2+233593^2)=7459302585580283412462 := by decide

#print axioms quadratic_norm_mul
#print axioms third_support_norms
#print axioms gaussian_split_factor
#print axioms real_split_factor
#print axioms real_split_degenerate
#print axioms height_difference
#print axioms divisible_level
#print axioms forced_projection
#print axioms certificate_factor_products
#print axioms certificate_height
#print axioms certificate_level

end NormTorus27
