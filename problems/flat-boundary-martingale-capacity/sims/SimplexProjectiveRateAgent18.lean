import Std

/- Scalar algebra used in the quantitative compactness proof. -/
namespace SimplexProjectiveRateAgent18

theorem lineRatioCross (b m R x y : Rat) :
    (b+m*y)*(R-x)-(b+m*x)*(R-y)=(y-x)*(b+m*R) := by grind

theorem signedHingeQuadratic (d R x0 Q : Rat)
    (hQ : Q=x0*(d+2)*R-R*R) :
    4*Q+(2*R-x0*(d+2))*(2*R-x0*(d+2))=x0*x0*(d+2)*(d+2) := by grind

theorem factorComparison (e h : Rat) (_he : 0<=e) (_he1 : e<=1) (hh : h<=e)
    (hm : 0<=e*e*(1-e)) :
    (1+e)*(1-e)*(1-e)<=1-h := by grind

theorem affineCoefficient (k E ei q : Rat) (hq : q*E=E-(k-1)*ei) :
    E-(k-1)*ei=q*E := by grind

theorem exponentNumerator (d : Rat) (_hd : d>=1)
    (hprod : 0<=(d-1)*(8*d+3)) : 8*d*d-5*d-2>=1 := by grind

#print axioms lineRatioCross
#print axioms signedHingeQuadratic
#print axioms factorComparison
#print axioms affineCoefficient
#print axioms exponentNumerator
end SimplexProjectiveRateAgent18
