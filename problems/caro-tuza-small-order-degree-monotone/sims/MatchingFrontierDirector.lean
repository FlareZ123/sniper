import Std
set_option warningAsError true

namespace MatchingFrontierDirector
def twiceMin (r q s : Int) : Int := s * (2*q - 2*r + 3*s + 1)

theorem largeShift (r q s : Int) (hq : q >= r-5) (hs : s >= 3) :
    twiceMin r q s >= 0 := by
  unfold twiceMin
  exact Int.mul_nonneg (by omega) (by omega)

theorem fourShift (r q s : Int) (hq : q >= r-6) (hs : s >= 4) :
    twiceMin r q s >= 0 := by
  unfold twiceMin
  exact Int.mul_nonneg (by omega) (by omega)

theorem wrapSlope (r s : Int) (hs : s <= r) : 2*(r+1-s)-1 >= 1 := by omega

theorem threeAtWrap (r t : Int) (hr : r >= 6) (ht : t >= r-2) (ht' : t < r) :
    -3 + (t+3-r)*(2*r-5) >= 0 := by
  have h : t+3-r = 1 ∨ t+3-r = 2 := by omega
  rcases h with h | h <;> rw [h] <;> omega

def deltaTwo (r q t : Int) : Int :=
  if t <= r-2 then 2*q-2*r+7+4*(r-2-t)
  else 2*q-2*r+7+(2*r-3)*(t+2-r)

theorem twoAfter (r q t : Int) (hr : r >= 5) (ht : t < r)
    (hq : q >= r-6) (hfront : q = r-6 -> t >= r-1)
    (hcritical : ¬ (q = r-5 ∧ t = r-2)) : deltaTwo r q t + 1 >= 0 := by
  unfold deltaTwo
  split
  next h => omega
  next h =>
    have he : t+2-r = 1 := by omega
    rw [he]
    omega

theorem twoCritical (r : Int) : deltaTwo r (r-5) (r-2) + 1 = -2 := by
  unfold deltaTwo
  split <;> omega

theorem twoWitness (r : Int) : deltaTwo r (r-6) (r-2) + 1 + 2 = -2 := by
  unfold deltaTwo
  split <;> omega

theorem fewerPartsConstant : 2 * 13 * 13 > (18 : Nat) * 18 := by decide

#print axioms largeShift
#print axioms fourShift
#print axioms wrapSlope
#print axioms threeAtWrap
#print axioms twoAfter
#print axioms twoCritical
#print axioms twoWitness
#print axioms fewerPartsConstant
end MatchingFrontierDirector
