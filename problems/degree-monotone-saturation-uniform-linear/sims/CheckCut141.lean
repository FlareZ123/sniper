import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

def parseCNF (s : String) : Except String (CNF Nat) := do
  let mut clauses := #[]
  let mut header : Option (Nat × Nat) := none
  for l in s.splitOn "\n" do
    let ts := (l.trimAscii.toString.splitOn " ").filter (· != "")
    if ts.isEmpty || ts.head! == "c" then continue
    if ts.head! == "p" then
      match ts with
      | ["p", "cnf", nv, nc] =>
        if header.isSome then throw "duplicate header"
        let some v := nv.toNat? | throw "bad var count"
        let some c := nc.toNat? | throw "bad clause count"
        header := some (v,c)
      | _ => throw "bad header"
    else
      let some (nv, _) := header | throw "missing header"
      if ts.getLast! != "0" then throw "missing zero"
      let mut lits := []
      for t in ts.dropLast do
        let some i := t.toInt? | throw "bad literal"
        if i == 0 || i.natAbs > nv then throw "literal outside range"
        lits := (i.natAbs - 1, decide (i > 0)) :: lits
      clauses := clauses.push (CNF.Clause.ofLiterals lits.reverse)
  let some (_, nc) := header | throw "missing header"
  if clauses.size != nc then throw "clause count mismatch"
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let cs ← IO.FS.readFile cnf
    let ps ← IO.FS.readBinFile proof
    match parseCNF cs, LRAT.parseLRATProof ps with
    | .ok c, .ok p =>
      if LRAT.check p c then
        IO.println s!"PASS {c.clauses.size} clauses, {p.size} LRAT actions"
        return 0
      else
        IO.eprintln "LRAT verification failed"
        return 1
    | .error e, _ | _, .error e =>
      IO.eprintln e
      return 1
  | _ =>
    IO.eprintln "usage: CheckCut141 file.cnf file.lrat"
    return 2
