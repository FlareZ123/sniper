import Std

/- Scalar algebra for the nested-simplex certificate and the affine-density
   Hessian identity. The integrations and convex-order argument are analytic. -/
namespace SimplexManyFacetAgent18

theorem mobiusDeficit (u r D phi b : Rat)
    (hD : D=u+(1-u)*r) (hp : D*phi=u) (hb : D*b=r) :
    D*(1-phi)=D*(1-u)*b := by grind

theorem mobiusJac (u r D phi h : Rat)
    (hp : D*phi=u) (hh : D*h=r) :
    D*D*phi*h=u*r := by grind

theorem momentMatch (S Q e A B C D c r k : Rat)
    (he : 2*e=S*S-Q) (ha : A*e=B*S)
    (hC : C=A*S+k*B) (hD : D=A*Q+B*S) (hc : c=A*r+B) :
    C*(S+r)-D-c*S=k*B*(S+r) := by grind

theorem hessianSum (k q A B e S g : Rat)
    (hq : q=k-1) (ha : A*e=B*S) (hb : B*k*(k+1)=q) :
    -2*A*e-B*k*(k-1)*g+2*B*(S-k*g) = -q*g := by grind

theorem boundaryFlux (A B ri g W : Rat) (hW : W=1) :
    A*ri*g+B*g*W=(A*ri+B)*g := by grind

theorem edgeSecondDerivative (T C D t : Rat) :
    2*(D*T-C)-6*D*t = -2*(C+D*t)+2*(T-2*t)*D := by grind

theorem quadraticCompletion (t lam S Q Q0 cross dot dot0 : Rat)
    (hS : S=1) (hDot : dot=lam*S+2*t*cross)
    (hDot0 : dot0=lam+2*t*Q0) (hOpt : dot0=t*(1+Q0)) :
    dot-t*(1+Q) = -t*(Q+Q0-2*cross) := by grind

#print axioms mobiusDeficit
#print axioms mobiusJac
#print axioms momentMatch
#print axioms hessianSum
#print axioms boundaryFlux
#print axioms edgeSecondDerivative
#print axioms quadraticCompletion
end SimplexManyFacetAgent18
