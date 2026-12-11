import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide.LRAT

-- Strict DIMACS reader for this generator: one clause per line, zero terminator.
def readDimacs (p : System.FilePath) : IO (CNF Nat) := do
  let s ← IO.FS.readFile p
  let lines := (s.splitOn "\n").filter (fun l => !l.trimAscii.isEmpty)
  let some header := lines.head? | throw (IO.userError "empty DIMACS")
  let ["p", "cnf", nvS, ncS] := header.splitOn " " | throw (IO.userError "bad DIMACS header")
  let some nv := nvS.toNat? | throw (IO.userError "bad variable count")
  let some nc := ncS.toNat? | throw (IO.userError "bad clause count")
  let mut f : CNF Nat := .empty
  for l in lines.drop 1 do
    let toks := l.splitOn " "
    if toks.getLast? != some "0" then throw (IO.userError "missing clause terminator")
    let mut clause : CNF.Clause Nat := .empty
    for t in toks.dropLast do
      let some z := t.toInt? | throw (IO.userError "bad literal")
      if z == 0 || z.natAbs > nv then throw (IO.userError "out of range literal")
      clause := clause.add (z.natAbs - 1) (z > 0)
    f := f.add clause
  if f.clauses.size != nc then throw (IO.userError "bad clause count")
  return f

def main (args : List String) : IO Unit := do
  let [cnf, proof] := args | throw (IO.userError "usage: CheckLRAT54 cnf proof")
  let f ← readDimacs cnf
  let ps ← loadLRATProof proof
  IO.println s!"clauses={f.clauses.size}; LRAT steps={ps.size}"
  if !check ps f then throw (IO.userError "LRAT REJECT")
  IO.println "LRAT ACCEPT"

#print axioms check_sound
