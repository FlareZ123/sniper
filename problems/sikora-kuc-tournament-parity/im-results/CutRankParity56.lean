import Std

namespace CutRankParity56

/-- The XOR of the edge bits into the two endpoints of one pair,
    counting their arc edge once in each endpoint's degree. -/
theorem endpoint_defect (a b arc : Bool) :
    ((a ^^ arc) ^^ (b ^^ !arc)) = !(a ^^ b) := by
  cases a <;> cases b <;> cases arc <;> decide

/-- An induced degree contribution is the cut contribution plus twice
    the internal-edge contribution, so the latter cancels. -/
theorem edge_cut_degree (s t d : Bool) :
    ((s && d) ^^ (t && d)) = ((s ^^ t) && d) := by
  cases s <;> cases t <;> cases d <;> decide

def parity : List Bool → Bool
  | [] => false
  | x :: xs => x ^^ parity xs

def maskedParity : List (Bool × Bool) → Bool
  | [] => false
  | (x,b) :: xs => (x && b) ^^ maskedParity xs

/-- Independent fair choices average a nontrivial binary character to zero.
    Integer numerator of the sum over all 2^length choices. -/
def signedSum : List Bool → Int
  | [] => 1
  | b :: bs => signedSum bs + (if b then -signedSum bs else signedSum bs)

theorem signedSum_zero_or_all (bs : List Bool) :
    signedSum bs = (if bs.all (! ·) then (2 : Int)^bs.length else 0) := by
  induction bs with
  | nil => simp [signedSum]
  | cons b bs ih =>
    cases b <;> simp [signedSum, ih, List.all, Int.pow_succ] <;> split <;> omega

/-- Pair-color character average in the endpoint-degree formulation. -/
theorem pair_color (a b : Bool) :
    (1 : Int) + (if a ^^ b then 1 else -1) = (if a != b then 2 else 0) := by
  cases a <;> cases b <;> decide

/-- Complementing the parity signs of every vertex does not affect a
    balanced opposite-parity pair. -/
theorem opposite_global_complement (a b : Bool) :
    ((!a) ^^ (!b)) = (a ^^ b) := by
  cases a <;> cases b <;> decide

/-- A vertex switch changes each of its two cross-edge signs in a
    four-edge XOR, hence leaves the paired matrix unchanged. -/
theorem switch_four_edges (a b c d t : Bool) :
    ((a ^^ t) ^^ (b ^^ t)) ^^ (c ^^ d) = (a ^^ b) ^^ (c ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases t <;> decide

/-- The elementary central-binomial ratio bound induction step:
    4(n+1)^2/(2n+1)^2 <= (4n+5)/(4n+1). -/
theorem central_ratio_step (n : Nat) :
    (4*n+5)*(2*n+1)^2 = 4*(n+1)^2*(4*n+1)+1 := by
  grind

#print axioms endpoint_defect
#print axioms edge_cut_degree
#print axioms signedSum_zero_or_all
#print axioms pair_color
#print axioms opposite_global_complement
#print axioms switch_four_edges
#print axioms central_ratio_step

end CutRankParity56
