import Std

namespace FanoReciprocal22

-- Column-packed two-by-two binary matrices; four blocks give dimension eight.
def rank2 (a : Nat) : Nat :=
  let u := a % 4
  let v := a / 4
  if u == 0 && v == 0 then 0 else if u != 0 && v != 0 && u != v then 2 else 1

def mul4mat (d : Nat) : Nat := ([0, 9, 14, 7] : List Nat)[d]!
def fs (x : Nat) : Nat := ([0, 0, 0, 1, 0, 2, 0, 2] : List Nat)[x]!
def blocks : List (Nat × Nat × Nat) := [(0,9,2), (1,0,0), (1,0,15), (1,10,10)]
def res (x : Nat) (b : Nat × Nat × Nat) : Nat :=
  (if x.testBit 0 then b.1 else 0) ^^^
  (if x.testBit 1 then b.2.1 else 0) ^^^
  (if x.testBit 2 then b.2.2 else 0) ^^^ mul4mat (fs x)
def ranks : List Nat := (List.range 8).map (fun x => (blocks.map (fun b => rank2 (res x b))).sum)
def defects : List Nat := ((List.range 8).flatMap (fun x =>
  (List.range 8).filterMap (fun y =>
    if 0 < x && x < y && y < (x ^^^ y) then some (fs x ^^^ fs y ^^^ fs (x ^^^ y)) else none)))

-- Exact abstract residual witness, NOT an AU representation.
theorem witness_ranks : ranks = [0,3,3,3,3,3,3,3] := by decide
theorem witness_defects : defects = [1,2,2,0,0,3,3] := by decide

-- The arithmetic consequences of the rank-pencil proof.
theorem rank_sum_compression (u v : Nat) (hu : 5 ≤ u) (hv : 5 ≤ v)
    (h : u + v ≤ 12) : u ≤ 7 ∧ v ≤ 7 := by omega
theorem rank_six_support (u v : Nat) (hu : 6 ≤ u) (hv : 6 ≤ v)
    (h : u + v ≤ 12) : u = 6 ∧ v = 6 := by omega
theorem even_kernel_contradiction (r k : Nat) (h₁ : r + 2*k = 6)
    (h₂ : r ≤ 3) (h₃ : 3 ≤ r) : False := by omega

#print axioms witness_ranks
#print axioms witness_defects
#print axioms rank_sum_compression
#print axioms rank_six_support
#print axioms even_kernel_contradiction
end FanoReciprocal22
