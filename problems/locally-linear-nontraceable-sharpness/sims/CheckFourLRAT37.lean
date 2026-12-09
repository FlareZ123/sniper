import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Basic

open Std.Sat
open Std.Tactic.BVDecide.LRAT

/-- Read the restricted DIMACS emitted by the certificate generator (one clause per line). -/
def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let str ← IO.FS.readFile path
  let lines := str.splitOn "\n"
  let some header := lines.head? | throw (IO.userError "missing header")
  let ["p", "cnf", nv, nc] := header.splitOn " " | throw (IO.userError "invalid header")
  let some n := nv.toNat? | throw (IO.userError "invalid variable count")
  let some m := nc.toNat? | throw (IO.userError "invalid clause count")
  let mut result := CNF.emptyWithCapacity m
  for line in lines.drop 1 do
    let line := line.trimAscii.toString
    if line.isEmpty then continue
    let mut clause : CNF.Clause Nat := .empty
    let mut ended := false
    for tok in line.splitOn " " do
      let some i := tok.toInt? | throw (IO.userError s!"invalid literal {tok}")
      if ended then throw (IO.userError "extra literal after zero")
      if i == 0 then ended := true
      else
        if i.natAbs > n then throw (IO.userError "literal out of range")
        clause := clause.add (i.natAbs - 1) (i > 0)
    if !ended then throw (IO.userError "missing zero terminator")
    result := result.add clause
  if result.clauses.size != m then throw (IO.userError "clause count mismatch")
  return result

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: CheckFourLRAT37 file.cnf file.lrat")
  let cnf ← readCNF cnfPath
  let proof ← loadLRATProof proofPath
  unless check proof cnf do throw (IO.userError "LRAT check FAILED")
  IO.println s!"LRAT check PASS: {cnf.clauses.size} clauses, {proof.size} proof actions"
  return 0

#print axioms check_sound
