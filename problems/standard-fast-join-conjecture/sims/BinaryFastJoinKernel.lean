import Std.Tactic.BVDecide

namespace BinaryFastJoinKernel

abbrev Mask := BitVec 14

-- Graph: two copies of every nonzero vector in F_2^3, adjacency is dot=1.
-- Row masks (indices 0..13) are explicitly checked in the companion certificate.
def contribution (w b a : Mask) : Mask :=
  let x := w &&& a
  if (w &&& b == 0) && (x != 0) && (x &&& (x - 1) == 0) then x else 0

def step (w : Mask) : Mask := w ^^^ (
  contribution w 1 13106 |||
  contribution w 2 13105 |||
  contribution w 4 15416 |||
  contribution w 8 15412 |||
  contribution w 16 3855 |||
  contribution w 32 3855 |||
  contribution w 64 16256 |||
  contribution w 128 16192 |||
  contribution w 256 3315 |||
  contribution w 512 3315 |||
  contribution w 1024 1020 |||
  contribution w 2048 1020 |||
  contribution w 4096 8399 |||
  contribution w 8192 4303)

-- If a two-round chronology clears, the first round already cleared.
-- Bit blasting plus verified LRAT checking proves the universal statement.
theorem no_exact_two_rounds (w : Mask) : step (step w) = 0 → step w = 0 := by
  unfold step contribution
  bv_decide

-- Every longer chronology clearing a mask contains a two-round suffix.
def iterate : Nat → Mask → Mask
  | 0, w => w
  | k+1, w => iterate k (step w)

theorem any_positive_chronology_one_round (k : Nat) (w : Mask)
    (h : iterate (k+1) w = 0) : step w = 0 := by
  induction k generalizing w with
  | zero => exact h
  | succ k ih =>
    have h' : iterate (k+1) (step w) = 0 := h
    exact no_exact_two_rounds w (ih (step w) h')

theorem three_white_witness : step (0b1000101 : Mask) = 0 := by decide

#print axioms no_exact_two_rounds
#print axioms any_positive_chronology_one_round
#print axioms three_white_witness
end BinaryFastJoinKernel
