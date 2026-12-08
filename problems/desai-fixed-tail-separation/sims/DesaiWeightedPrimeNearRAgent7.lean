import Lean

/- Exact scalar arithmetic in the weighted-prime near-r theorem. -/
namespace DesaiWeightedPrimeNearRAgent7

theorem coreMargin (r L e : Int) (hr : 4 ≤ r) (he : 2 ≤ e) :
    (r-2)*(L+e+r) > (r-2)*L+e+2*r-3 := by
  have hp := Int.mul_pos (by omega : 0 < r-3) (by omega : 0 < e+r-1)
  grind

theorem ratioMargin (r L e : Int) (he : 1 ≤ e) :
    (r-2)*(2*L+4) ≤ 2*((r-2)*L+e+2*r-5) := by grind

theorem oddExceptionMargin (r : Int) (hr : 5 ≤ r) :
    8 < (r-2)*(r-2) := by
  have hp := Int.mul_nonneg (by omega : 0 ≤ r-5) (by omega : 0 ≤ r+1)
  grind

theorem gridTransfer (a b c d l : Nat) (h : a*b=c*d)
    (hb : b ∣ l) : c ∣ a*l := by
  obtain ⟨k,hk⟩ := hb
  refine ⟨d*k, ?_⟩
  rw [hk, ← Nat.mul_assoc, h, Nat.mul_assoc]

theorem centralNegative (x y : Rat) (hx : 0 < x) (h : y ≤ x) :
    -2*x+y < 0 := by grind

#print axioms coreMargin
#print axioms ratioMargin
#print axioms oddExceptionMargin
#print axioms gridTransfer
#print axioms centralNegative
end DesaiWeightedPrimeNearRAgent7

namespace DesaiWeightedPrimeNearRAgent7

theorem degreeFour : (4 : Rat)*(237/1000)+(237/1000)^2 > 1 := by grind

theorem degreeFive : (5 : Rat)*(97/500)+(97/500)^2 > 1+1/(4^5) := by grind

theorem degreeSixPlus : (101 : Rat)/100 > 1+1/(5^6) := by grind

theorem heightGap : (199 : Rat)/200 < 998/1000 := by grind

#print axioms degreeFour
#print axioms degreeFive
#print axioms degreeSixPlus
#print axioms heightGap
end DesaiWeightedPrimeNearRAgent7
