import Std

/- Scalar core for the weighted-center strip lemma. The analytic integration,
   convex order and semialgebraic algorithm remain ordinary proofs. -/
namespace SimplexUniformHingeAgent18

-- The three-coordinate direction is barycenter preserving and hinge tangent.
theorem directionSum (L S T : Rat) :
    (S+T) - (L+T) + (L-S) = 0 := by grind

theorem directionTangent (L S T : Rat) :
    L*(S+T) - S*(L+T) - T*(L-S) = 0 := by grind

-- For positive A=L+T and B=S+T, the ratio of strip width to
-- direction derivative is T/(A*B); denominators are cleared here.
theorem stripCancellation (A B T u v : Rat) :
    T*(B*v+A*u) = T*B*v+T*A*u := by grind

theorem stripCross (A B T u v W D : Rat)
    (hw : W*(A*B*u*v)=T*(B*v+A*u))
    (hd : D*(u*v)=B*v+A*u) :
    W*(A*B*u*v)=T*D*(u*v) := by grind

-- The pivot facet consumes the difference between the two strip budgets.
theorem pivotBudget (A B T alpha beta p : Rat)
    (ha : A*alpha=T) (hb : B*beta=T)
    (hp : A*B*p=(A-B)*T) :
    A*B*(beta-alpha-p)=0 := by grind

-- Coordinate moment differences and total excess mass.
theorem coordGap (n P c a : Rat) :
    (c*(P-a)-n)-(c*(P-1)-n)=c*(1-a) := by grind

theorem totalGap (n P c gamma M : Rat)
    (hg : P*gamma=P*c-n) (hm : M=P*c-(n+1)) :
    M=P*gamma-1 := by grind

-- Uniform quantitative neighborhood: B=4*n*(n+1)^2.
theorem neighborhoodBudget (n B : Rat)
    (hB : B=4*n*(n+1)^2) :
    B=4*(n+1)*(n*(n+1)) := by grind

#print axioms directionSum
#print axioms directionTangent
#print axioms stripCancellation
#print axioms stripCross
#print axioms pivotBudget
#print axioms coordGap
#print axioms totalGap
#print axioms neighborhoodBudget
end SimplexUniformHingeAgent18
