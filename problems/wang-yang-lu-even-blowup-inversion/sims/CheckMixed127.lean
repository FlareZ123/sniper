import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Basic

open Std.Sat
open Std.Tactic.BVDecide

-- Strict one-clause-per-line parser for the DIMACS emitted by the pinned C++ solver.
-- DIMACS identifiers are one-based; the Lean CNF atoms are zero-based.
def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let input ← IO.FS.readFile path
  let mut header : Option (Nat × Nat) := none
  let mut formula : CNF Nat := CNF.empty
  for raw in input.splitOn "\n" do
    let line := raw.trimAscii.toString
    if line.isEmpty || line.startsWith "c " then continue
    let words := (line.splitOn " ").filter (· != "")
    if header.isNone then
      match words with
      | ["p", "cnf", n, m] =>
        match n.toNat?, m.toNat? with
        | some a, some b =>
          header := some (a,b)
          formula := CNF.emptyWithCapacity b
        | _, _ => throw (IO.userError "bad DIMACS header integers")
      | _ => throw (IO.userError "bad DIMACS header")
    else
      let some (n, _) := header | throw (IO.userError "missing header")
      let mut clause : CNF.Clause Nat := CNF.Clause.empty
      let mut ended := false
      for w in words do
        if ended then throw (IO.userError "tokens after clause terminator")
        let some v := w.toInt? | throw (IO.userError "bad literal")
        if v == 0 then ended := true
        else
          if v.natAbs > n then throw (IO.userError "literal outside header range")
          clause := clause.add (v.natAbs - 1) (v > 0)
      if !ended then throw (IO.userError "missing clause terminator")
      formula := formula.add clause
  let some (_, m) := header | throw (IO.userError "missing DIMACS header")
  if formula.clauses.size != m then throw (IO.userError "DIMACS clause count mismatch")
  return formula

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let cnf ← readCNF cnfPath
    let proof ← LRAT.loadLRATProof proofPath
    IO.println s!"checking {cnf.clauses.size} clauses, {proof.size} LRAT steps"
    if LRAT.check proof cnf then
      IO.println "LRAT CHECK PASS (Std.Tactic.BVDecide.LRAT.check_sound)"
      return 0
    else
      IO.eprintln "LRAT CHECK FAIL"
      return 1
  | _ => IO.eprintln "usage: CheckMixed127 CNF LRAT"; return 2

#print axioms LRAT.check_sound
