import Std

namespace BankCredit121

-- A tail flip permits the same reserved target weight to fund more
-- source units at the next (higher) suffix rank.
theorem revalue (credit oldW newW gain reserved : Rat)
    (hc : 0 ≤ credit) (hflip : gain * newW ≤ oldW)
    (hbank : credit * oldW ≤ reserved) :
    (credit * gain) * newW ≤ reserved := by
  calc
    (credit * gain) * newW = credit * (gain * newW) := Rat.mul_assoc ..
    _ ≤ credit * oldW := Rat.mul_le_mul_of_nonneg_left hflip hc
    _ ≤ reserved := hbank

-- Coarsening groups reserves only from classes whose reward is now equal.
theorem merge (a b w A B : Rat) (ha : a*w ≤ A) (hb : b*w ≤ B) :
    (a+b)*w ≤ A+B := by
  rw [Rat.add_mul]
  exact Rat.le_trans (Rat.add_le_add_right.mpr ha) (Rat.add_le_add_left.mpr hb)

-- Conservative integer credit rounding and saturation.
theorem floorGain (a g d cap : Nat) : min cap (a*g/d)*d ≤ a*g := by
  exact Nat.le_trans (Nat.mul_le_mul_right d (Nat.min_le_right ..)) (Nat.div_mul_le_self ..)

theorem saturatingAdd (cap a b : Nat) : min cap (a+b) ≤ a+b := Nat.min_le_right ..

-- At the i-th record B, at most i-1 original highs have disappeared.
-- The target's i-th original high has shifted by at most 2*t.
-- Dyck admissibility separately bounds the current first high.
theorem recordBCount (M t i p h : Nat)
    (hpos : h ≤ p + 2*t) (hrecord : i ≤ t+1)
    (hdyck : h ≤ M+t+1) :
    max (M+i-1) (2*M+1-p) ≤ 2*(M+t)+1-h := by omega

theorem firstFlipBlock (M d pos : Nat) (h : d ≤ pos) :
    M + 2*(d/2) ≤ M + 2*(pos/2) := by omega

def rootGainOK (m g d : Nat) : Prop := g*g*(m+4) ≤ 2*m*d*d
instance (m g d : Nat) : Decidable (rootGainOK m g d) := by unfold rootGainOK; infer_instance

theorem seed11Gain : rootGainOK 11 1211060 1000000 := by decide
theorem seed25Gain : rootGainOK 25 1313064 1000000 := by decide

#print axioms revalue
#print axioms merge
#print axioms floorGain
#print axioms saturatingAdd
#print axioms recordBCount
#print axioms firstFlipBlock
#print axioms seed11Gain
#print axioms seed25Gain
end BankCredit121
