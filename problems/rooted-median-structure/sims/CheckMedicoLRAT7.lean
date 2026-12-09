import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF.Dimacs

open Std.Sat
open Std.Tactic.BVDecide

-- Strict reader for the exact one-clause-per-line DIMACS emitted by the
-- generator. Reject malformed headers, counts, literals and terminators.
def words (s : String) : List String := (s.splitOn " ").filter (· != "")
def parseDimacs (s : String) : Except String (CNF Nat) := do
  let ls := (s.splitOn "\n").filter (· != "")
  let header :: body := ls | throw "empty DIMACS"
  let ["p", "cnf", nv, nc] := words header | throw "bad header"
  let some nv := nv.toNat? | throw "bad variable count"
  let some nc := nc.toNat? | throw "bad clause count"
  if body.length != nc then throw "clause count mismatch"
  let mut cs := #[]
  for line in body do
    let "0" :: rev := (words line).reverse | throw "bad terminator"
    let mut lits : List (Literal Nat) := []
    for tok in rev do
      let some i := tok.toInt? | throw "bad literal"
      if i == 0 || i.natAbs > nv then throw "out of range literal"
      lits := (i.natAbs - 1, i > 0) :: lits
    cs := cs.push (CNF.Clause.ofLiterals lits)
  return ⟨cs⟩

-- Expose the exact checked implication; the concrete large proof evaluation
-- below runs the executable Std checker, not a fully reduced kernel proof.
theorem checked_unsat (cnf : CNF Nat) (cert : Array LRAT.IntAction)
    (ok : LRAT.check cert cnf = true) : cnf.Unsat := LRAT.check_sound cert cnf ok

#print axioms checked_unsat

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let src ← IO.FS.readFile cnfPath
    let cnf ← match parseDimacs src with
      | .ok c => pure c
      | .error e => throw (IO.userError e)
    let cert ← LRAT.loadLRATProof proofPath
    IO.println s!"clauses={cnf.clauses.size} actions={cert.size}"
    if LRAT.check cert cnf then
      IO.println "VERIFIED: Lean Std LRAT.check = true"
      return 0
    else
      IO.println "REJECTED"
      return 1
  | _ => throw (IO.userError "usage: CheckMedicoLRAT7 CNF LRAT")
