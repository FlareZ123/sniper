import LoopyConverse5Core
namespace LoopyConverse5
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem largeFactorSplit : ([0,1] : List Nat).all largeFactorCheck = true := by decide
theorem largeValues0 : (largeComps 0).map (largeFactorValue 0) = [1916490,1897220,1938000] := by decide
theorem largeValues1 : (largeComps 1).map (largeFactorValue 1) = [1905320,1940940,1905450] := by decide
#print axioms largeFactorSplit
#print axioms largeValues0
#print axioms largeValues1
end LoopyConverse5
