import Std

namespace MinNonstableWitness33

-- Left vertices are 0,...,4; right vertices are 0,...,9.
-- Each integer is the set of left neighbors of one right vertex.
def neighborMasks : List Nat := [24, 4, 31, 1, 17, 20, 18, 15, 2, 8]

def bits (width mask : Nat) : Nat :=
  ((List.range width).filter (fun i => mask.testBit i)).length

def edges : Nat := (neighborMasks.map (bits 5)).sum

def freeRight (s : Nat) : Nat :=
  (neighborMasks.filter (fun m => (s &&& m) == 0)).length

-- Pascal recursion with the usual zero convention.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

-- If the left part of an independent set has mask s, any subset of the
-- free right vertices may be selected. Negative residual sizes give zero.
def coeff (k : Nat) : Nat :=
  ((List.range 32).map (fun s =>
    if bits 5 s ≤ k then choose (freeRight s) (k - bits 5 s) else 0)).sum

def independenceCoefficients : List Nat := (List.range 16).map coeff

def expected : List Nat := [1,15,84,236,373,360,241,124,45,10,1,0,0,0,0,0]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_coefficients : independenceCoefficients = expected := by decide

theorem exact_edges : edges = 21 := by decide

theorem left_masks_valid : neighborMasks.length = 10 ∧
    (∀ m ∈ neighborMasks, 0 < m ∧ m < 32) ∧ 31 ∈ neighborMasks := by decide

-- A second, differently indexed computation of the coefficient of degree k:
-- sum over all left masks and all right masks, without binomial counting.
def directAllowed (s t : Nat) : Bool :=
  (List.range 10).all (fun j =>
    !t.testBit j || ((s &&& neighborMasks[j]!) == 0))

def directCoeff (k : Nat) : Nat :=
  ((List.range 32).map (fun s =>
    ((List.range 1024).filter (fun t =>
      directAllowed s t && (bits 5 s + bits 10 t == k))).length)).sum

-- The coefficient of x^0 and x^2 are independently tied to the graph.
-- x^2 counts all unordered distinct pairs except its edges.
theorem pair_count : expected[2]! = choose 15 2 - edges := by decide

-- Exact integer Laplace expansion, no rational division or floating point.
def det : (n : Nat) → (Nat → Nat → Int) → Int
  | 0, _ => 1
  | n + 1, a => ((List.range (n+1)).map (fun j =>
      (if j % 2 == 0 then 1 else -1) * a 0 j *
      det n (fun r c => a (r+1) (if c < j then c else c+1)))).sum

-- Ascending polynomial coefficients have degree ten. Hurwitz H_ij is the
-- descending coefficient a_(2*j-i+1), in zero-based row/column notation.
def hurwitz (i j : Nat) : Int :=
  if i ≤ 2*j+1 && 2*j+1-i ≤ 10 then Int.ofNat expected[10-(2*j+1-i)]! else 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negative_seventh_hurwitz_minor : det 7 hurwitz = -6308342086 := by decide

theorem witness_negative : det 7 hurwitz < 0 := by
  rw [negative_seventh_hurwitz_minor]
  decide

#print axioms exact_coefficients
#print axioms exact_edges
#print axioms left_masks_valid
#print axioms pair_count
#print axioms negative_seventh_hurwitz_minor
#print axioms witness_negative

end MinNonstableWitness33
