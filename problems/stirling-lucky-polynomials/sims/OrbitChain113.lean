import Std
namespace OrbitChain113

-- A long even occurrence can obstruct only one disjoint pair.
theorem chargeLong (R J E S : Nat) (he : E <= J) (hs : S+E=R) : R-J <= S := by omega

-- Positive-positive and root-positive adjacent gaps charge distinct positive labels.
theorem rootAdjacentBudget (A A0 x y z b R : Nat)
    (hA : A=x+y+z) (ha : A0<=A) (hb : y+z<=b) (hr : x<=2*R) :
    (A0-b+1)/2 <= R := by omega

theorem e18_lowerEndpoint : 192^16 * 4^11 <= 25^16 * 3^11 * (2:Nat)^54 := by decide
theorem e18_projection : 38^64 <= (7*(2:Nat)^15)^19 := by decide
theorem e18_smallCarry : 12*129^2 <= (2:Nat)^18 := by decide
theorem e18_cluster : 36*126 <= 512*10 := by decide
theorem e18_endRatio : 36*126 <= 512*10 := by decide
-- The exact constant 8/5 dominates 2 sqrt(2)/(exp(1) log 2), using
-- sqrt(2)<10/7, exp(1)>19/7, log(2)>=2/3 (hence 30/19<8/5).
theorem chainConstant : 30*5 <= 8*19 := by decide
#print axioms chargeLong
#print axioms rootAdjacentBudget
#print axioms e18_lowerEndpoint
#print axioms e18_projection
#print axioms e18_smallCarry
#print axioms e18_cluster
#print axioms e18_endRatio
#print axioms chainConstant
end OrbitChain113
