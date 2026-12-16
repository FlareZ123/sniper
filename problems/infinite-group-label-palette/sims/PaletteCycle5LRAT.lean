import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Dimacs
open Std.Sat
open Std.Tactic.BVDecide

-- The generated DIMACS is a header followed by one complete clause per line.
-- LRAT.check_sound establishes the soundness of the checker; the CNF
-- counterexample encoding and its completeness are explained in the proof.
def parseCNF (s : String) : IO (CNF Nat) := do
  let mut clauses := #[]
  for line in (s.splitOn "\n").drop 1 do
    let words := (line.splitOn " ").filter (· != "")
    if words.isEmpty then continue
    let mut lits := []
    for w in words do
      let some i := w.toInt? | throw (IO.userError s!"bad literal {w}")
      if i != 0 then lits := (i.natAbs - 1, decide (i > 0)) :: lits
    clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  return ⟨clauses⟩

def main (args : List String) : IO Unit := do
  let [dir] := args | throw (IO.userError "usage: lean --run PaletteCycle5LRAT.lean directory")
  for n in [4,5] do
    for i in List.range 13 do
      let stem := s!"{dir}/{n}-{i}"
      let cnf ← parseCNF (← IO.FS.readFile (stem ++ ".cnf"))
      let proof ← LRAT.loadLRATProof (stem ++ ".lrat")
      if LRAT.check proof cnf then
        IO.println s!"PASS {n}-{i}: {cnf.clauses.size} clauses, {proof.size} steps"
      else throw (IO.userError s!"FAIL {n}-{i}")
