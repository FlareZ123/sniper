import Std
namespace CactusCore46

/-- Integer-cleared accounting for a bipartite pruning process: each removed
low vertex has lost at least g high neighbors, and all charged edges are
counted by the budget for high vertices removed while the lows were alive. -/
theorem pruning_bound (removedLow removedHigh g R d charged : Nat)
    (hl : g*removedLow ≤ charged) (hh : charged ≤ R*d*removedHigh) :
    g*removedLow ≤ R*d*removedHigh := Nat.le_trans hl hh

/-- A fixed heavy threshold gives enough reduced neighbors to saturate all
heavy clusters by a greedy matching; here the used low clusters are fewer
than the heavy clusters. This verifies the available-neighbor inequality. -/
theorem greedy_available (degree heavy used : Nat)
    (hd : heavy ≤ degree) (hu : used < heavy) : 0 < degree-used := by omega

/-- Three distinct reduced components, each with a large high-side cluster
mass, cannot coexist in a high core of size at most twice that mass. -/
theorem at_most_two (s a b c D : Nat) (hs : a+b+c ≤ s)
    (ha : D ≤ a) (hb : D ≤ b) (hc : D ≤ c) (h : s < 3*D) : False := by omega

/-- Exact codegree retention when the low vertex has only a small number of
neighbors outside the retained high set. -/
theorem retained_common (d outside inside : Nat) (h : d ≤ outside+inside) :
    d-outside ≤ inside := by omega

#print axioms pruning_bound
#print axioms greedy_available
#print axioms at_most_two
#print axioms retained_common
end CactusCore46
