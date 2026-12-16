import Std.Tactic.BVDecide.LRAT
import Lean.Meta.Tactic.BVDecide.LRAT.Trim

open Std.Sat Std.Tactic.BVDecide

def optionExcept (x : Option α) (err : String) : Except String α :=
  match x with | some v => .ok v | none => .error err

def parseCNF (s : String) : Except String (CNF Nat) := do
  let mut result : CNF Nat := CNF.empty
  let mut declaredClauses : Option Nat := none
  let mut declaredVars : Nat := 0
  for line in s.splitOn "\n" do
    let toks := (line.splitOn " ").filter (· != "")
    match toks with
    | [] => pure ()
    | "c" :: _ => pure ()
    | ["p", "cnf", nv, nc] =>
      if declaredClauses.isSome then throw "duplicate header"
      declaredVars ← optionExcept nv.toNat? "bad variable count"
      declaredClauses := some (← optionExcept nc.toNat? "bad clause count")
    | _ =>
      if declaredClauses.isNone then throw "clause before header"
      let mut lits : List (Literal Nat) := []
      let mut terminated := false
      for t in toks do
        if terminated then throw "tokens after clause terminator"
        let n ← optionExcept t.toInt? s!"bad literal {t}"
        if n == 0 then terminated := true
        else
          if n.natAbs > declaredVars then throw "literal out of range"
          lits := (n.natAbs - 1, n > 0) :: lits
      if !terminated then throw "missing clause terminator"
      result := result.add (CNF.Clause.ofLiterals lits.reverse)
  if declaredClauses != some result.clauses.size then throw "clause count mismatch"
  return result

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfPath, proofPath] =>
    let input ← IO.FS.readFile cnfPath
    let cnf ← IO.ofExcept (parseCNF input)
    IO.println s!"loaded CNF {cnf.clauses.size} clauses"
    let proof ← LRAT.loadLRATProof proofPath
    IO.println s!"loaded {proof.size} LRAT actions"
    let trimmed ← IO.ofExcept (Lean.Meta.Tactic.BVDecide.LRAT.trim proof)
    IO.println s!"trimmed to {trimmed.size} actions"
    if LRAT.check trimmed cnf then
      IO.println "PASS: verified LRAT UNSAT certificate"
      return 0
    else
      IO.eprintln "FAIL: LRAT checker rejected certificate"
      return 1
  | _ =>
    IO.eprintln "usage: CheckLRAT <cnf> <lrat>"
    return 2

#print axioms Std.Tactic.BVDecide.LRAT.check_sound
