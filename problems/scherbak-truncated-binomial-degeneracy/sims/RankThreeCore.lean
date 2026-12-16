import Lean

/-! Scalar arithmetic behind the Scherbak rank-three real-root theorem.
    Analytic moment inequalities and the full modular census are separate.
    Every declaration below is kernel-checked, no external axioms. -/
namespace ScherbakRankThree18

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The exact two-step relation at a neighboring equality of normalized
-- truncated binomial moments. Expressed without division.
def recErr (d m y prev cur : Int) : Int := (d-m)*cur - 1 - m*y*prev

theorem twoStepIdentity (d b y h u v : Int) :
    (d-b-1)*(d-b-2)*(v-h) -
      (2*(d-b-1)+(b+2)*y)*(y+1)*h =
    (d-b-1)*recErr d (b+2) y u v + (b+2)*y*recErr d (b+1) y h u -
      (d-b-1+(b+2)*y)*recErr d b y h h := by
  unfold recErr
  grind

-- Both sides of the bound are cleared of positive denominators.
theorem tailRatioBound (b h : Int) :
    3*h*(b+4) - 2*(b+2)*(h-2) - h*(b+8) = 4*(b+2) := by
  grind

theorem lowerProduct (h : Int) :
    (h-1)*(h+1)*(h+2)-h^3 = 2*h^2-h-2 := by grind

-- The rational factors in the exponential comparison induction.
theorem ratioFactorOne (k : Int) (hk : k ≥ 2) :
    15*(k+5)*(k+2) ≥ 14*(k+3)*(k+4) := by
  have h : (k-2)*(k+9) ≥ 0 := Int.mul_nonneg (by omega) (by omega)
  grind

theorem ratioFactorTwo (k : Int) (hk : k ≥ 2) :
    18*(k+2) ≥ 8*(2*k+5) := by omega

theorem ratioFactorThree (k : Int) (hk : k ≥ 2) :
    10*(3*k+1) ≥ 7*(3*k+4) := by omega

theorem baseTailRatio : (12:Nat)*3^7*125 > 8*5040*7*8 := by decide

theorem inductionRatio : (5:Nat)*14*8*7 > 2*15*9*10 := by decide

-- Barycentric order-two divided-difference multiplication rule, with
-- cleared denominator. The signs match the ordered nodes a<b<c.
def firstNum (_a _b ha hb : Int) : Int := hb-ha
def secondNum (a b c ha hb hc : Int) : Int :=
    (b-a)*hc - (c-a)*hb + (c-b)*ha

theorem ddMultiplyTwo (a b c ha hb hc : Int) :
    secondNum a b c (a*ha) (b*hb) (c*hc) =
      c * secondNum a b c ha hb hc + (c-a)*(c-b)*firstNum a b ha hb := by
  unfold secondNum firstNum
  grind

theorem ddMultiplyOne (a b ha hb : Int) :
    b*hb-a*ha = b*(hb-ha)+(b-a)*ha := by grind

#print axioms twoStepIdentity
#print axioms tailRatioBound
#print axioms lowerProduct
#print axioms ratioFactorOne
#print axioms ratioFactorTwo
#print axioms ratioFactorThree
#print axioms baseTailRatio
#print axioms inductionRatio
#print axioms ddMultiplyTwo
#print axioms ddMultiplyOne
end ScherbakRankThree18
