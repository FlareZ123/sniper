import Std
open Lean.Grind
namespace MedialSidonMixed63
variable {K : Type} [Field K]

def f (c a b x : K) := c*x*x+a*x+b

theorem quadratic_difference (c a b x y : K) :
  f c a b x-f c a b y = (x-y)*(c*(x+y)+a) := by
  simp [f]; grind

theorem same_difference (c a b c' a' b' x y z w : K)
  (h1 : x-y=z-w) (h2 : c*(x+y)+a=c'*(z+w)+a') :
  f c a b x-f c a b y=f c' a' b' z-f c' a' b' w := by
  rw [quadratic_difference,quadratic_difference,h1,h2]

theorem example_aa : (2 : Rat)+2*(12/25)^2 = 1538/625 := by decide +kernel
theorem example_bb : (2 : Rat)+(1-12/25)/(4/3) = 239/100 := by decide +kernel
theorem example_ab : (1/2 : Rat)+5*(1-12/25)/(4/3) = 49/20 := by decide +kernel
theorem example_improvement : (1538/625 : Rat) < 5/2 ∧
  (239/100 : Rat) ≤ 1538/625 ∧ (49/20 : Rat) ≤ 1538/625 := by decide +kernel
#print axioms quadratic_difference
#print axioms same_difference
#print axioms example_aa
#print axioms example_bb
#print axioms example_ab
#print axioms example_improvement
end MedialSidonMixed63
