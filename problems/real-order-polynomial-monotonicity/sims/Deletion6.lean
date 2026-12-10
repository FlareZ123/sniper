import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

def c2 (n : Nat) := n*(n-1)/2
def c3 (n : Nat) := n*(n-1)*(n-2)/6
def rng (t : Nat) := (List.range t).map (fun i => i+1)
def minP (t : Nat) := ((rng t).map (fun j => (j*c3 (j+2)-(j-1)*c3 (j+1))*(t-j+1)^3)).sum
def minQ (t : Nat) := t*((rng t).map (fun j => c2 (j+1)*(t-j+1)^3)).sum
def leafCount (t : Nat) (withLeaf : Bool) := ((rng t).map (fun j => (((rng t).filter (fun k => j<=k)).map (fun k => c3 (j+2)*(k-j+1)*(t-j+1)*(t-k+1)^2*(if withLeaf then k else 1))).sum)).sum

theorem min_counts : (minP 14,minQ 14,minP 15,minQ 15) = (902292,1592696,1409436,2487780) := by decide
theorem min_fail : minP 14 * minQ 15 < minP 15 * minQ 14 := by decide
theorem leaf_counts : (leafCount 19 true, 19*leafCount 19 false,leafCount 20 true,20*leafCount 20 false) = (357736940,561697950,565576440,888030000) := by decide
theorem leaf_fail : leafCount 19 true * (20*leafCount 20 false) < leafCount 20 true * (19*leafCount 19 false) := by decide
#print axioms min_counts
#print axioms min_fail
#print axioms leaf_counts
#print axioms leaf_fail
