import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF.Basic

open Std.Sat

private def loadCNF (path : System.FilePath) : IO (CNF Nat) := do
  let source ← IO.FS.readFile path
  let mut clauses : Array (CNF.Clause Nat) := #[]
  for line in source.splitOn "\n" do
    let line := line.trimAscii.toString
    if line.isEmpty || line.startsWith "c" || line.startsWith "p" then continue
    let mut lits : List (Nat × Bool) := []
    for tok in line.splitOn " " do
      if tok.isEmpty then continue
      let some i := tok.toInt? | throw <| IO.userError s!"invalid DIMACS int {tok}"
      if i == 0 then break
      lits := (i.natAbs - 1, i > 0) :: lits
    clauses := clauses.push <| CNF.Clause.ofLiterals lits.reverse
  return ⟨clauses⟩

-- Executable checks the entire literal DIMACS and LRAT proof.
def main (args : List String) : IO Unit := do
  let [cnfPath, proofPath] := args | throw <| IO.userError "usage: Mask594LRAT33 CNF LRAT"
  let cnf ← loadCNF cnfPath
  let proof ← Std.Tactic.BVDecide.LRAT.loadLRATProof proofPath
  unless Std.Tactic.BVDecide.LRAT.check proof cnf do
    throw <| IO.userError "Lean LRAT check failed"
  IO.println s!"PASS Lean Std.LRAT: {cnf.clauses.size} clauses, {proof.size} steps"
