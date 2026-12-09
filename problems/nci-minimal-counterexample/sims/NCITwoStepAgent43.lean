import Std

namespace NCITwoStepAgent43

-- The three local integer polynomials/costs in the two-pencil proof.
def q (j : Int) : Int := -8 + 8*j - j*(j-1)
def r (j : Int) : Int := 6*j - j*(j-1)
def collide (j : Int) : Int := if 2 <= j then 1 else 0
def hit (j : Int) : Int := if 1 <= j then 1 else 0

theorem ordinaryBound : ∀ j : Fin 55, q (Int.ofNat j.val) <= 12 * collide (Int.ofNat j.val) := by decide

theorem pencilBound : ∀ j : Fin 55, r (Int.ofNat j.val) <= 12 * hit (Int.ofNat j.val) := by decide

theorem commonBound : ∀ j : Fin 53,
    0 < -4 + 4*(Int.ofNat j.val) + (12*hit (Int.ofNat j.val) - q (Int.ofNat j.val)) := by decide

-- Summing the local bounds over a projective plane of order 53:
-- 2863 lines, 54 lines through a point, 106 distinct one-point-pencil
-- lines other than the common line; t=148, ordered pairs t*(t-1).
theorem twoStepCost (j0 : Fin 53) (R : Int)
    (h : 12*R >= -8*(2863-106) + 8*54*148 - 2*2*(148-Int.ofNat j0.val)
      -148*147 + (12*hit (Int.ofNat j0.val) - q (Int.ofNat j0.val))) :
    R >= 11*148+1 := by
  have h0 := commonBound j0
  omega

theorem explicitOrder : 2863 + (51+1)*2863+2 = 151741 := by decide
theorem existentialGeneralOrder : 2809 + (49+1)*2862+2 = 145911 := by decide
theorem existentialLinearOrder : 2863 + (28+1)*2863+2 = 85892 := by decide

#print axioms ordinaryBound
#print axioms pencilBound
#print axioms commonBound
#print axioms twoStepCost
#print axioms explicitOrder
#print axioms existentialGeneralOrder
#print axioms existentialLinearOrder
end NCITwoStepAgent43
