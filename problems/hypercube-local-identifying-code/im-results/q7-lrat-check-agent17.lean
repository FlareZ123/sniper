import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

def parseCNF (s : String) : Except String (CNF Nat) := do
  let mut clauses : Array (CNF.Clause Nat) := #[]
  for line in s.splitOn "\n" do
    let line := line.trimAscii.toString
    if line.isEmpty || line.startsWith "c" || line.startsWith "p" then continue
    let words := (line.splitOn " ").filter (· != "")
    let mut lits : List (Literal Nat) := []
    let mut done_ := false
    for w in words do
      let some i := w.toInt? | throw s!"invalid integer {w}"
      if done_ then throw "literal after terminating zero"
      if i == 0 then done_ := true
      else lits := (i.natAbs - 1, i > 0) :: lits
    if !done_ then throw "unterminated clause"
    clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let cnfText ← IO.FS.readFile cnfPath
    match parseCNF cnfText with
    | .error e => throw (IO.userError e)
    | .ok cnf =>
      let proof ← LRAT.loadLRATProof proofPath
      if h : LRAT.check proof cnf then
        let _ : cnf.Unsat := LRAT.check_sound proof cnf h
        IO.println s!"LRAT checked: {cnf.clauses.size} clauses, {proof.size} steps"
        return 0
      else
        IO.eprintln "LRAT check failed"
        return 1
  | _ => return 2
