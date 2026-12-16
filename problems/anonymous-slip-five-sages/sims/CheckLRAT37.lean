import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std
open Std.Sat Std.Tactic.BVDecide

-- DIMACS reader for this generator: positive 1-based variables, one clause per line.
def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let s ← IO.FS.readFile path
  let lines := (s.splitOn "\n").filter (· != "")
  let header := lines.head!.splitOn " "
  if header.length != 4 || header[0]! != "p" || header[1]! != "cnf" then
    throw (IO.userError "bad DIMACS header")
  let some nv := header[2]!.toNat? | throw (IO.userError "bad var count")
  let some nc := header[3]!.toNat? | throw (IO.userError "bad clause count")
  let mut clauses := #[]
  for line in lines.tail! do
    let words := (line.splitOn " ").filter (· != "")
    if words.isEmpty || words.getLast! != "0" then
      throw (IO.userError "missing clause terminator")
    let mut clause : CNF.Clause Nat := .empty
    for w in words.dropLast do
      let some i := w.toInt? | throw (IO.userError "bad literal")
      if i == 0 || i.natAbs > nv then throw (IO.userError "invalid literal")
      clause := clause.add (i.natAbs - 1) (i > 0)
    clauses := clauses.push clause
  if clauses.size != nc then throw (IO.userError "incorrect clause count")
  return ⟨clauses⟩

-- A successful Boolean check has a theorem of soundness in Lean's library.
theorem checked_unsat (p : Array LRAT.IntAction) (f : CNF Nat)
    (h : LRAT.check p f = true) : f.Unsat := LRAT.check_sound p f h
#print axioms checked_unsat

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let f ← readCNF cnf
    let p ← LRAT.loadLRATProof proof
    if LRAT.check p f then
      IO.println s!"PASS {f.clauses.size} clauses {p.size} actions"
      return 0
    else
      IO.eprintln "FAIL LRAT"
      return 1
  | _ => throw (IO.userError "usage: CheckLRAT37 <cnf> <lrat>")
