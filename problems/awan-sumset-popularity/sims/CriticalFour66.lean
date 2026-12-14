import Std

/-! Kernel arithmetic checks for the four-row catalog and simplex bounds.
The analytic critical-frequency theorem and the finite prime/residue sums are
separate dependencies; see the manuscript and executable checker. -/
namespace CriticalFour66

def B (a : Nat) : Nat := (a+1)*(a+2)*(a+3)/6

theorem fourPairs :
    B 33759 + B 60499 = 43322844421220 ∧
    B 47681 + B 53310 = 43322844421220 ∧
    B 17422 + B 63382 = 43322844421220 ∧
    B 15789 + B 63494 = 43322844421220 := by decide

theorem triplePairs1 :
    B 29807 + B 59407 = 39361240064640 ∧
    B 34795 + B 57891 = 39361240064640 ∧
    B 39317 + B 55973 = 39361240064640 := by decide

theorem triplePairs2 :
    B 746 + B 68048 = 52521088094199 ∧
    B 48666 + B 58464 = 52521088094199 ∧
    B 50786 + B 56888 = 52521088094199 := by decide

theorem triplePairs3 :
    B 10163 + B 19325 = 1378265355236 ∧
    B 10707 + B 19165 = 1378265355236 ∧
    B 12729 + B 18375 = 1378265355236 := by decide

theorem brackets :
    B 63817 < 43322844421220 ∧ 43322844421220 < B 63818 ∧
    B 61810 < 39361240064640 ∧ 39361240064640 < B 61811 ∧
    B 68048 < 52521088094199 ∧ 52521088094199 < B 68049 ∧
    B 20220 < 1378265355236 ∧ 1378265355236 < B 20221 := by decide

theorem integralRounded :
    547 * 60397977600 < 2 * 16521283395840 ∧
    64 * 60397977600 < 5 * 773583667200 ∧
    385 * 12079595520 < 4651623097728 ∧
    179 * 12079595520 < 10 * 216550268928 := by decide

theorem margins :
    2197 * 1000 < 5863 * 375 ∧ 9000 < 9275 := by decide

#print axioms fourPairs
#print axioms triplePairs1
#print axioms triplePairs2
#print axioms triplePairs3
#print axioms brackets
#print axioms integralRounded
#print axioms margins

end CriticalFour66
