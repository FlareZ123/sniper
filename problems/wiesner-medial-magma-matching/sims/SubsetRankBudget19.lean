import Std

namespace SubsetRankBudget19

-- All quantities integral: double the triangular-count identities.
def tri (n : Nat) : Nat := n * (n-1) / 2

theorem tri_succ (n : Nat) : tri (n+1) = tri n + n := by
  cases n with
  | zero => decide
  | succ n =>
    unfold tri
    simp only [Nat.add_sub_cancel]
    have h : (n+1+1)*(n+1) = (n+1)*n + 2*(n+1) := by
      simp [Nat.add_mul, Nat.mul_add]
      omega
    rw [h]
    omega

theorem tri_shift (h q : Nat) : tri (h+q) = tri h + h*q + tri q := by
  induction q with
  | zero => simp [tri]
  | succ q ih =>
    have h1 : h+(q+1) = h+q+1 := by omega
    rw [h1, tri_succ, ih, tri_succ, Nat.mul_succ]
    omega

-- Sum the exact extra heavy-column rank charges of all removed off-heavy cells.
def base (L : List (Nat × Nat)) : Nat := (L.map (fun p => tri p.1)).sum

def extra (L : List (Nat × Nat)) : Nat := (L.map (fun p => p.1*p.2 + tri p.2)).sum

def actual (L : List (Nat × Nat)) : Nat := (L.map (fun p => tri (p.1+p.2))).sum

theorem sum_shift (L : List (Nat × Nat)) : actual L = base L + extra L := by
  induction L with
  | nil => simp [actual, base, extra]
  | cons p L ih =>
    simp only [actual, base, extra, List.map_cons, List.sum_cons] at *
    rw [tri_shift, ih]
    omega

theorem deletion_budget (L : List (Nat × Nat)) (floor deficit cap : Nat)
    (h : actual L + floor + deficit ≤ cap) : extra L + floor + deficit ≤ cap - base L := by
  rw [sum_shift] at h
  omega

-- Count weight classes in ascending order; no opaque well-founded sort.
def greedy (weights : List Nat) (need : Nat) : List Nat → Nat
  | [] => 0
  | w::ws => let q := min need (weights.count w); w*q + greedy weights (need-q) ws

def floor (k : Nat) : Nat :=
  let ranks := List.range k
  let ds := (List.replicate 8 ranks).flatten
  let ps := (List.replicate 8 (ranks.flatMap fun r => (ranks.filter (fun s => r<s)).map fun s => r+s)).flatten
  let xs := (List.replicate (8*(11-k)) ranks).flatten
  let ws := List.range 22
  greedy ds k ws + greedy ps (tri k) ws + greedy xs (k*(11-k)) ws

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem floors : (List.range 12).map floor = [0,0,1,3,6,12,22,39,60,91,128,174] := by decide

-- The elementary overlap lower bound after removing the all-ones baseline
-- loses at most one unit for each moved heavy entry at either endpoint.
theorem one_coordinate (d e l r a b : Nat) (hl : l ≤ 1) (hr : r ≤ 1) :
    min (d+1+a-l) (e+1+b-r) + l+r ≥ 1+min d e := by omega

theorem pair_budget (U : List (Nat × Nat)) (lowerLoss overlap : Nat)
    (h : overlap + lowerLoss ≥ U.length + (U.map (fun p => min p.1 p.2)).sum)
    (hcap : overlap ≤ 9) (hlen : U.length = 8) :
    (U.map (fun p => min p.1 p.2)).sum ≤ 1+lowerLoss := by omega

end SubsetRankBudget19

#print axioms SubsetRankBudget19.tri_shift
#print axioms SubsetRankBudget19.deletion_budget
#print axioms SubsetRankBudget19.floors
#print axioms SubsetRankBudget19.one_coordinate
#print axioms SubsetRankBudget19.pair_budget
