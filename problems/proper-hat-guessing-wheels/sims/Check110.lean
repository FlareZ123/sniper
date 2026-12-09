import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

def parseCNF110 (s : String) : Except String (CNF Nat) := do
  let mut f := CNF.empty
  let mut header : Option (Nat × Nat) := none
  for l in s.splitOn "\n" do
    let words := (l.splitOn " ").filter (· != "")
    if words.isEmpty || words.head! == "c" then continue
    if words.head! == "p" then
      if header.isSome then throw "duplicate header"
      match words with
      | ["p", "cnf", n, m] =>
        match n.toNat?, m.toNat? with
        | some n, some m => header := some (n, m)
        | _, _ => throw "bad header"
      | _ => throw "bad header"
      continue
    let some (n, _) := header | throw "no header"
    let ns : List Int ← words.mapM fun w => match w.toInt? with
      | some x => pure x
      | none => throw s!"Bad DIMACS integer {w}"
    if ns.getLast? != some 0 then throw "Missing clause terminator"
    let body := ns.dropLast
    if body.any (fun x => x == 0 || x.natAbs > n) then throw "Invalid literal"
    f := f.add (CNF.Clause.ofLiterals (body.map fun x => (x.natAbs - 1, decide (x > 0))))
  let some (_, m) := header | throw "no header"
  if f.clauses.size != m then throw "incorrect clause count"
  return f

def main (args : List String) : IO Unit := do
  let [cnf, proof] := args | throw (IO.userError "usage: Check110 CNF LRAT")
  let f ← IO.ofExcept (parseCNF110 (← IO.FS.readFile cnf))
  let p ← LRAT.loadLRATProof proof
  unless LRAT.check p f do throw (IO.userError "LRAT rejected")
  IO.println s!"LRAT accepted: {f.clauses.size} clauses; {p.size} proof actions"

#print axioms LRAT.check_sound
