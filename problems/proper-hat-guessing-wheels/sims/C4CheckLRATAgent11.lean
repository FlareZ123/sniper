import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

def parseDimacs (s : String) : Except String (CNF Nat) := do
  let mut f := CNF.empty
  for l in s.splitOn "\n" do
    let words := (l.splitOn " ").filter (· != "")
    if words.isEmpty || words.head! == "p" || words.head! == "c" then continue
    let ns : List Int ← words.mapM fun w => match w.toInt? with
      | some n => pure n
      | none => throw s!"Bad DIMACS integer {w}"
    if ns.getLast? != some 0 then throw "Missing clause terminator"
    let body := ns.dropLast
    if body.contains 0 then throw "Interior zero"
    f := f.add (CNF.Clause.ofLiterals (body.map fun n => (n.natAbs - 1, decide (n > 0))))
  return f

def main (args : List String) : IO Unit := do
  let [cnf, proof] := args | throw (IO.userError "usage: CheckLRAT11 CNF LRAT")
  let input ← IO.FS.readFile cnf
  let f ← IO.ofExcept (parseDimacs input)
  let p ← LRAT.loadLRATProof proof
  unless LRAT.check p f do throw (IO.userError "LRAT rejected")
  IO.println s!"LRAT accepted: {f.clauses.size} clauses; {p.size} proof actions"

#print axioms LRAT.check_sound
