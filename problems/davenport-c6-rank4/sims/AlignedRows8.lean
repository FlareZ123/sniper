import Std

/-! Finite binary-code and line-capacity bridges for the aligned-double-row census.
The large C++ Gaussian/DFS enumeration is not asserted to be kernel checked. -/
namespace AlignedRows8

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def types : List Nat := (List.range 12).map (· + 4)
def bits (m : Nat) : List Nat := types.filter (fun g => m.testBit (g-4))
def xorSum (L : List Nat) : Nat := L.foldl (· ^^^ ·) 0
def syndrome (m : Nat) : Nat := xorSum (bits m)
def masks : List Nat := (List.range 4096).filter (fun m => syndrome m == 0)
def profile (m : Nat) : List Nat := (List.range 6).map fun i =>
  2 - (if m.testBit (2*i) then 1 else 0) - (if m.testBit (2*i+1) then 1 else 0)
def profileSet : List (List Nat) := (masks.map profile).eraseDups

def tripleList : List (Nat × Nat × Nat) := types.flatMap fun i =>
  types.flatMap fun j => (types.filter fun k => i < j && j < k).map fun k => (i,j,k)
def good (t : Nat × Nat × Nat) : Bool :=
  let (i,j,k) := t
  (i/4 == j/4 && j/4 == k/4) || (i ^^^ j ^^^ k) == 0
def goodTriples := tripleList.filter good

def parity (n : Nat) : Bool := ((List.range 4).filter (n.testBit ·)).length % 2 == 1
def support (h : Nat) : List Nat := types.filter fun t => parity (h &&& t)
def inTriple (t : Nat × Nat × Nat) (i : Nat) : Bool :=
  i == t.1 || i == t.2.1 || i == t.2.2

theorem binary_kernel_size : masks.length = 256 := by decide

theorem aligned_profile_count : profileSet.length = 76 := by decide

theorem profile_sign_pair_count :
    ((profileSet.map fun c => min c (c.map (2-·))).eraseDups).length = 38 := by decide

theorem good_triples_count : goodTriples.length = 28 := by decide

theorem good_triples_avoiding_type :
    types.all (fun g => ((goodTriples.filter fun t => !(inTriple t g)).length == 21)) = true := by decide

theorem dual_weight : ((List.range 15).map (fun h => (support (h+1)).length)).all
    (fun n => n == 6 || n == 8) = true := by decide

-- Original word support has weight w; duplicating g adds one exactly when g is in support.
-- A quartet of g and a good triple avoids every competing representative of weight <=4.
def uniqueQuartetTest : Bool := types.all fun g =>
  (goodTriples.filter (fun t => !(inTriple t g))).all fun t =>
    (List.range 15).all fun h0 =>
      let U := support (h0+1)
      let extra := if U.contains g then 1 else 0
      let inter := (U.filter (inTriple t)).length + extra
      2*inter < U.length + extra

theorem all_unique_quartets : uniqueQuartetTest = true := by decide

-- Every five nonzero elements of C5 have a nonempty zero-sum submultiset.
-- This is the exact scalar cap used on every projective line, with no cubic-rank hypothesis.
def tuples (n : Nat) : List (List Nat) := match n with
  | 0 => [[]]
  | n+1 => (tuples n).flatMap fun L => [1,2,3,4].map (· :: L)
def nonemptySums : List Nat → List Nat
  | [] => []
  | a::L => let T := nonemptySums L; T ++ [a % 5] ++ T.map (fun x => (x+a)%5)
theorem five_collinear_forbidden : (tuples 5).all
    (fun L => (nonemptySums L).contains 0) = true := by decide

-- The two modular constants in the interpolation and the top-coefficient argument.
theorem quartic_constant : (32 * 3) % 5 = 1 := by decide

theorem full_profile_constant : (2^17 * 3) % 5 = 1 := by decide

#print axioms binary_kernel_size
#print axioms aligned_profile_count
#print axioms profile_sign_pair_count
#print axioms good_triples_count
#print axioms good_triples_avoiding_type
#print axioms dual_weight
#print axioms all_unique_quartets
#print axioms five_collinear_forbidden
#print axioms quartic_constant
#print axioms full_profile_constant
end AlignedRows8
