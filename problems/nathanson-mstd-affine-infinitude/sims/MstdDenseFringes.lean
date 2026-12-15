import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

/- The two bits sets encode holes in fringes, with bit 0 always present. -/
def holes (h m : Nat) : Nat := ((List.range h).filter (fun i => m.testBit i)).length

def attainable (l r t : Nat) : Bool :=
  (List.range (t+1)).any (fun i => !l.testBit i && !r.testBit (t-i))

def missing (h l r : Nat) : Nat :=
  ((List.range h).filter (fun t => !attainable l r t)).length

def good (h l r : Nat) : Bool :=
  decide (holes h l + holes h r ≤ h) &&
  decide (missing h l l + missing h r r < 2 * missing h l r)

def goodPairs (h : Nat) : List (Nat × Nat) :=
  let masks := (List.range (2^(h-1))).map (fun m => 2*m)
  masks.flatMap (fun l => (masks.filter (good h l)).map (fun r => (l,r)))

theorem no_small_holes : ((List.range 7).drop 1).map goodPairs = [[],[],[],[],[],[]] := by decide

theorem seven_hole_candidates : goodPairs 7 = [(88,114),(104,116),(114,88),(116,104)] := by decide

theorem seven_candidates_use_all :
  (goodPairs 7).all (fun (l,r) => decide (holes 7 l + holes 7 r = 7)) = true := by decide

theorem seven_candidates_full_missing :
  (goodPairs 7).map (fun (l,r) => (missing 14 l l + missing 14 r r, missing 7 l r)) = [(1,1),(1,1),(1,1),(1,1)] := by decide

#print axioms no_small_holes
#print axioms seven_hole_candidates
#print axioms seven_candidates_use_all
#print axioms seven_candidates_full_missing
