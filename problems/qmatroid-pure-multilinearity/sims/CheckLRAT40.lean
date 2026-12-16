import Std.Tactic.BVDecide.LRAT
open Std.Sat Std.Tactic.BVDecide

def loadCNF (path : System.FilePath) : IO (CNF Nat) := do
  let s ← IO.FS.readFile path
  let mut header : Option (Nat × Nat) := none
  let mut f : CNF Nat := CNF.empty
  for l in s.splitOn "\n" do
    let ts := (l.splitOn " ").filter (· != "")
    if ts.isEmpty then continue
    if ts.head? == some "c" then continue
    if let ["p", "cnf", nv, nc] := ts then
      if header.isSome then throw <| IO.userError "duplicate header"
      match nv.toNat?, nc.toNat? with
      | some v, some n => header := some (v,n)
      | _, _ => throw <| IO.userError "bad header"
      continue
    let some (nv, _) := header | throw <| IO.userError "no header"
    let mut clause : CNF.Clause Nat := CNF.Clause.empty
    let mut ended := false
    for tok in ts do
      if ended then throw <| IO.userError "tokens after zero"
      let some i := tok.toInt? | throw <| IO.userError "bad literal"
      if i == 0 then ended := true
      else
        let a := i.natAbs
        if a > nv then throw <| IO.userError "variable outside header"
        clause := clause.add (a - 1) (i > 0)
    if !ended then throw <| IO.userError "unterminated clause"
    f := f.add clause
  let some (_, nc) := header | throw <| IO.userError "no header"
  if f.clauses.size != nc then throw <| IO.userError "wrong clause count"
  return f

def main (args : List String) : IO UInt32 := do
  let [c,p] := args | throw <| IO.userError "usage: CheckLRAT40 CNF LRAT"
  let f ← loadCNF c
  let bytes ← IO.FS.readBinFile p
  match LRAT.parseLRATProof bytes with
  | .error e => throw <| IO.userError e
  | .ok proof =>
    if LRAT.check proof f then return 0
    else
      IO.eprintln "LRAT check failed"
      return 1
