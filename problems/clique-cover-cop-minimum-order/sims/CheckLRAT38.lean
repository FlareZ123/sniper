import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF.Dimacs

open Std.Sat Std.Tactic.BVDecide

/-- Parse our exact DIMACS dialect (one terminated clause per line). Reject
malformed headers, out-of-range literals, noninteger tokens and count errors. -/
def parseCNF (s : String) : Except String (CNF Nat) := do
  let lines := (s.splitOn "\n").filter (fun l => !l.trimAscii.toString.isEmpty)
  let header :: rest := lines | throw "empty input"
  let ["p", "cnf", nv, nc] := (header.splitOn " ").filter (!·.isEmpty) | throw "bad header"
  let some nv := nv.toNat? | throw "bad variable count"
  let some nc := nc.toNat? | throw "bad clause count"
  if rest.length != nc then throw "clause count mismatch"
  let mut clauses := #[]
  for line in rest do
    let toks := (line.splitOn " ").filter (!·.isEmpty)
    let "0" :: body := toks.reverse | throw "missing clause terminator"
    let mut clause : CNF.Clause Nat := .empty
    for tok in body.reverse do
      let some i := tok.toInt? | throw "bad integer"
      if i == 0 || i.natAbs > nv then throw "literal outside header range"
      clause := clause.add (i.natAbs - 1) (i > 0)
    clauses := clauses.push clause
  return ⟨clauses⟩

-- The exact library theorem: successful check entails logical unsatisfiability.
theorem verified_unsat (p : Array LRAT.IntAction) (f : CNF Nat)
    (h : LRAT.check p f = true) : f.Unsat := LRAT.check_sound p f h
#print axioms verified_unsat

def main (args : List String) : IO Unit := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: CheckLRAT38 CNF LRAT")
  let cnf ← IO.ofExcept (parseCNF (← IO.FS.readFile cnfPath))
  let cert ← IO.ofExcept (LRAT.parseLRATProof (← IO.FS.readBinFile proofPath))
  IO.println s!"parsed clauses={cnf.clauses.size} actions={cert.size}"
  if LRAT.check cert cnf then IO.println "Lean Std LRAT.check = true"
  else throw (IO.userError "LRAT verification failed")
