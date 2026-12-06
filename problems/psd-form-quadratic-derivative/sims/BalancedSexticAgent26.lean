import Lean

/- Arithmetic core for the sharp balanced-split weighted-Hessian identity.
   The polynomial/real-analytic proof is in the accompanying manuscript. -/

theorem evenSplit (d : Int) :
    8 * (2*d) * (2*d-1) = (32*d-16)*d := by grind

theorem oddSplit (d : Int) :
    8 * (2*d-1) * (2*d-2) = (32*d-16)*(d-1) := by grind

theorem evenPair (d : Int) :
    (32*d-16)*(2*d*(2*d-1)-2*d*d) + (16-2*d)* (2*d*(2*d-1))
      = 14*d*(2*d*(2*d-1)) := by grind

theorem oddPair (d : Int) :
    (32*d-16)*((2*d-1)*(2*d-2)-2*d*(d-1)) + (16-2*d)*((2*d-1)*(2*d-2))
      = 14*d*((2*d-1)*(2*d-2)) := by grind

theorem pureCoefficient (d : Int) : (32*d-16)+(16-2*d)=30*d := by omega

theorem pairMissing (k l : Int) :
    (k+l)*(k+l-1) - (k*(k-1)+l*(l-1)) = 2*k*l := by grind

theorem tripleMissing (k l : Int) :
    (k+l)*(k+l-1)*(k+l-2) - (k*(k-1)*(k-2)+l*(l-1)*(l-2))
      = 3*k*l*(k+l-2) := by grind

theorem tripleCoefficient (d : Int) : (30*d)-24*d = 6*d := by omega

-- Integer numerator of the optimum on adjacent-support extreme rays.
def lapNumerator (M s : Int) : Int := 30*s*(s+1)-28*M*s+6*M*(M-1)

theorem ratioEven (d : Int) :
    lapNumerator (2*d-1) (d-1) = (16-2*d)*(d-1) := by simp [lapNumerator]; grind

theorem ratioOdd (d : Int) :
    lapNumerator (2*d-2) (d-2) = (16-2*d)*(d-1) := by simp [lapNumerator]; grind

theorem ratioDifference (M j : Int) :
    lapNumerator M (M-j-1) * j*(j-1) - lapNumerator M (M-j) * j*(j+1)
       = 16*M*j*(-M+2*j-1) := by simp [lapNumerator]; grind

-- Exact coefficients for all possible affine spans of a permitted monomial.
def hyperplaneCount (r : Nat) : Nat := 2^(4-r)-1

theorem characterCoefficients :
    (2*hyperplaneCount 0, 2*hyperplaneCount 1, 2*hyperplaneCount 2,
     2*hyperplaneCount 3, 2*hyperplaneCount 4) = (30,14,6,2,0) := by decide

#print axioms evenSplit
#print axioms oddSplit
#print axioms evenPair
#print axioms oddPair
#print axioms pureCoefficient
#print axioms pairMissing
#print axioms tripleMissing
#print axioms tripleCoefficient
#print axioms ratioEven
#print axioms ratioOdd
#print axioms ratioDifference
#print axioms characterCoefficients
