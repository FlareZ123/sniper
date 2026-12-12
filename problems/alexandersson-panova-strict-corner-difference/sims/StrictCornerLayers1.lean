import Std

namespace StrictCornerLayers1

-- In the sparse range, a step-ell pair has no regular orientation.
theorem mark_pair_absent (n ell : Int) (h : 2*ell ≤ n) (_hp : 0 < ell) :
    ell-1 < ell ∧ ell-1 < n-ell := by omega

-- If the second-step pair is backward, the third-step pair is forward.
-- Distinctness of three successive strict vertices excludes n=2*ell.
theorem second_backward_forces_third_forward (n ell : Int)
    (hn : 2*ell < n) (he : n-2*ell ≤ ell-1) :
    0 < 3*ell-n ∧ 3*ell-n ≤ ell-1 ∧ ell-1 < n-(3*ell-n) := by omega

-- The path-block estimate for a five-vertex path: the lag-2 and lag-3
-- backward indicators cannot both be one, and lag 4 has multiplicity one.
theorem five_chain_bound (b2 b3 b4 : Nat)
    (h2 : b2 ≤ 1) (_h3 : b3 ≤ 1) (h4 : b4 ≤ 1)
    (h23 : b2+b3 ≤ 1) : 3*b2+2*b3+b4 ≤ 4 := by omega

theorem four_chain_bound (b2 b3 : Nat)
    (_h2 : b2 ≤ 1) (h3 : b3 ≤ 1) (h23 : b2+b3 ≤ 1) :
    2*b2+b3 ≤ 2 := by omega

def choose2 (n : Nat) := n*(n-1)/2

def insideBound (m : Nat) : Nat :=
  if m ≤ 2 then 0 else if m = 3 then 1 else if m = 4 then 2 else 4

def blockBound (p : List Nat) : Nat :=
  (p.map insideBound).sum + (choose2 p.sum-(p.map choose2).sum)/2

-- All nontrivial path-size partitions; the all-singleton case uses
-- a nonconstant ranking-cost average when all pairs carry arcs.
theorem four_partitions :
    ([ [4], [3,1], [2,2], [2,1,1] ] : List (List Nat)).all
      (fun p => blockBound p < 4) = true := by decide

theorem five_partitions :
    ([ [5], [4,1], [3,2], [3,1,1], [2,2,1], [2,1,1,1] ] : List (List Nat)).all
      (fun p => blockBound p < 5) = true := by decide

-- For the maximum-degree ordinary layer, c blocks consume h-c positive
-- internal gaps and c separating gaps of size at least r+1.
theorem gap_support (h c r gInt gSep n : Nat)
    (hc : c ≤ h) (hi : h-c ≤ gInt) (hs : c*(r+1) ≤ gSep)
    (ht : n = gInt+gSep) : h+c*r ≤ n := by
  rw [Nat.mul_add, Nat.mul_one] at hs
  omega

#print axioms mark_pair_absent
#print axioms second_backward_forces_third_forward
#print axioms five_chain_bound
#print axioms four_chain_bound
#print axioms four_partitions
#print axioms five_partitions
#print axioms gap_support

end StrictCornerLayers1
