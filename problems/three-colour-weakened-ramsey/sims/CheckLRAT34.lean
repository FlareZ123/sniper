import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Dimacs
open Std.Sat Std.Tactic.BVDecide.LRAT

def loadCNF (path : System.FilePath) : IO (CNF Nat) := do
  let lines := (← IO.FS.readFile path).splitOn "\n"
  let mut clauses := #[]
  let mut header : Option (Nat × Nat) := none
  for l in lines do
    let words := (l.splitOn " ").filter (· != "")
    match words with
    | [] => pure ()
    | "c" :: _ => pure ()
    | ["p", "cnf", n, m] =>
      let some nv := n.toNat? | throw (IO.userError "bad variable count")
      let some nc := m.toNat? | throw (IO.userError "bad clause count")
      if header.isSome then throw (IO.userError "duplicate header")
      header := some (nv,nc)
    | _ =>
      let some (nv,_) := header | throw (IO.userError "missing header")
      let mut lits : List (Literal Nat) := []
      let mut terminated := false
      for s in words do
        if terminated then throw (IO.userError "tokens after clause terminator")
        let some i := s.toInt? | throw (IO.userError "bad literal")
        if i = 0 then terminated := true
        else
          if i.natAbs > nv then throw (IO.userError "variable outside header")
          lits := (i.natAbs-1, decide (i > 0)) :: lits
      if !terminated then throw (IO.userError "missing clause terminator")
      clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  let some (_,nc) := header | throw (IO.userError "no header")
  if clauses.size != nc then throw (IO.userError "clause count mismatch")
  return ⟨clauses⟩

def main (args : List String) : IO Unit := do
  let [cnfPath,lratPath] := args | throw (IO.userError "usage: CheckLRAT34.lean CNF LRAT")
  let cnf ← loadCNF cnfPath
  let proof ← loadLRATProof lratPath
  if check proof cnf then
    IO.println s!"PASS: {cnf.clauses.size} clauses, {proof.size} LRAT actions"
  else throw (IO.userError "LRAT check rejected")

#print axioms check_sound
