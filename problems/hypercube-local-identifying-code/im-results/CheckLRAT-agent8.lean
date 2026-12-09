import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

-- The generated DIMACS uses one complete clause per line and spaces.
def loadDimacs (path : System.FilePath) : IO (CNF Nat) := do
  let str ← IO.FS.readFile path
  let mut cnf := CNF.empty
  for l in str.splitOn "\n" do
    let toks := (l.splitOn " ").filter (· != "")
    if toks.isEmpty || toks.head! == "p" || toks.head! == "c" then continue
    let ints ← toks.mapM fun t => match t.toInt? with
      | some x => pure x
      | none => throw <| IO.userError s!"Bad DIMACS integer {t}"
    if ints.getLast! != 0 then throw <| IO.userError "Clause missing terminator"
    let lits := ints.dropLast.map fun x => (x.natAbs - 1, decide (x > 0))
    cnf := cnf.add (.ofLiterals lits)
  return cnf

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw <| IO.userError "usage: CheckLRAT-agent8.lean input.cnf proof.lrat"
  let cnf ← loadDimacs cnfPath
  let proof ← LRAT.loadLRATProof proofPath
  IO.println s!"CNF clauses: {cnf.clauses.size}; proof actions: {proof.size}"
  let ok := LRAT.check proof cnf
  IO.println s!"Lean LRAT.check = {ok}"
  return if ok then 0 else 1

-- The checker is accompanied by a kernel-proved soundness theorem:
#check LRAT.check_sound
