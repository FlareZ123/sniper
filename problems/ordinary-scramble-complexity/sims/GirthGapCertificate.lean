import Std

/-! Finite arithmetic used by the rounded separator / Moore gap theorem.
    The graph-theoretic separator and ball identities are proved in the manuscript.
    This file certifies the exact girth-10 gap, with no external axioms. -/

def maxCut (k n : Nat) : Nat := k - ((k+n) % 2)

def evenMooreNumerator (r n d : Nat) : Nat :=
  2 * ((List.range r).map (fun i => (2*n-d)^i * n^(r-1-i))).sum

def evenExcluded (r n k : Nat) : Prop :=
  let d := maxCut k n
  (d <= n ∧ evenMooreNumerator r n d > n^r) ∨
    (3*n-d) * (2^(r+1)-2-n) > 2*d*((r-2)*2^r+2)

instance (r n k : Nat) : Decidable (evenExcluded r n k) := by
  unfold evenExcluded
  infer_instance

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem girth10_gap_certificate : ∀ i : Fin 26, evenExcluded 5 (15+i.val) 12 := by decide

#print axioms girth10_gap_certificate
