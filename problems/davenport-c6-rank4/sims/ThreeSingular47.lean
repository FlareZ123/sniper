import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace ThreeSingular47
variable {K : Type} [Field K]

theorem uCentre (b c p d : K) (h2 : (2:K) ≠ 0)
 (h0 : (2-b+c)*p-(b+c)*d=0)
 (h1 : -(b+c)*p+(2-b+c)*d=0) :
 (1-b)*(p+d)=0 ∧ (1+c)*(p-d)=0 := by
 have h3 : (2:K)*((1-b)*(p+d))=0 := by grind
 have h4 : (2:K)*((1+c)*(p-d))=0 := by grind
 grind

theorem vCentre (a b c p d : K) (h2 : (2:K) ≠ 0)
 (h0 : (2+b-c)*p+(b+c)*d=4)
 (h1 : (b-c-2)*p+(b+c-4*a)*d=4) :
 p= -a*d ∧ (b+c-a*(2+b-c))*d=4 := by
 have h3 : (2:K)*((2:K)*(p+a*d))=0 := by grind
 have h4 : (2:K)*(p+a*d)=0 := by grind
 have h5 : p= -a*d := by grind
 grind

theorem specialPlus (b c d : K) (h2 : (2:K) ≠ 0)
 (h : (b+c-1*(2+b-c))*d=4) :
 c ≠ 1 ∧ (c-1)*d=2 ∧ 4*(1-d)=2*d*(c-3) := by
 have h3 : (2:K)*((c-1)*d-2)=0 := by grind
 have h4 : (c-1)*d=2 := by grind
 grind

theorem specialMinus (b c d : K) (h2 : (2:K) ≠ 0)
 (h : (b+c-(-1)*(2+b-c))*d=4) :
 b ≠ -1 ∧ (b+1)*d=2 ∧ 4*(1+d)=(-2*d)*(-b-3) := by
 have h3 : (2:K)*((b+1)*d-2)=0 := by grind
 have h4 : (b+1)*d=2 := by grind
 grind

theorem oppositeForbidden (a d : K) (h2 : (2:K) ≠ 0)
 (h : (-1+1-a*(2-1-1))*d=4) : False := by
 have h3 : (2:K)*(2:K)=0 := by grind
 have h4 : (2:K)=0 := (Field.of_mul_eq_zero h3).elim id id
 exact h2 h4

theorem threeAlign (p beta gamma x y z w : K) (h2 : (2:K) ≠ 0)
 (hb : beta ≠ 0)
 (h0 : x+y=0) (h1 : beta*z+gamma*p*y=0)
 (h3 : gamma*x+beta*w=0) (h4 : z+p*w=2) : False := by
 have h5 : beta*2=0 := by grind
 grind

theorem normImpossible (a b c t eta : K) (h2 : (2:K) ≠ 0)
 (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
 (he : eta=a*b*c) (hs : a^2=1)
 (h0 : a^2*t*(1-eta^2)=2*eta^2)
 (h1 : b^2*t*(1-eta^2)=2*eta^2)
 (h3 : c^2*t*(1-eta^2)=2*eta^2) : False := by
 have hn : eta ≠ 0 := by grind
 have ht : t*(1-eta^2) ≠ 0 := by
   intro hz
   have h4 : (2:K)*eta^2=0 := by grind
   grind
 have h4 : (b^2-a^2)*(t*(1-eta^2))=0 := by grind
 have h5 : (c^2-a^2)*(t*(1-eta^2))=0 := by grind
 have hb1 : b^2=1 := by grind
 have hc1 : c^2=1 := by grind
 have he1 : eta^2=1 := by grind
 grind

#print axioms uCentre
#print axioms vCentre
#print axioms specialPlus
#print axioms specialMinus
#print axioms oppositeForbidden
#print axioms threeAlign
#print axioms normImpossible
end ThreeSingular47
