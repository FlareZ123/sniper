import Std

set_option maxHeartbeats 2000000
set_option linter.unusedVariables false

theorem cofactorQuadratic (C c k z D B J s L : Int)
    (h1 : C*c=k*z*D*D-B) (h2 : J*c=(D-1)*(D-2))
    (hs : s=J*z) (hL : L=C-k*s) :
    L*D*D-3*C*D+2*C+J*B=0 := by
  grind

theorem cofactorSecondIdentity (C L D r T q : Int)
    (hr : r=3*C-L*D) (hT : T=D*r-2*C) (hq : q=3*r-2*L) :
    q*D*D=4*C+T*(3*D+2) := by
  grind

theorem evenPairSquare (X X' W W' r r' t c D H : Int)
    (hX : X*X=W*W+t*c*r*r)
    (hX' : X'*X'=W'*W'+t*c*r'*r')
    (hp : X*X'+t*c*r*r'=H+2*c)
    (hl : X*r'+X'*r=2*D)
    (hw : W*W'=H)
    (hH : H+c=D*D*t) :
    (W*r'+W'*r)*(W*r'+W'*r)=4*D*D-4*c*r*r' ∧
    (W*r'-W'*r)*(W*r'-W'*r)=4*D*D*(1-t*r*r') := by
  constructor <;> grind

theorem halfPowerNorm (D t c m r : Int) :
    t*(D*m+c*r)*(D*m+c*r)-c*(m+D*t*r)*(m+D*t*r)
      =(D*D*t-c)*(m*m-t*c*r*r) := by
  grind

theorem oddPairSquare (A A' W W' B B' t c D H : Int)
    (hA : t*A*A=W*W+c*B*B)
    (hA' : t*A'*A'=W'*W'+c*B'*B')
    (hp : t*A*A'+c*B*B'=H+2*c)
    (hl : A*B'+A'*B=2*D)
    (hw : W*W'=H)
    (hH : H+c=D*D*t) :
    (W*B'+W'*B)*(W*B'+W'*B)=4*t*D*D-4*c*B*B' ∧
    (W*B'-W'*B)*(W*B'-W'*B)=4*t*D*D*(1-B*B') := by
  constructor <;> grind

theorem evenResultant (D e : Int) :
    4*(D-1)*(D-2)-(e+2)*(e+4)=(2*D+e)*(2*D-e-6) := by
  grind

theorem oddResultant (D t e : Int) :
    (4*t-e*e)*(16*t-e*e) =
    (20*t-2*e*e)*(12*t*D-8*t-e*e)
      -(12*t*D-8*t-e*e)*(12*t*D-8*t-e*e)
      +144*t*t*(D-1)*(D-2) := by
  grind

theorem oddResultantReduce (D t e : Int) :
    4*t*D*D-e*e=4*t*(D-1)*(D-2)+(12*t*D-8*t-e*e) := by
  grind

#print axioms cofactorQuadratic
#print axioms cofactorSecondIdentity
#print axioms evenPairSquare
#print axioms halfPowerNorm
#print axioms oddPairSquare
#print axioms evenResultant
#print axioms oddResultant
#print axioms oddResultantReduce

theorem scaledPairSquare (X X' W W' r r' t c D H A : Int)
    (hX : X*X=W*W+t*c*r*r)
    (hX' : X'*X'=W'*W'+t*c*r'*r')
    (hp : X*X'+t*c*r*r'=A*(H+2*c))
    (hl : X*r'+X'*r=2*D*A)
    (hw : W*W'=A*H)
    (hH : H+c=D*D*t) :
    (W*r'+W'*r)*(W*r'+W'*r)=4*D*D*A*A-4*c*A*r*r' ∧
    (W*r'-W'*r)*(W*r'-W'*r)=4*D*D*A*(A-t*r*r') := by
  constructor <;> grind

theorem scaledResultantPlus (D e A : Int) :
    4*A*A*(D-1)*(D-2)-(e+2*A)*(e+4*A)
      =(2*D*A+e)*(2*D*A-e-6*A) := by
  grind

theorem scaledResultantMinus (D e A : Int) :
    4*A*A*(D-1)*(D-2)-(e-2*A)*(e-4*A)
      =(2*D*A-e)*(2*D*A+e-6*A) := by
  grind

#print axioms scaledPairSquare
#print axioms scaledResultantPlus
#print axioms scaledResultantMinus
