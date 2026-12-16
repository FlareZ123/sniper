import Std

namespace OptimalPairing47
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

-- Two cyclic base rows, translating 0,...,13 and fixing 14.
def baseA : List Nat := [2,13,5,11,9,12,3,10,4,7,6,14,0,1,8]
def baseB : List Nat := [1,3,4,7,9,12,6,8,10,13,11,14,0,2,5]
def shift (t x : Nat) : Nat := if x = 14 then 14 else (x+t)%14
def blocks : List (List Nat) := [baseA,baseB].flatMap fun b => (List.range 14).map fun t => b.map (shift t)
def pairTriples (b : List Nat) (i : Nat) : List (List Nat) :=
  (List.range 2).flatMap fun x => (List.range 2).flatMap fun y => (List.range 2).map fun z =>
  [b[i+x]!,b[i+2+y]!,b[i+4+z]!]
def componentTriples (b : List Nat) : List (List Nat) := pairTriples b 0 ++ pairTriples b 6 ++ [b.drop 12]
def mask (a : List Nat) : Nat := a.foldl (fun m x => m ||| (1 <<< x)) 0
def tripleID (a b c : Nat) : Nat :=
  let x := min a (min b c)
  let z := max a (max b c)
  let y := a+b+c-x-z
  z*(z-1)*(z-2)/6 + y*(y-1)/2 + x
def idOf (t : List Nat) : Nat := tripleID t[0]! t[1]! t[2]!
def coverageMask : Nat := blocks.foldl (fun m b => (componentTriples b).foldl (fun n t => n ||| (1 <<< idOf t)) m) 0
def allTriples : List (List Nat) := (List.range 15).flatMap fun a =>
  ((List.range 15).filter (a < ·)).flatMap fun b =>
  ((List.range 15).filter (b < ·)).map fun c => [a,b,c]
def coverMasks : List Nat := (blocks.flatMap componentTriples).map mask
def allCovered : Bool := allTriples.all (fun t => coverMasks.contains (mask t))

theorem block_count : blocks.length = 28 := by decide
theorem block_perms : blocks.all (fun b => b.length == 15 && mask b == 32767) = true := by decide
theorem coverage : coverageMask = 2^455-1 := by decide
theorem literal_triples : allTriples.length = 455 ∧ allCovered = true := by decide

def multiplicity (t : List Nat) : Nat := (coverMasks.filter (· == mask t)).length
theorem multiplicities :
  (allTriples.filter (fun t => multiplicity t == 1)).length = 434 ∧
  (allTriples.filter (fun t => multiplicity t == 2)).length = 21 := by decide

-- A component code 0 means no component; code t+1 means t disjoint pairs.
def size (c : Fin 5) : Nat := if c.val=0 then 0 else c.val+2
def count (c : Fin 5) : Nat := if c.val=0 then 0 else 2^(c.val-1)
def full (c : Fin 5) : Nat := if c.val=4 then 1 else 0

theorem profile_bound : ∀ a b c d e : Fin 5,
  size a+size b+size c+size d+size e ≤ 15 →
  count a+count b+count c+count d+count e ≤ 17 ∧
  (full a+full b+full c+full d+full e < 2 → count a+count b+count c+count d+count e ≤ 14) := by decide

-- The arithmetic consequences of the incidence argument, with explicit hypotheses.
theorem too_few_blocks (n : Nat) (h : 455 ≤ 17*n) : 27 ≤ n := by omega
theorem full_blocks_27 (f : Nat) (hf : f ≤ 27)
    (h : 455 ≤ 17*f+14*(27-f)) : 26 ≤ f := by omega
theorem outside_bound_27 (a : Nat) (h : 91 + 3*a ≤ 108) : a ≤ 5 := by omega
theorem no_27 (f incidences : Nat) (hf : f ≤ 27)
    (hc : 455 ≤ 17*f+14*(27-f))
    (hout : 3*f ≤ incidences) (hpoints : incidences ≤ 15*5) : False := by omega

#print axioms block_count
#print axioms block_perms
#print axioms coverage
#print axioms literal_triples
#print axioms multiplicities
#print axioms profile_bound
#print axioms too_few_blocks
#print axioms full_blocks_27
#print axioms outside_bound_27
#print axioms no_27
end OptimalPairing47
