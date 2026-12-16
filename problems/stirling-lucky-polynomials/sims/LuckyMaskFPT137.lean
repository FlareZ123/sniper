import Std

/-! Arithmetic and finite-control invariants for the fixed-defect parser.
The Dyck-tree/actual-parking and MSO-to-tree-automata arguments are analytic
in the accompanying manuscript, not asserted as Lean theorems here. -/
namespace LuckyMaskFPT137

/-- The matching close in the padded path has height lower by twice
    the number of flipped X openings in the actual pair interval. -/
theorem padded_close_level (d hOpen hClose bOpen bClose : Int)
    (hMatch : hOpen - 2*d + 2*bOpen = hClose - 2*d + 2*bClose) :
    hClose = hOpen - 2*(bClose-bOpen) := by omega

/-- Before the actual close, strict adjusted height and monotonicity of
    the flip count forbid hitting the final canonical depth. -/
theorem padded_no_earlier_hit (d hOpen hMid hClose bOpen bMid bClose : Int)
    (hMatch : hOpen - 2*d + 2*bOpen = hClose - 2*d + 2*bClose)
    (hStrict : hOpen - 2*d + 2*bOpen < hMid - 2*d + 2*bMid)
    (hMonotone : bMid <= bClose) : hClose < hMid := by omega

/-- Closing an ancestor of depth hClose+1 is at even distance for A. -/
theorem a_ancestor_distance (d hOpen hClose bOpen bClose : Int)
    (hMatch : hOpen - 2*d + 2*bOpen = hClose - 2*d + 2*bClose)
    (hBounds : 0 <= bClose-bOpen ∧ bClose-bOpen <= d) :
    (hOpen+1)-(hClose+1) = 2*(bClose-bOpen) ∧
    0 <= (hOpen+1)-(hClose+1) ∧ (hOpen+1)-(hClose+1) <= 2*d := by omega

/-- Closing an ancestor of depth hClose+1 is at odd distance for B. -/
theorem b_ancestor_distance (d hOpen hClose bOpen bClose : Int)
    (hMatch : hOpen - 2*d + 2*bOpen = hClose - 2*d + 2*bClose)
    (hBounds : 1 <= bClose-bOpen ∧ bClose-bOpen <= d) :
    hOpen-(hClose+1) = 2*(bClose-bOpen)-1 ∧
    1 <= hOpen-(hClose+1) ∧ hOpen-(hClose+1) <= 2*d-1 := by omega

structure Mark where
  rank : Nat
  target : Nat
  deriving DecidableEq, Repr

/-- Pending immediately before B_i. The sentinel d+1 means no target. -/
def eligible (i : Nat) (x : Mark) : Bool :=
  decide (x.rank < 2*i ∧ i <= x.target)

/-- An earlier X blocks an A at phase p exactly in this case. -/
def blocks (p : Nat) (x : Mark) : Bool :=
  decide (x.rank < 2*p+1 ∧ p < x.target)

def blocked (p : Nat) (xs : List Mark) : Bool := xs.any (blocks p)

/-- Streaming OR computes exactly the set of blocked phases. -/
theorem block_update (p : Nat) (xs : List Mark) (x : Mark) :
    blocked p (xs ++ [x]) = (blocked p xs || blocks p x) := by
  simp [blocked, List.any_append]

/-- A rank at or beyond an A phase cannot block it. -/
theorem not_earlier_not_block (p : Nat) (x : Mark)
    (h : 2*p+1 <= x.rank) : blocks p x = false := by
  simp [blocks, show ¬ x.rank < 2*p+1 by omega]

/-- The one-bit target scan: before seeing target i, the first eligible
    X must have target i. Eligibility/uniqueness of the actual target
    are checked separately by the parser. -/
def scan (i : Nat) (seen : Bool) : List Mark → Bool
  | [] => true
  | x :: xs => (!eligible i x || seen || x.target == i) &&
      scan i (seen || x.target == i) xs

theorem scan_after_target (i : Nat) (xs : List Mark) : scan i true xs = true := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [scan, ih]

/-- If the designated target occurs after a prefix without that target,
    the streaming scan accepts precisely when the prefix has no eligible X.
    This is the exact left-to-right replacement for all-pairs target checks. -/
theorem scan_before_target (i : Nat) (pre post : List Mark) (x : Mark)
    (hpre : ∀ y ∈ pre, y.target ≠ i) (hx : x.target = i) :
    scan i false (pre ++ x :: post) = !(pre.any (eligible i)) := by
  induction pre with
  | nil => simp [scan, hx, scan_after_target]
  | cons y ys ih =>
    have hy : y.target ≠ i := hpre y (by simp)
    have hys : ∀ z ∈ ys, z.target ≠ i := by
      intro z hz
      exact hpre z (by simp [hz])
    have hyb : (y.target == i) = false := by simp [hy]
    simp [scan, hyb, ih hys]

#print axioms padded_close_level
#print axioms padded_no_earlier_hit
#print axioms a_ancestor_distance
#print axioms b_ancestor_distance
#print axioms block_update
#print axioms not_earlier_not_block
#print axioms scan_after_target
#print axioms scan_before_target
end LuckyMaskFPT137
