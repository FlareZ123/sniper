import Std

/-! Finite certificates and the infinite deletion-propagation kernel for the
countable robust F_t-free reservoir counterexample. No external mathlib needed. -/
namespace CountableReservoirCounterexample75
abbrev Edge := Nat → Nat → Bool

def vertices : List Nat := List.range 10

def left : List Nat := [0,2,7,8,9]
def right : List Nat := [1,3,4,5,6]
def cross : List (Nat × Nat) := [(0,4),(2,3),(2,5),(1,7),(6,7),(1,8),(1,9)]
def pair (a b : Nat) : Nat × Nat := (min a b,max a b)
def bEdge : Edge := fun a b =>
  a != b && ((left.contains a && left.contains b) ||
    (right.contains a && right.contains b) || cross.contains (pair a b))
def addRoot : Edge := fun a b => bEdge a b && pair a b != (0,2)
def gapRoot : Edge := fun a b => bEdge a b || pair a b == (0,1) || pair a b == (1,2)

def pairs : List Nat → List (Nat × Nat)
  | [] => []
  | a::as => as.map (fun b => (a,b)) ++ pairs as

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | a::as => let ps := subsets as; ps ++ ps.map (fun s => a::s)

def isClique (e : Edge) (s : List Nat) : Bool :=
  (pairs s).all (fun (a,b) => e a b)
def hasClique (e : Edge) (t : Nat) (s : List Nat) : Bool :=
  (subsets s).any (fun q => q.length == t && isClique e q)
def fFree (e : Edge) (t : Nat) (vs : List Nat) : Bool :=
  (subsets vs).all fun s => s.length != t+2 ||
    ((pairs s).filter (fun (a,b) => !(e a b))).length != 1

def earlierN (e : Edge) (v : Nat) (earlier : List Nat) : List Nat :=
  earlier.filter (e v)
def safe (e : Edge) (t : Nat) (v : Nat) (earlier : List Nat) : Bool :=
  let ns := earlierN e v earlier
  isClique e ns || !(hasClique e t ns)
def safeOrderFrom (e : Edge) (t : Nat) (earlier : List Nat) : List Nat → Bool
  | [] => true
  | v::vs => safe e t v earlier && safeOrderFrom e t (v::earlier) vs

def noneliminable (e : Edge) (t : Nat) (vs : List Nat) : Bool :=
  vs.all (fun v => !(safe e t v vs))
def maxMissing (e : Edge) (vs : List Nat) : Nat :=
  (vs.map fun v => (vs.filter fun u => u != v && !(e u v)).length).foldl max 0

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem base_F4_free : fFree bEdge 4 vertices = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem base_no_elimination : noneliminable bEdge 4 vertices = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem addition_F4_free : fFree addRoot 4 vertices = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem gap_F4_free : fFree gapRoot 4 vertices = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem addition_safe : safeOrderFrom addRoot 4 [0,2] [5,4,9,8,3,1,6,7] = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem gap_safe : safeOrderFrom gapRoot 4 [0,1,2] [3,4,5,6,7,8,9] = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem anchor_safe : safeOrderFrom bEdge 4 [] [9,8,7,6,5,3,2,1] = true := by decide

theorem pair_is_private_bridge :
  earlierN bEdge 0 [1,3,4,5,6] = [4] ∧
  earlierN bEdge 4 [0,2,7,8,9] = [0] := by decide

theorem saturated_anchor : earlierN bEdge 1 [2,7,8,9] = [7,8,9] := by decide

theorem root_addition_only :
  (pairs vertices).filter (fun (a,b) => bEdge a b != addRoot a b) = [(0,2)] := by decide

theorem root_gap_only :
  (pairs vertices).filter (fun (a,b) => bEdge a b != gapRoot a b) = [(0,1),(1,2)] := by decide

theorem base_max_missing : maxMissing bEdge vertices = 4 := by decide

/-! The abstract deletion relation on original edges. `triangle` says that two
 deleted sides of an original triangle force the third to be deleted. In a
 clique, the relation is transitive on distinct vertices. -/
section InfinitePropagation
variable {V : Type} (x : Nat → V) (E D : V → V → Prop)
variable (injective : Function.Injective x)
variable (clique : ∀ i j : Nat, i ≠ j → E (x i) (x j))
variable (triangle : ∀ a b c : V, a ≠ b → b ≠ c → a ≠ c →
  E a b → E b c → E a c → D a b → D b c → D a c)
variable (tail : Nat)
variable (consecutive : ∀ i, tail ≤ i → D (x i) (x (i+1)))

include injective clique triangle consecutive in
theorem all_tail_deletions (k : Nat) : D (x tail) (x (tail+k+1)) := by
  induction k with
  | zero => simpa using consecutive tail (Nat.le_refl tail)
  | succ k ih =>
    have h1 : tail ≠ tail+k+1 := by omega
    have h2 : tail+k+1 ≠ tail+k+2 := by omega
    have h3 : tail ≠ tail+k+2 := by omega
    have d2 : D (x (tail+k+1)) (x (tail+k+2)) := by
      exact consecutive (tail+k+1) (by omega)
    have hd := triangle (x tail) (x (tail+k+1)) (x (tail+k+2))
      (fun h => h1 (injective h)) (fun h => h2 (injective h)) (fun h => h3 (injective h))
      (clique _ _ h1) (clique _ _ h2) (clique _ _ h3) ih d2
    simpa [Nat.add_assoc] using hd

/- Local finiteness along an injective sequence implies a tail with no
 deletions incident to the fixed vertex. This contradicts propagation. -/
include injective clique triangle consecutive in
theorem contradict_local_tail
    (localTail : ∀ a : V, ∃ N : Nat, ∀ j, N ≤ j → ¬ D a (x j)) : False := by
  obtain ⟨N,hn⟩ := localTail (x tail)
  have hd := all_tail_deletions x E D injective clique triangle tail consecutive N
  exact hn (tail+N+1) (by omega) hd
end InfinitePropagation

#print axioms base_F4_free
#print axioms base_no_elimination
#print axioms addition_F4_free
#print axioms gap_F4_free
#print axioms addition_safe
#print axioms gap_safe
#print axioms anchor_safe
#print axioms pair_is_private_bridge
#print axioms saturated_anchor
#print axioms root_addition_only
#print axioms root_gap_only
#print axioms base_max_missing
#print axioms all_tail_deletions
#print axioms contradict_local_tail
end CountableReservoirCounterexample75
