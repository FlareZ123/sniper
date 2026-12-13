import Std

theorem negDescent (a b : Int) (h : Not (a = b)) : (b < a) <-> Not (-b < -a) := by omega
theorem firstDescent (a : Int) (h : Not (a = 0)) : (a < 0) <-> Not (-a < 0) := by omega
theorem gapStrict (a b : Nat) (h : a <= b) : (a < b) <-> (0 < b-a) := by omega
theorem gapTelescopes (a b c k : Nat) (hab : a <= b) (hbc : b <= c) (hck : c <= k) :
  a + (b-a) + (c-b) + (k-c) = k := by omega
theorem gapReconstruct (a b c d : Nat) :
  (a+b)-a = b /\ (a+b+c)-(a+b) = c /\ (a+b+c+d)-(a+b+c) = d := by omega
theorem suffixExponent (x y z a b c : Int) : x*a + y*(a+b) + z*(a+b+c) = a*(x+y+z)+b*(y+z)+c*z := by grind
theorem inverseFactor (y z : Rat) (h : y*z = 1) : 1-z = -z*(1-y) := by grind

#print axioms negDescent
#print axioms firstDescent
#print axioms gapStrict
#print axioms gapTelescopes
#print axioms gapReconstruct
#print axioms suffixExponent
#print axioms inverseFactor
