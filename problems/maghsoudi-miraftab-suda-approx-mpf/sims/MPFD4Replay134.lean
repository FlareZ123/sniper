import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Sat.CNF.Basic
open Std.Sat Std.Tactic.BVDecide

def loadCNF (p : System.FilePath) : IO (CNF Nat) := do
  let lines := (← IO.FS.readFile p).splitOn "\n"
  let mut clauses := #[]
  for line in lines do
    let line := line.trimAscii.toString
    if line.isEmpty || line.startsWith "c" || line.startsWith "p" then continue
    let mut lits : List (Literal Nat) := []
    let mut done := false
    for s in line.splitOn " " do
      if s.isEmpty then continue
      if done then throw (IO.userError s!"trailing text: {line}")
      let some i := s.toInt? | throw (IO.userError s!"bad literal: {s}")
      if i == 0 then done := true
      else lits := (i.natAbs - 1, i > 0) :: lits
    if !done then throw (IO.userError "missing zero")
    clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  let mut total := 0
  let mut actions := 0
  for stem in args do
    let cnf ← loadCNF (stem ++ ".cnf")
    let proof ← LRAT.loadLRATProof (stem ++ ".lrat")
    unless LRAT.check proof cnf do
      IO.eprintln s!"FAIL {stem}"
      return 1
    total := total + 1
    actions := actions + proof.size
  IO.println s!"PASS {total} certificates, {actions} LRAT actions"
  return 0
