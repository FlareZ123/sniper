import Lean

/-! Scalar identities underlying the one-tail mixed-path proof. -/

theorem aStepJet (p q w : Int) :
    p*w + q*w = (p+q)*w := by grind

theorem bStepJet (p w w' : Int) :
    p*w - p*(w-w') = p*w' := by grind

theorem crossSkew (p1 p2 q1 q2 w : Int) :
    -q1*p2*w - (-q2*p1*w) = (p1*q2-p2*q1)*w := by grind

theorem aDet (p1 p2 q1 q2 : Int) :
    (p1+q1)*q2-(p2+q2)*q1 = p1*q2-p2*q1 := by grind

theorem bDet (p1 p2 q1 q2 : Int) :
    p1*(p2+q2)-p2*(p1+q1) = p1*q2-p2*q1 := by grind

theorem finiteDifferenceLeading (A Z : Int) :
    A*A-Z*Z-(A-Z)*(A-Z) = 2*Z*(A-Z) := by grind

theorem negativeRankDet (a b p1 p2 q1 q2 : Int) :
    (a*p1*p1+b*q1*q1)*(a*p2*p2+b*q2*q2)
      -(a*p1*p2+b*q1*q2)*(a*p1*p2+b*q1*q2)
      = a*b*(p1*q2-p2*q1)*(p1*q2-p2*q1) := by grind

#print axioms aStepJet
#print axioms bStepJet
#print axioms crossSkew
#print axioms aDet
#print axioms bDet
#print axioms finiteDifferenceLeading
#print axioms negativeRankDet
