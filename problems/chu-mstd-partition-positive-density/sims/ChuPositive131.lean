import Std

def L : List Nat := [0,1,2,4]
def R : List Nat := [0,1,3]
def trunc (a b : List Nat) : Nat := ((a.flatMap fun i => b.map (i+·)).filter (· ≤ 6)).eraseDups.length

theorem leftFull : trunc L L = 7 := by decide
theorem rightMissing : trunc R R = 6 := by decide
theorem crossMissing : trunc L R = 6 := by decide
theorem positiveFringe : trunc L L + trunc R R > 2 * trunc L R := by decide
#print axioms positiveFringe

theorem pathMatching (v : Nat) (hv : 0 < v) : v-1 ≤ 2*(v/2) := by omega
#print axioms pathMatching

theorem bridgePairs (B s : Nat) (hB : 8 ≤ B) (_h1 : B ≤ s) (h2 : 2*s ≤ 3*B) : B/4-1 ≤ (2*B-1-s)/2 := by omega
#print axioms bridgePairs
