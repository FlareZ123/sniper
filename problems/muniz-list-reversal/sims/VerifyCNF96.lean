import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
open Std.Sat Std.Tactic.BVDecide

def opt {α : Type} (x : Option α) (err : String) : Except String α :=
  match x with | some v => .ok v | none => .error err

def parseCNF (s : String) : Except String (CNF Nat) := do
  let mut clauses : Array (CNF.Clause Nat) := #[]
  let mut current : CNF.Clause Nat := .empty
  let mut hdr : Option (Nat × Nat) := none
  let mut pending : Bool := false
  for line in s.splitOn "\n" do
    let words := (line.splitOn " ").filter (· != "")
    match words with
    | [] => pure ()
    | "c" :: _ => pure ()
    | ["p", "cnf", nv, nc] =>
      if hdr.isSome then throw "duplicate header"
      hdr := some (← opt nv.toNat? "bad variables", ← opt nc.toNat? "bad clauses")
    | _ =>
      let (nv, _) ← opt hdr "no header"
      for word in words do
        let v ← opt word.toInt? "bad literal"
        if v == 0 then
          clauses := clauses.push current
          current := .empty
          pending := false
        else
          if v.natAbs > nv then throw "literal above header bound"
          current := current.add (v.natAbs - 1) (v > 0)
          pending := true
  let (_, nc) ← opt hdr "missing header"
  if pending || clauses.size != nc then throw "bad clause count"
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnfFile, proofFile] =>
    let cnf ← IO.ofExcept (parseCNF (← IO.FS.readFile cnfFile))
    let proof ← IO.ofExcept (LRAT.parseLRATProof (← IO.FS.readBinFile proofFile))
    if LRAT.check proof cnf then
      return 0
    else
      IO.eprintln s!"LRAT check failed: {cnfFile}"
      return 1
  | _ => IO.eprintln "usage: verify <dimacs> <lrat>"; return 2
