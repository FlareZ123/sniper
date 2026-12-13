import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide.LRAT

def parseCNF (path : System.FilePath) : IO (CNF Nat) := do
  let txt ← IO.FS.readFile path
  let lines := txt.splitOn "\n"
  let ["p", "cnf", nv, nc] := lines.head!.splitOn " " | throw (IO.userError "bad DIMACS header")
  let some nv := nv.toNat? | throw (IO.userError "bad variable count")
  let some nc := nc.toNat? | throw (IO.userError "bad clause count")
  let mut clauses : Array (CNF.Clause Nat) := #[]
  for line in lines.tail! do
    if line.isEmpty then continue
    let toks := line.splitOn " "
    if toks.getLast? != some "0" then throw (IO.userError "missing end-of-clause zero")
    let mut clause : CNF.Clause Nat := .empty
    for tok in toks.dropLast do
      let some i := tok.toInt? | throw (IO.userError "bad literal")
      if i == 0 || i.natAbs > nv then throw (IO.userError "literal out of range")
      clause := clause.add (i.natAbs - 1) (i > 0)
    clauses := clauses.push clause
  if clauses.size != nc then throw (IO.userError "wrong clause count")
  return ⟨clauses⟩

def main (args : List String) : IO Unit := do
  let [cnf, proof] := args | throw (IO.userError "usage: CheckLRAT85 <cnf> <lrat>")
  let f ← parseCNF cnf
  let p ← loadLRATProof proof
  if check p f then
    IO.println s!"PASS: Lean Std LRAT.check accepted; clauses={f.clauses.size} actions={p.size}"
  else
    throw (IO.userError "Lean LRAT.check rejected the certificate")

#print axioms Std.Tactic.BVDecide.LRAT.check_sound
