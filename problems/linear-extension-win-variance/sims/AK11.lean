import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace AK11

def triples (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range' 1 n).flatMap fun a =>
    (List.range' (a+1) (n-a)).flatMap fun b =>
      (List.range' (b+1) (n-b)).map fun c => (a,b,c)

def sumRanks (n : Nat) := ((triples n).map fun t => t.2.1).sum
def sumSquares (n : Nat) := ((triples n).map fun t => t.2.1 * t.2.1).sum
def sumWindows (n : Nat) := ((triples n).map fun t => t.2.2 - t.1).sum

theorem witness_counts : (triples 19).length = 969 ∧ sumRanks 19 = 9690 ∧
  sumSquares 19 = 112404 ∧ sumWindows 19 = 9690 := by decide

theorem witness_constant12_fails :
  19 * sumWindows 19 * (triples 19).length <
  12 * (sumSquares 19 * (triples 19).length - (sumRanks 19)^2) := by decide

-- A division-free certificate of the finite-size envelope, for N = s^2-1.
theorem envelope_identity (s w : Int) :
    w * (2*(s*s-1)+w) - 2*(s+1)^2*(w-2) = (w-2*(s+1))^2 := by grind

-- The companion ratio for an odd block, t=m+2; exactly the gap from the envelope.
theorem block_gap_identity (s t : Int) :
    t*(s-1)^2 - (t-1)*(s*s-t) = (s-t)^2 := by grind

#print axioms witness_counts
#print axioms witness_constant12_fails
#print axioms envelope_identity
#print axioms block_gap_identity
end AK11
