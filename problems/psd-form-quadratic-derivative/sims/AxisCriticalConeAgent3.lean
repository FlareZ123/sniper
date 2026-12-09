import Std

/-! Rational/integer algebra for the critical PSD versus SOS cone.
The monomial indexing, finite-rank certificates and Gram block analysis are
in the accompanying written proof and exact Python checker. -/

def cubic (e1 e2 e3 : Rat) : Rat := e1^3 - 4*e1*e2 + 9*e3

theorem mergeSmallestIdentity (r a b u v : Rat) :
    cubic (r+a+b) (u+r*(a+b)+a*b) (v+u*(a+b)+r*a*b) -
      cubic (r+a+b) (u+r*(a+b)) (v+u*(a+b)) =
        a*b*(5*r-4*(a+b)) := by
  unfold cubic
  grind

theorem schurThreeIdentity (a b c : Rat) :
    a^3+b^3+c^3-(a*a*b+a*a*c+b*b*a+b*b*c+c*c*a+c*c*b)+3*a*b*c =
      (a-b)^2*(a+b-c)+c*(a-c)*(b-c) := by grind

theorem tripleDifference (a b c d e : Rat)
    (h1 : a+c+e=0) (h2 : b+d+e=0) :
    (a-b)+(c-d)=0 := by grind

theorem threePairSums (a b c : Rat)
    (h1 : a+b=0) (h2 : a+c=0) (h3 : b+c=0) : a=0 := by grind

theorem criticalBlend (a b u v e s c w : Rat) (h : w=u-s*v+c*e) :
    a*(u-s*v)+b*e=a*w+(b-a*c)*e := by grind

theorem squarefreeCounts (k s choose2 choose3 : Int)
    (h : s=k-2) (h2 : 2*choose2=k*(k-1))
    (h3 : 6*choose3=k*(k-1)*(k-2)) :
    2*s*choose2=6*choose3 := by grind

#print axioms mergeSmallestIdentity
#print axioms schurThreeIdentity
#print axioms tripleDifference
#print axioms threePairSums
#print axioms criticalBlend
#print axioms squarefreeCounts
