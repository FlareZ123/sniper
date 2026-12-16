import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF.Dimacs
open Std.Sat Std.Tactic.BVDecide

def tokens (s : String) : List String :=
  (s.splitOn " ").filter (· != "")

def parseCNF (text : String) : Except String (CNF Nat) := do
  let lines := (text.splitOn "\n").filter (fun l => l != "" && !(l.startsWith "c"))
  match lines with
  | hdr :: body =>
    match tokens hdr with
    | ["p", "cnf", nv, nc] =>
      let some nv := nv.toNat? | throw "bad variable count"
      let some nc := nc.toNat? | throw "bad clause count"
      if body.length != nc then throw "clause count mismatch"
      let mut cs : Array (CNF.Clause Nat) := #[]
      for line in body do
        let ns : List Int ← (tokens line).mapM (fun t => match t.toInt? with
          | some x => .ok x
          | none => .error "bad literal")
        match ns.reverse with
        | 0 :: rest =>
          let mut c : CNF.Clause Nat := .empty
          for x in rest.reverse do
            if x == 0 || x.natAbs > nv then throw "bad literal range"
            c := c.add (x.natAbs - 1) (x > 0)
          cs := cs.push c
        | _ => throw "clause missing terminator"
      return ⟨cs⟩
    | _ => throw "bad DIMACS header"
  | [] => throw "missing DIMACS header"

def main (args : List String) : IO UInt32 := do
  let [cf,pf] := args | IO.eprintln "Usage: checker formula.cnf certificate.lrat"; return 2
  let cnf ← IO.ofExcept (parseCNF (← IO.FS.readFile cf))
  let proof ← IO.ofExcept (LRAT.parseLRATProof (← IO.FS.readBinFile pf))
  if LRAT.check proof cnf then
    IO.println s!"LRAT VERIFIED {cf} ({cnf.clauses.size} clauses, {proof.size} steps)"
    return 0
  else
    IO.eprintln s!"LRAT REJECTED {cf}"
    return 1

#print axioms LRAT.check_sound
