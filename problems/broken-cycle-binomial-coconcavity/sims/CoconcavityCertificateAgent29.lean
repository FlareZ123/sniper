import Lean

/- Integer certificate only: graph counting, continuity, exponential tilting,
   Chebyshev and unimodality are proved in the companion manuscript. -/
def a : Int := 18012578
def b : Int := 19141509
def c : Int := 54397341
def d : Int := 19719353

def Cleft : Int := a*12^3-b*12^2*5-c*12*5^2-d*5^3
def Cright : Int := a*5^3-b*5^2*2-c*5*2^2-d*2^3
def derivativeNumer : Int := 3*a*12^2-125*b-25*c
def Bhi32 : Int := 2^5+7*5*2^4+20*5^2*2^3+29*5^3*2^2+21*5^4*2+6*5^5

theorem cLeft : Cleft < 0 := by decide
theorem cRight : 0 < Cright := by decide
theorem derivativePositive : 0 < derivativeNumer := by decide
theorem gapLower : 2000*12*21*49*derivativeNumer*32 > 3125*105^5*Bhi32 := by decide

/- Coefficient identity 105^5*B-84*(43+62*z)^5=-21*(z-1)^2*C. -/
def orig : List Int := [1,7,20,29,21,6]
def choose5 : List Int := [1,5,10,10,5,1]
def left : List Int := (List.range 6).map fun i => 105^5*orig[i]! - 84*choose5[i]!*43^(5-i)*62^i
def cs : List Int := [-19719353,-54397341,-19141509,18012578]
def cCoeff (i : Int) : Int := if 0 <= i then cs[i.toNat]?.getD 0 else 0
def right : List Int := (List.range 6).map fun (i : Nat) => -21*(cCoeff (Int.ofNat i)-2*cCoeff (Int.ofNat i-1)+cCoeff (Int.ofNat i-2))
theorem polynomialIdentity : left = right := by decide

#print axioms cLeft
#print axioms cRight
#print axioms derivativePositive
#print axioms gapLower
#print axioms polynomialIdentity
