import Std
namespace ChuWeightedEntropy68

theorem momentConstants : 10304 * 256 <= 2^22 := by decide
theorem markovConstant : 2576 * 128 < 2^22 := by decide
theorem firstMomentBudget : 160 * 4 + 4 = 644 := by decide
theorem secondMomentBudget : 160 * 8 + 8 = 1288 := by decide
theorem ratioBound : 125 * 10 <= 147 * 9 := by decide
theorem marginBound : 125 - 1 > 120 := by decide
theorem separatedPrefix (Msmall Mlarge t : Nat)
    (h : 40*Msmall <= Mlarge) (ht : t < 40*Msmall) :
    t / Mlarge = 0 := by
  apply Nat.div_eq_of_lt
  omega
theorem largeOrUnrestricted (Msmall Mlarge t : Nat)
    (h : 40*Msmall <= Mlarge) :
    t / Mlarge = 0 ∨ 40*Msmall <= t := by
  by_cases ht : t < 40*Msmall
  · exact Or.inl (separatedPrefix Msmall Mlarge t h ht)
  · exact Or.inr (by omega)
theorem sumBudget (M l r : Nat) (hm : 11 <= M) (hl : 4*l <= M) (hr : 4*r <= M) :
    5+l+r < M := by omega
theorem earlyFringeAllowed (B N s x : Nat) (hN : 5*B <= N) (hs : s < 4*B) (hx : x <= s) :
    x < N-B+1 := by omega
theorem middleReflection (B N s x : Nat) (hs : s <= N) (hx : B <= x) (hx' : x <= s-B) :
    x <= N-B ∧ B <= s-x ∧ s-x <= N-B := by omega
theorem tripleCostNumerator : 3*2400+2*120 = 2*3720 := by decide
theorem totalCostConstant : 3720 <= 4000 := by decide

#print axioms momentConstants
#print axioms markovConstant
#print axioms firstMomentBudget
#print axioms secondMomentBudget
#print axioms ratioBound
#print axioms marginBound
#print axioms separatedPrefix
#print axioms largeOrUnrestricted
#print axioms sumBudget
#print axioms earlyFringeAllowed
#print axioms middleReflection
#print axioms tripleCostNumerator
#print axioms totalCostConstant
end ChuWeightedEntropy68
