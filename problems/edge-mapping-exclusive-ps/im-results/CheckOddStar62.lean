import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std

open Std.Sat Std.Tactic.BVDecide.LRAT

def getOrThrow {α : Type} (x : Option α) (err : String) : IO α :=
  match x with
  | some a => pure a
  | none => throw (IO.userError err)

def parseDimacs (s : String) : IO (CNF Nat) := do
  let mut clauses : Array (CNF.Clause Nat) := #[]
  let mut clause : CNF.Clause Nat := .empty
  let mut pending := false
  let mut count : Option Nat := none
  let mut bound := 0
  for l in s.splitOn "\n" do
    let words := (l.splitOn " ").filter (· != "")
    match words with
    | [] => pure ()
    | "c" :: _ => pure ()
    | ["p", "cnf", a, b] =>
      if count.isSome then throw (IO.userError "duplicate header")
      bound ← getOrThrow a.toNat? "variable bound"
      count := some (← getOrThrow b.toNat? "clause count")
    | xs =>
      if count.isNone then throw (IO.userError "missing header")
      for w in xs do
        let z ← getOrThrow w.toInt? s!"invalid literal {w}"
        if z == 0 then
          clauses := clauses.push clause
          clause := .empty
          pending := false
        else
          if z.natAbs > bound then throw (IO.userError "literal out of bounds")
          clause := clause.add (z.natAbs - 1) (z > 0)
          pending := true
  if pending || count != some clauses.size then
    throw (IO.userError "invalid clause count or unterminated clause")
  return ⟨clauses⟩

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let c ← parseDimacs (← IO.FS.readFile cnf)
    let p ← loadLRATProof proof
    let ok := check p c
    IO.println s!"clauses={c.clauses.size} actions={p.size} LRAT={ok}"
    return if ok then 0 else 1
  | _ => throw (IO.userError "usage: CheckOddStar62 file.cnf file.lrat")
