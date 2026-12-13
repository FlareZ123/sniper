import Std

namespace HypercubeParity52

-- All rational scalar inequalities below are separate from the
-- analytic Harper, Walsh spectrum, and graph reductions.
theorem localLoss (d a : Rat) (ha : 0 <= a) (ha1 : a = 0 \/ 1 <= a) :
    d*(d-1)/2-d-((d-a)*(d-a-1)/2-(d-a)) <= (d-2)*a := by
  rcases ha1 with h | h
  . subst a; grind
  . have h2 := Rat.mul_nonneg ha (show 0 <= a-1 by grind)
    grind

theorem spectralRearrange (d m M r : Rat)
    (h : m*(d*(d-1)/2-d)-(d-2)*r <=
      d*(d-1)/2*m-2*(d-1)*m*(1-m/M)) :
    m*((d-2)-2*(d-1)*(m/M)) <= (d-2)*r := by grind

theorem evenCentralBase : 2*128 <= 8*35 := by decide

theorem oddCentralBase : 3*65536 <= 16*12870 := by decide

theorem evenCentralStep (d : Rat) : 2*d <= 2*(d+1) := by grind

theorem oddCentralStep (d : Rat) : 3*(d-1) <= 3*d := by grind

-- Cleared denominator version of 2 M / d > M/(d-1)+d-2.
theorem evenBoundary (d M : Rat) (hd : 2 < d) (h : d*(d-1) < M) :
    d*M+(d-2)*d*(d-1) < 2*M*(d-1) := by
  have hh := Rat.mul_pos (show 0 < d-2 by grind) (show 0 < M-d*(d-1) by grind)
  grind

theorem evenBracket (d x : Rat) (hd : 16 <= d) (hx : x >= 2) :
    2*(d-1)*x >= 4*(d-1) := by
  have h := Rat.mul_nonneg (show 0 <= 2*(d-1) by grind) (show 0 <= x-2 by grind)
  grind

theorem twoHole (d h m : Rat) (hd : 16 <= d) (hh : (d+2)/2 <= h)
    (hm : m <= d-2) : h*(h-3)/2 > m-1 := by
  have ha := Rat.mul_nonneg (show 0 <= h-(d+2)/2 by grind) (show 0 <= h+(d+2)/2-3 by grind)
  have hb := Rat.mul_pos (show 0 < d-2 by grind) (show 0 < d-8 by grind)
  grind

theorem ratioEven (d : Rat) (hd : 16 <= d) : 2*(d-1) <= (15/7)*(d-2) := by grind

theorem ratioOdd (d : Rat) (hd : 17 <= d) : 2*(d-1) <= (32/15)*(d-2) := by grind

theorem evenError : (15/7 : Rat)*(4/25)*2 < 1 := by grind

theorem oddError : (32/15 : Rat)*(17*17*17*17)/(4*65536) < 1 := by grind

theorem powerRatio : (17/16 : Rat)*(17/16)*(17/16)*(17/16) < 2 := by grind

theorem integralSnap (m r : Nat) (h : m < r+1) : m <= r := by omega

theorem pureVolume (d M t r p s u : Int)
    (h1 : M = (d-1)*t+r) (h2 : t=2*p+s)
    (h3 : M = (2*d-2)*p+d*s+u) : r = s+u := by
  rw [h2] at h1
  grind

theorem charCongruence (d B S H : Int)
    (h : 2*(d-3)*B+(d-2)*S+H=0) :
    S+H = -(d-3)*(2*B+S) := by grind

theorem oddFamilyArithmetic (q j : Nat) (hq : 127 <= q) (hj : j=1 \/ j=3) :
    32+j*q < 5*q-2 := by
  rcases hj with h|h <;> subst j <;> omega

set_option exponentiation.threshold 2048 in
set_option maxRecDepth 8192 in
theorem family7 : (2^635 : Nat) % 635 = 413 := by decide

#print axioms localLoss
#print axioms spectralRearrange
#print axioms evenCentralBase
#print axioms oddCentralBase
#print axioms evenCentralStep
#print axioms oddCentralStep
#print axioms evenBoundary
#print axioms evenBracket
#print axioms twoHole
#print axioms ratioEven
#print axioms ratioOdd
#print axioms evenError
#print axioms oddError
#print axioms powerRatio
#print axioms integralSnap
#print axioms pureVolume
#print axioms charCongruence
#print axioms oddFamilyArithmetic
#print axioms family7
end HypercubeParity52
