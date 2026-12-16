import Std.Tactic.BVDecide.LRAT
open Std.Sat
open Std.Tactic.BVDecide.LRAT

def loadCNF (path : System.FilePath) : IO (CNF Nat) := do
  let s ← IO.FS.readFile path
  let lines := s.splitOn "\n"
  let mut cs : Array (CNF.Clause Nat) := #[]
  let mut expected : Nat := 0
  let mut maxVar : Nat := 0
  for l in lines do
    let ws := (l.splitOn " ").filter (· != "")
    if ws.isEmpty then continue
    if ws.head! == "c" then continue
    if ws.head! == "p" then
      match ws with
      | ["p", "cnf", a, b] =>
        maxVar ← a.toNat?.getDM (throw (IO.userError "header vars"))
        expected ← b.toNat?.getDM (throw (IO.userError "header clauses"))
      | _ => throw (IO.userError "bad header")
      continue
    let mut c : CNF.Clause Nat := .empty
    let mut ended := false
    for w in ws do
      let i ← w.toInt?.getDM (throw (IO.userError "bad literal"))
      if ended then throw (IO.userError "trailing literal")
      if i == 0 then ended := true
      else
        if i.natAbs > maxVar then throw (IO.userError "out of range")
        c := c.add (i.natAbs - 1) (i > 0)
    if !ended then throw (IO.userError "unterminated clause")
    cs := cs.push c
  if cs.size != expected then throw (IO.userError "clause count mismatch")
  return ⟨cs⟩

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let f ← loadCNF cnf
    let p ← loadLRATProof proof
    IO.println s!"clauses={f.clauses.size} actions={p.size}"
    if check p f then
      IO.println "Lean Std LRAT checker ACCEPTED (check_sound proves unsat)"
      return 0
    else
      IO.eprintln "Lean LRAT checker REJECTED"
      return 1
  | _ => return 2
