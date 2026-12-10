import Std.Tactic.BVDecide.LRAT
open Std.Sat Std.Tactic.BVDecide

def parseDimacs (s : String) : Except String (CNF Nat) := do
  let mut formula : CNF Nat := .empty
  let mut clause : CNF.Clause Nat := .empty
  let mut header : Option (Nat × Nat) := none
  for line in s.splitOn "\n" do
    let toks := (line.splitOn " ").filter (· != "")
    match toks with
    | [] => pure ()
    | "c" :: _ => pure ()
    | ["p", "cnf", n, m] =>
      if header.isSome then throw "duplicate header"
      let some nv := n.toNat? | throw "bad variable count"
      let some nc := m.toNat? | throw "bad clause count"
      header := some (nv,nc)
      formula := .emptyWithCapacity nc
    | _ =>
      let some (nv, _) := header | throw "missing header"
      for tok in toks do
        let some lit := tok.toInt? | throw s!"bad literal {tok}"
        if lit == 0 then
          formula := formula.add clause
          clause := .empty
        else
          if lit.natAbs > nv then throw "variable out of range"
          clause := clause.add (lit.natAbs - 1) (lit > 0)
  let some (_, nc) := header | throw "missing header"
  if clause.size != 0 then throw "unterminated clause"
  if formula.clauses.size != nc then throw "clause count mismatch"
  return formula

def main (args : List String) : IO UInt32 := do
  let [cnfPath, proofPath] := args | throw (IO.userError "usage: CheckLRAT <cnf> <lrat>")
  let txt ← IO.FS.readFile cnfPath
  let cnf ← match parseDimacs txt with
    | .ok f => pure f
    | .error e => throw (IO.userError e)
  let proof ← LRAT.loadLRATProof proofPath
  if LRAT.check proof cnf then
    IO.println s!"LRAT ACCEPT: {cnf.clauses.size} clauses, {proof.size} steps"
    return 0
  else
    IO.println "LRAT REJECT"
    return 1
