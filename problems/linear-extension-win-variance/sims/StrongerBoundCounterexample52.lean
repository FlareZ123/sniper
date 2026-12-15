import Std

def predMask (v : Nat) : Nat :=
  match v with
  | 0 => 0 | 1 => 0 | 2 => 10 | 3 => 2 | 4 => 14
  | 5 => 0 | 6 => 1 | 7 => 30 | 8 => 14 | 9 => 111 | _ => 0

def below (v u : Nat) : Bool := Nat.testBit (predMask v) u

def irreflexiveCheck : Bool := (List.range 10).all (fun v => !(below v v))
def transitiveCheck : Bool := (List.range 10).all (fun v =>
  (List.range 10).all (fun u => (List.range 10).all (fun w =>
    if below v u && below u w then below v w else true)))
theorem irreflexive : irreflexiveCheck = true := by decide
theorem transitive : transitiveCheck = true := by decide

def predCount : Nat := ((List.range 10).filter (fun u => below 2 u)).length
def succCount : Nat := ((List.range 10).filter (fun v => below v 2)).length
theorem mark_predecessors : predCount = 2 := by decide
theorem mark_successors : succCount = 4 := by decide
theorem comparable_block_size : 1 + predCount + succCount = 7 := by decide

theorem rank_variance_numerator : 1755 * 37935 - 7965 * 7965 = 3134700 := by decide
theorem variance_identity : 3134700 * 169 = 172 * 1755 * 1755 := by decide
theorem window_identity : 5310 * 39 = 118 * 1755 := by decide
theorem proposed_bound_fails :
    8 * 9 * (1755 * 37935 - 7965 * 7965) > 8 * 3 * 5310 * 1755 := by decide
