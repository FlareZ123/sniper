import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

-- Adopt the shared A11 parser/checker pattern, with strict header and counts.
def parseDimacs (s : String) : Except String (CNF Nat) := do
  let mut f := CNF.empty
  let mut header : Option (Nat × Nat) := none
  for l in s.splitOn "\n" do
    let words := (l.splitOn " ").filter (· != "")
    if words.isEmpty || words.head! == "c" then continue
    if words.head! == "p" then
      let ["p", "cnf", n, m] := words | throw "Bad header"
      if header.isSome then throw "Repeated header"
      let some nv := n.toNat? | throw "Bad variable count"
      let some nc := m.toNat? | throw "Bad clause count"
      header := some (nv,nc)
      continue
    let some (nv, _) := header | throw "Missing header"
    let ns : List Int ← words.mapM fun w => match w.toInt? with
      | some n => pure n
      | none => throw s!"Bad DIMACS integer {w}"
    if ns.getLast? != some 0 then throw "Missing clause terminator"
    let body := ns.dropLast
    if body.any (fun n => n == 0 || n.natAbs > nv) then throw "Invalid variable"
    f := f.add (CNF.Clause.ofLiterals (body.map fun n => (n.natAbs - 1, decide (n > 0))))
  let some (_, nc) := header | throw "Missing header"
  if f.clauses.size != nc then throw "Wrong clause count"
  return f

def main (args : List String) : IO Unit := do
  let [cnf, proof] := args | throw (IO.userError "usage: HouseCheckLRAT91 CNF LRAT")
  let input ← IO.FS.readFile cnf
  let f ← IO.ofExcept (parseDimacs input)
  let p ← LRAT.loadLRATProof proof
  unless LRAT.check p f do throw (IO.userError "LRAT rejected")
  IO.println s!"LRAT accepted: {f.clauses.size} clauses; {p.size} proof actions"

#print axioms LRAT.check_sound
