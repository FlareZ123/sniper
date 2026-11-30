import Std.Tactic.BVDecide.LRAT
open Std.Sat Std.Tactic.BVDecide

def parseCNF (s : String) : Except String (CNF Nat) := do
  let lines := (s.splitOn "\n").filter fun l => !l.trimAscii.toString.isEmpty
  let some header := lines.head? | throw "missing header"
  let fields := header.splitOn " " |>.filter (· != "")
  let ["p", "cnf", nstr, mstr] := fields | throw "bad header"
  let some n := nstr.toNat? | throw "bad variable count"
  let some m := mstr.toNat? | throw "bad clause count"
  let mut clauses : Array (CNF.Clause Nat) := #[]
  for line in lines.drop 1 do
    let toks := line.splitOn " " |>.filter (· != "")
    let mut clause := CNF.Clause.empty
    let mut terminated := false
    for tok in toks do
      if terminated then throw "token after clause terminator"
      let some i := tok.toInt? | throw "non-integer literal"
      if i == 0 then terminated := true
      else
        if i.natAbs > n then throw "out of range literal"
        clause := clause.add (i.natAbs - 1) (i > 0)
    unless terminated do throw "unterminated clause"
    clauses := clauses.push clause
  unless clauses.size == m do throw "clause count mismatch"
  return ⟨clauses⟩

-- If the library's verified checker accepts the parsed CNF and proof,
-- check_sound supplies the mathematical UNSAT implication.
#check LRAT.check_sound

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: rotation_lrat CNF LRAT")
  let cnf ← IO.ofExcept (parseCNF (← IO.FS.readFile cnfPath))
  let proof ← LRAT.loadLRATProof proofPath
  IO.println s!"CNF clauses {cnf.clauses.size}, LRAT actions {proof.size}"
  if LRAT.check proof cnf then
    IO.println "LRAT VERIFIED"
    return 0
  else
    IO.eprintln "LRAT REJECTED"
    return 1
