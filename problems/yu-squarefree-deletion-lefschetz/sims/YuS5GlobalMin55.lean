import Std
open Lean.Grind
namespace YuS5GlobalMin55
set_option warningAsError true
set_option maxHeartbeats 0

def cleared {K : Type u} [CommRing K] (A B C D E X : K) : K :=
  96*(X^5-A*X^4+B*X^3-C*X^2+D*X-E)
  +32*(X^4-A*X^3+B*X^2-C*X+D)*(A-X)
  +8*(X^3-A*X^2+B*X-C)*(A-X)^2

def expanded {K : Type u} [CommRing K] (A B C D E X : K) : K :=
  72*X^5-56*A*X^4-8*(A^2-9*B)*X^3
  -8*(A^3-2*A*B+9*C)*X^2+8*(A^2*B-2*A*C+8*D)*X
  -8*(A^2*C-4*A*D+12*E)

theorem scalar_expansion {K : Type u} [CommRing K] (A B C D E X : K) :
    cleared A B C D E X=expanded A B C D E X := by
  unfold cleared expanded
  grind

/-- The two high coefficients cancel when the deleted evaluation point
is y=(A-X)/2. This gives the cleared expression above. -/
theorem highest_terms_cancel {K : Type u} [CommRing K] (A X : K) :
    -2*(X-A)*(A-X)^4-2*(A-X)^5=0 := by grind

/-- In the five-distinct case the unique doubled ratio is normalized to
one.  N=72 H forces these two coefficient equations. -/
theorem five_distinct {K : Type u} [Field K] (A B : K)
    (h8 : (8:K) ≠ 0) (h45 : (45:K) ≠ 0)
    (h4 : -56*A=72*(1-A))
    (h3 : -8*(A^2-9*B)=72*(1-A+B)) : False := by
  have he : 8*(2*A-9)=0 := by grind
  have hA : 2*A=9 := by grind
  have hf : 8*(A^2-9*A+9)=0 := by grind
  have hq : A^2-9*A+9=0 := by grind
  have hz : (45:K)=0 := by grind
  exact h45 hz

#print axioms scalar_expansion
#print axioms highest_terms_cancel
#print axioms five_distinct
end YuS5GlobalMin55
