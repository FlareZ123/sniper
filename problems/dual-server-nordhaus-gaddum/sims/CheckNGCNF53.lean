import Std.Tactic.BVDecide.LRAT
import Std.Sat.CNF
open Std.Sat
open Std.Tactic.BVDecide

def req {α : Type} (x : Option α) (err : String) : Except String α :=
  match x with | some v => .ok v | none => .error err

def parseDimacs (s : String) : Except String (CNF Nat) := do
  let mut clauses : Array (CNF.Clause Nat) := #[]
  let mut vars := 0
  let mut expected := 0
  let mut gotHeader := false
  let mut clause : CNF.Clause Nat := .empty
  let lines : List String := String.splitOn s "\n"
  for l in lines do
    let parts : List String := String.splitOn l " "
    let ts : List String := List.filter (fun t => t != "") parts
    if ts.isEmpty || List.head? ts == some "c" then continue
    if ts.head? == some "p" then
      if gotHeader then throw "duplicate header"
      match ts with
      | ["p", "cnf", v, c] =>
        vars ← req v.toNat? "bad variable count"
        expected ← req c.toNat? "bad clause count"
        gotHeader := true
      | _ => throw "bad header"
    else
      if !gotHeader then throw "missing header"
      for t in ts do
        let z ← req t.toInt? "bad literal"
        if z == 0 then
          clauses := clauses.push clause
          clause := .empty
        else
          if z.natAbs > vars then throw "literal out of range"
          clause := clause.add (z.natAbs-1) (z > 0)
  if !gotHeader || clauses.size != expected || clause.size != 0 then throw "bad clause count or terminator"
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let c ← IO.FS.readFile cnf
    let p ← IO.FS.readBinFile proof
    match parseDimacs c, LRAT.parseLRATProof p with
    | .ok f, .ok pr =>
      IO.println s!"parsed clauses={f.clauses.size} actions={pr.size}"
      let ok := LRAT.check pr f
      IO.println s!"Lean LRAT.check = {ok}"
      return if ok then 0 else 1
    | .error e, _ => IO.eprintln e; return 2
    | _, .error e => IO.eprintln e; return 3
  | _ => IO.eprintln "usage: CheckCNF cnf proof"; return 4
