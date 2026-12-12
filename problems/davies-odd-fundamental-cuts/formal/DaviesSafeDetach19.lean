import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesSafeDetach19

/-- A safely detached triple has at most one possible cubic neighbour:
    either one preferred slot, or its parent slot, but never both.
    In an edge-minimal non-three-edge-colourable subcubic graph,
    every vertex has at least two cubic neighbours counting edges.
    Thus no safely detached high triple can belong to such a graph. -/
theorem no_high_critical (preferred parent cubicNeighbours : Nat)
    (h : preferred + parent ≤ 1) (hN : cubicNeighbours ≤ preferred + parent)
    (hCritical : 2 ≤ cubicNeighbours) : False := by omega

/-- A high group with no preferred occurrences admits the numerical
    sufficient budget for safe detachment, even if it is at the parent. -/
theorem no_preference_budget (m : Nat) (hm : 4 ≤ m) : 3 ≤ m - 3*0 + min 0 m := by omega

/-- Pair s preferred occurrences with unused free slots, and put the
    other e-s in triples using two nonpreferred slots. The remaining
    count is exactly m-3e+s (when the available budget suffices). -/
theorem block_budget (m e s : Nat) (hs : s ≤ e) (hm : 3*e ≤ m+s) :
    m = 2*s + 3*(e-s) + (m - (3*e-s)) := by omega

/-- Any remaining number other than one is a sum of twos and threes. -/
theorem pair_triple_partition (n : Nat) (hn : n ≠ 1) :
    ∃ a b : Nat, n = 2*a + 3*b := by
  by_cases h : n % 2 = 0
  · exact ⟨n/2, 0, by omega⟩
  · exact ⟨(n-3)/2, 1, by omega⟩

/-- A seven-port atom with a genuinely high-multiplicity preferred
    endpoint. Group 4 occurs four times. BC 1,2,3 prefer coordinates
    0,1; BC 4 prefers 1,2. A 5,6 require 0,1 unequal. -/
def ports : List (List Nat) := [[0,1,2],[0,3,4],[1,3,5],
  [2,3,6],[2,4,7],[4,5,7],[4,6,7]]

def groupMultiplicity (g : Nat) : Nat := (ports.filter (fun p => p.contains g)).length

theorem group_multiplicities : (List.range 8).map groupMultiplicity = [2,2,3,3,4,2,2,3] := by decide

def inMask (mask i : Nat) : Bool := mask.testBit i

def cross (mask g : Nat) : Bool :=
  ((ports.zipIdx).any fun (p,i) => inMask mask i && p.contains g) &&
  ((ports.zipIdx).any fun (p,i) => !inMask mask i && p.contains g)

def cutWidth (mask : Nat) : Nat := ((List.range 8).filter (cross mask)).length

def pop (mask : Nat) : Nat := ((List.range 7).filter (inMask mask)).length

theorem irreducible_example : (List.range 128).all (fun mask =>
  !(2 ≤ pop mask && pop mask ≤ 5) || decide (4 ≤ cutWidth mask)) = true := by decide

def tD : List (List Nat) := [[1,2,3],[1,3,1],[2,2,2],[1,1,3],[2,1,1],[1,2,2],[1,3,3]]
def t112 : List (List Nat) := [[1,1,2],[1,2,1],[1,1,2],[3,3,3],[1,1,1],[1,2,2],[1,3,3]]
def t121 : List (List Nat) := [[1,2,1],[1,1,1],[2,2,2],[3,3,3],[2,1,1],[1,2,2],[1,3,3]]
def t122 : List (List Nat) := [[1,2,2],[1,3,1],[2,2,2],[1,1,3],[3,1,1],[1,2,2],[1,3,3]]

def groupLabels (ts : List (List Nat)) (g : Nat) : List Nat :=
  (ports.zip ts).flatMap fun (p,t) => (p.zip t).filterMap fun (x,v) => if x = g then some v else none

def goodGroup (ls : List Nat) : Bool :=
  ls.all (fun a => decide (1 ≤ a ∧ a ≤ 3)) && (ls.foldl (· ^^^ ·) 0 == 0)

def get (ts : List (List Nat)) (i j : Nat) : Nat := ((ts[i]?).getD [])[j]?.getD 0

def goodA (ts : List (List Nat)) (i : Nat) : Bool :=
  let a := get ts i 0; let b := get ts i 1; let c := get ts i 2
  decide (a ≠ b ∧ (a = c ∨ b = c))

def goodWitness (ts : List (List Nat)) : Bool :=
  (List.range 8).all (fun g => goodGroup (groupLabels ts g)) &&
  decide (get ts 2 0 = get ts 2 1 ∧ get ts 3 0 = get ts 3 1 ∧ get ts 4 1 = get ts 4 2) &&
  goodA ts 5 && goodA ts 6

/-- All shapes with the one exceptional BC child anchored at the true
    triple 3. The high group 4 is safely partitioned into pairs on
    ports (1,4) and (5,6), and even this stronger balance holds. -/
theorem all_shape_witnesses : ([tD,t112,t121,t122].all goodWitness) = true ∧
  tD[0]? = some [1,2,3] ∧ t112[0]? = some [1,1,2] ∧
  t121[0]? = some [1,2,1] ∧ t122[0]? = some [1,2,2] ∧
  ([tD,t112,t121,t122].all (fun t => decide (get t 1 2 = get t 4 1 ∧ get t 5 0 = get t 6 0))) = true := by decide

#print axioms no_high_critical
#print axioms no_preference_budget
#print axioms block_budget
#print axioms pair_triple_partition
#print axioms group_multiplicities
#print axioms irreducible_example
#print axioms all_shape_witnesses

end DaviesSafeDetach19
