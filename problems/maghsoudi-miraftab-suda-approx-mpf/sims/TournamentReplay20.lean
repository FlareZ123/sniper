import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Basic
open Std.Sat Std.Tactic.BVDecide

-- Based on the repository's MPFD4Replay134.lean, with strict header checks.
def loadCNF (p : System.FilePath) : IO (CNF Nat) := do
  let lines := (← IO.FS.readFile p).splitOn "\n"
  let mut clauses := #[]
  let mut header : Option (Nat × Nat) := none
  for raw in lines do
    let line := raw.trimAscii.toString
    if line.isEmpty || line.startsWith "c" then continue
    if line.startsWith "p" then
      if header.isSome then throw (IO.userError "duplicate header")
      match (line.splitOn " ").filter (!·.isEmpty) with
      | ["p", "cnf", a, b] =>
        let some n := a.toNat? | throw (IO.userError "bad variable count")
        let some m := b.toNat? | throw (IO.userError "bad clause count")
        header := some (n, m)
      | _ => throw (IO.userError s!"bad header: {line}")
      continue
    let some (n, _) := header | throw (IO.userError "missing header")
    let mut lits : List (Literal Nat) := []
    let mut done := false
    for s in line.splitOn " " do
      if s.isEmpty then continue
      if done then throw (IO.userError s!"trailing text: {line}")
      let some i := s.toInt? | throw (IO.userError s!"bad literal: {s}")
      if i == 0 then done := true
      else
        if i.natAbs > n then throw (IO.userError s!"out of range: {i}")
        lits := (i.natAbs - 1, i > 0) :: lits
    if !done then throw (IO.userError "missing zero")
    clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  let some (_, m) := header | throw (IO.userError "missing header")
  if clauses.size != m then throw (IO.userError "clause count mismatch")
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  if args.isEmpty then return 2
  let mut total := 0
  let mut actions := 0
  for stem in args do
    let cnf ← loadCNF (stem ++ ".cnf")
    let proof ← LRAT.loadLRATProof (stem ++ ".lrat")
    unless LRAT.check proof cnf do
      IO.eprintln s!"FAIL {stem}"
      return 1
    IO.println s!"PASS {stem}: {proof.size} actions"
    total := total + 1
    actions := actions + proof.size
  IO.println s!"PASS {total} certificates, {actions} LRAT actions"
  return 0
