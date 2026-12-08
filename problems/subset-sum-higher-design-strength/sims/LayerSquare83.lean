import Std
namespace LayerSquare83

def Q (p a r : Int) : Int := (2*p-1)*r*(r+1)-2*(p-1)*a*(r+1)+p*a*(a-p)

def K2 (p a r : Int) : Int := p*a*(p-a)-2*a*(r+1)+r*(r+1)

-- Identities underlying the nonvanishing of the integer numerator.
theorem residueIdentity (p a r : Int) :
    Q p a r = (r+1)*(2*a-r)+p*(2*r*(r+1)-2*a*(r+1)+a*(a-p)) := by
  unfold Q; grind

theorem endpointFactor (p a : Int) : Q p a (p-1)=p*(p-1-a)*(2*p-1-a) := by
  unfold Q; grind

theorem twiceFactor (p a : Int) : Q p a (2*a)=p*a*(5*a-p+2) := by
  unfold Q; grind

theorem twiceWrapFactor (p b : Int) :
    Q p (p-b) (p-2*b)=p*(5*b*b-3*b*p-4*b+p+1) := by
  unfold Q; grind

theorem oddTwiceFactor (p a : Int) (hp : p%2=1) (ha : a%2=0) :
    p ≠ 5*a+2 := by omega

theorem twiceWrapNonzero (p b : Int) (hb : 1 ≤ b) (hp : 2*b ≤ p) :
    5*b*b-4*b+1 < (3*b-1)*p := by
  have h1 : 0 ≤ 3*b-1 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left hp h1
  have h3 := Int.mul_le_mul_of_nonneg_left hb (show 0 ≤ b by omega)
  grind

-- The exact a=2 equations (after multiplying the contrast by two).
theorem aTwoPlus (p r : Int) :
    2*p*p-2*p*r*r+2*p*r+3*r*r-4*r-10 =
      (3-2*(r*r-r-p))*p + 3*(r*r-r-p)-r-10 := by grind

theorem aTwoMinus (p r : Int) :
    2*p*p-2*p*r*r+2*p*r+3*r*r-6*r-6 =
      (3-2*(r*r-r-p))*p + 3*(r*r-r-p)-3*r-6 := by grind

theorem aTwoUpper (p d : Int) (hp : 7 ≤ p) (hd : 2 ≤ d) :
    3*d < (2*d-3)*p := by
  have h := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ 2*d-3 by omega)
  grind

theorem aTwoPlusExceptional (r : Int) (hr : 4 ≤ r) (h : r*r-2*r-8=0) : r=4 := by
  by_cases hn : r=4
  · exact hn
  · have hr5 : 5 ≤ r := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hr5 (show 0 ≤ r by omega)
    omega

-- Exact a=3 equations, with D=2(r²−2r)−3p.
theorem aThreePlus (p r : Int) :
    let D := 2*(r*r-2*r)-3*p
    2*(-6*p*p*p+4*p*p*r*r-8*p*p*r+21*p*p-12*p*r*r+30*p*r+11*r*r-34*r-54) =
      D*(4*p*p-12*p+11)+6*p*p+12*p*r+33*p-24*r-108 := by grind

theorem aThreeMinus (p r : Int) :
    let D := 2*(r*r-2*r)-3*p
    2*(-6*p*p*p+4*p*p*r*r-8*p*p*r+21*p*p-12*p*r*r+30*p*r-6*p+11*r*r-40*r-42) =
      D*(4*p*p-12*p+11)+6*p*p+12*p*r+21*p-36*r-84 := by grind

theorem oddD (p r : Int) (hp : p%2=1) : (2*(r*r-2*r)-3*p)%2=1 := by omega

theorem noOddBetween (D : Int) (h1 : -3 < D) (h2 : D < -1) (h3 : D%2=1) : False := by omega

-- Positive coefficients of the residue-class weight, apart from the final zero.
theorem separatedWeights (k h l eps : Int) (he : eps=1 ∨ eps= -1)
    (hl : h+2 ≤ l) : k-h+1 > k-l+1+eps := by omega

#print axioms residueIdentity
#print axioms endpointFactor
#print axioms twiceFactor
#print axioms twiceWrapFactor
#print axioms oddTwiceFactor
#print axioms twiceWrapNonzero
#print axioms aTwoPlus
#print axioms aTwoMinus
#print axioms aTwoUpper
#print axioms aTwoPlusExceptional
#print axioms aThreePlus
#print axioms aThreeMinus
#print axioms oddD
#print axioms noOddBetween
#print axioms separatedWeights
end LayerSquare83
