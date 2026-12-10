import Std
open Lean.Grind
namespace MedialTernaryPlaneMix63

variable {K : Type} [Field K]

-- If the slope of u-r*v is s, and s*rho^2=-c, the ratio is
-- (uV*rho^2+c*uW)/(vV*rho^2+c*vW), after clearing denominators.
theorem forced_ratio (uV uW vV vW r s rho c : K)
    (hs : s*(uW-r*vW)=uV-r*vV)
    (hr : s*rho*rho = -c) :
    r*(vV*rho*rho+c*vW)=uV*rho*rho+c*uW := by
  have h := congrArg (fun x : K => x*rho*rho) hs
  grind

theorem ratio_determinant (uV uW vV vW c : K) :
    uV*(c*vW)-(c*uW)*vV = c*(uV*vW-uW*vV) := by grind

-- The numerator and denominator cannot share a zero when the
-- projective axis directions are distinct.
theorem disjoint_roots (A B C D x : K) (hd : A*D-B*C ≠ 0) :
    ¬ (A*x*x+B=0 ∧ C*x*x+D=0) := by
  intro h
  apply hd
  grind

-- With char=3, a root of a quadratic A*x^2+B with both
-- coefficients nonzero has nonzero formal derivative.
theorem simple_root [IsCharP K 3] (A B x : K) (hA : A ≠ 0)
    (hB : B ≠ 0) (hr : A*x*x+B=0) : (2:K)*A*x ≠ 0 := by
  have hx : x ≠ 0 := by grind
  have h2 : (2:K) ≠ 0 := by grind
  have h := Field.mul_inv_cancel hA
  have h' := Field.mul_inv_cancel hx
  have h'' := Field.mul_inv_cancel h2
  grind

variable {S : Type} (op : S → S → S)
def Medial : Prop := ∀ a b c d, op (op a b) (op c d) = op (op a c) (op b d)

theorem diagonal_transfer (hm : Medial op) (a b c z w t : S)
    (hz : op a b=z) (hw : op a c=w) (ht : op b c=t) :
    op z w=op (op a a) t := by
  simpa only [hz,hw,ht] using (hm a a b c).symm

theorem common_reached_label (hm : Medial op) (a b c b' c' z w z' w' t : S)
    (hz : op a b=z) (hw : op a c=w) (ht : op b c=t)
    (hz' : op a b'=z') (hw' : op a c'=w') (ht' : op b' c'=t) :
    op z w=op z' w' :=
  (diagonal_transfer op hm a b c z w t hz hw ht).trans
    (diagonal_transfer op hm a b' c' z' w' t hz' hw' ht').symm

#print axioms forced_ratio
#print axioms ratio_determinant
#print axioms disjoint_roots
#print axioms simple_root
#print axioms diagonal_transfer
#print axioms common_reached_label
end MedialTernaryPlaneMix63
