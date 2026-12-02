import Std.Tactic.BVDecide.LRAT
open Std.Sat Std.Tactic.BVDecide

def loadCNF (path : System.FilePath) : IO (CNF Nat) := do
  let lines ← IO.FS.lines path
  let mut out : CNF Nat := CNF.empty
  let mut nvars := 0
  let mut nclauses := 0
  let mut header := false
  for l in lines do
    let ws := (l.splitOn " ").filter (· != "")
    if ws.isEmpty then continue
    if ws[0]! == "c" then continue
    if ws[0]! == "p" then
      unless !header && ws.length == 4 && ws[1]! == "cnf" do throw (IO.userError "bad header")
      nvars := ws[2]!.toNat!
      nclauses := ws[3]!.toNat!
      header := true
    else
      unless header && ws.getLast! == "0" do throw (IO.userError "bad clause")
      let mut c : CNF.Clause Nat := CNF.Clause.empty
      for s in ws.dropLast do
        let a := s.toInt!
        unless a != 0 && a.natAbs ≤ nvars do throw (IO.userError "bad literal")
        c := c.add (a.natAbs - 1) (a > 0)
      out := out.add c
  unless header && out.clauses.size == nclauses do throw (IO.userError "wrong clause count")
  return out

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let f ← loadCNF cnf
    let p ← LRAT.loadLRATProof proof
    if LRAT.check p f then
      IO.println s!"LRAT accepted: {f.clauses.size} clauses; {p.size} actions"
      return 0
    else
      IO.eprintln "LRAT rejected"
      return 1
  | _ => return 2
