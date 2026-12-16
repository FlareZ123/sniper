import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser

open Std.Sat Std.Tactic.BVDecide.LRAT

/-- Parse exactly the one-clause-per-line DIMACS format emitted by the generator.
    Lean LRAT uses atoms zero-based; DIMACS variable i denotes atom i-1. -/
def loadDIMACS (path : System.FilePath) : IO (CNF Nat) := do
  let lines := (← IO.FS.readFile path).splitOn "\n"
  let mut f : CNF Nat := .empty
  let mut hdr : Option (Nat × Nat) := none
  for l in lines do
    let toks := (l.trimAscii.toString.splitOn " ").filter (· != "")
    if toks.isEmpty then continue
    if toks.head? == some "c" then continue
    if toks.head? == some "p" then
      if hdr.isSome then throw <| IO.userError "duplicate header"
      match toks with
      | ["p", "cnf", nv, nc] =>
        match nv.toNat?, nc.toNat? with
        | some v, some c => hdr := some (v,c)
        | _,_ => throw <| IO.userError "bad header integer"
      | _ => throw <| IO.userError "bad header"
    else
      let some (nv, _) := hdr | throw <| IO.userError "missing header"
      if toks.getLast? != some "0" then throw <| IO.userError "missing terminator"
      let mut cl : CNF.Clause Nat := .empty
      for s in toks.dropLast do
        let some i := s.toInt? | throw <| IO.userError "bad literal"
        if i == 0 || i.natAbs > nv then throw <| IO.userError "out of range literal"
        cl := cl.add (i.natAbs - 1) (i > 0)
      f := f.add cl
  let some (_, nc) := hdr | throw <| IO.userError "missing header"
  if f.clauses.size != nc then throw <| IO.userError "wrong clause count"
  return f

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let f ← loadDIMACS cnf
    let p ← loadLRATProof proof
    if check p f then
      IO.println s!"VERIFIED LRAT clauses={f.clauses.size} actions={p.size}"
      return 0
    else
      IO.eprintln "LRAT rejected"
      return 1
  | _ =>
    IO.eprintln "usage: StrictLRAT40 CNF LRAT"
    return 2
