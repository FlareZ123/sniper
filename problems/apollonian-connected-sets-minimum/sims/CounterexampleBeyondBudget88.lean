set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace BeyondBudget88

def vertices (t : Nat) : List Nat := List.range t

def parents (v : Nat) : List Nat :=
  match v with
  | 0 => []
  | 1 => [0]
  | 2 => [1]
  | 3 => [2]
  | _ => []

def sourceMask (a b : Nat) : Nat :=
  if (parents b).contains a then 0 else 1

def reduceBy (bs : List Nat) (v : Nat) : Nat :=
  bs.foldl (fun x b => if Nat.testBit x (Nat.log2 b) then Nat.xor x b else x) v

def insertBasis (bs : List Nat) (v : Nat) : List Nat :=
  let r := reduceBy bs v
  if r = 0 then bs else
    let p := Nat.log2 r
    (bs.filter (fun b => Nat.log2 b > p)) ++ [r] ++ (bs.filter (fun b => Nat.log2 b < p))

def gf2Rank (xs : List Nat) : Nat := (xs.foldl insertBasis []).length

def weight (m : Nat) : Nat :=
  gf2Rank (if Nat.testBit m 0 then [1] else [])

def pairs (t : Nat) : List (Nat × Nat) :=
  (vertices t).flatMap (fun a =>
    (vertices t).filterMap (fun b =>
      if a < b then some (a, b) else none))

def pathSourceMask (a b : Nat) : Nat := if b - a > 1 then 1 else 0

def pathRankSum (t : Nat) : Nat :=
  (pairs t).foldl (fun acc x => acc + weight (pathSourceMask x.1 x.2)) 0

def mark (i : Nat) : List Nat :=
  match i with
  | 0 => [0]
  | 1 => [1]
  | 2 => [2]
  | 3 => [3]
  | _ => []

def hits (i : Nat) (x : Nat × Nat) : Bool :=
  (mark i).contains x.1 || (mark i).contains x.2

def allHits (x : Nat × Nat) : Bool :=
  (List.range 4).all (fun i => hits i x)

def actualRankSum : Nat :=
  (pairs 4).foldl (fun acc x => acc + if allHits x then weight (sourceMask x.1 x.2) else 0) 0

def bit (m i : Nat) : Bool := (m / (2 ^ i)) % 2 = 1

def atomCount : Nat := 4

def activePositions : Nat := 1

def saturated : Bool :=
  (vertices 4).all (fun v => (parents v).length == min 1 v)

def unionCard (J : Nat) : Nat :=
  (List.range 4).foldl (fun acc i => if bit J i then acc + 1 else acc) 0

def oddCard (J : Nat) : Bool :=
  (List.range 4).foldl (fun acc i => Bool.xor acc (bit J i)) false

def inclusionExclusionRhs : Int :=
  (List.range 16).foldl (fun acc J =>
    let r : Int := pathRankSum (4 - unionCard J)
    acc + if oddCard J then -r else r) 0

theorem graph_is_saturated : saturated = true := by decide

theorem exactly_four_nonempty_membership_atoms : atomCount = 4 := by decide

theorem beyond_regular_sequence_budget : activePositions + atomCount > 3 := by decide

theorem rank_values : weight 0 = 0 ∧ weight 1 = 1 := by decide

theorem actual_zero : actualRankSum = 0 := by decide

theorem path_rank_values :
    pathRankSum 4 = 3 ∧ pathRankSum 3 = 1 ∧
    pathRankSum 2 = 0 ∧ pathRankSum 1 = 0 := by decide

theorem inclusion_exclusion_value : inclusionExclusionRhs = -1 := by decide

theorem proposed_unconditional_multi_mark_bound_fails :
    ¬ ((actualRankSum : Int) ≤ inclusionExclusionRhs) := by
  rw [actual_zero, inclusion_exclusion_value]
  decide

#print axioms graph_is_saturated
#print axioms actual_zero
#print axioms rank_values
#print axioms path_rank_values
#print axioms inclusion_exclusion_value
#print axioms proposed_unconditional_multi_mark_bound_fails

end BeyondBudget88
