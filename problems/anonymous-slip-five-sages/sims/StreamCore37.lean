import Std.Tactic.BVDecide.LRAT.Internal
import Std.Tactic.BVDecide.LRAT.Parser
import Std
open Std.Sat Std.Tactic.BVDecide.LRAT
open Std.Tactic.BVDecide.LRAT.Internal

namespace StreamCore37

def convertClause (clause : Array Int) : CNF.Clause Nat :=
  .ofLiterals <| clause.toList.filterMap fun i =>
    if i > 0 then some (i.natAbs - 1, true)
    else if i < 0 then some (i.natAbs - 1, false)
    else none

-- .ok none: a validated empty-clause addition. .ok (some s'): continue.
def step (s : State) (a : IntAction) : Except String (Option State) :=
  match a with
  | .addEmpty id hints =>
    if id != s.formula.size + 1 then .error "nonconsecutive addition"
    else if s.checkEmpty hints then .ok none else .error "empty check"
  | .addRup id c hints =>
    if id != s.formula.size + 1 then .error "nonconsecutive addition"
    else let cl := convertClause c
         if s.checkRup cl hints then .ok (some (s.add cl)) else .error "RUP check"
  | .addRat id c p hints rats =>
    if id != s.formula.size + 1 then .error "nonconsecutive addition"
    else let cl := convertClause c
         if s.checkRat cl ⟨p.1-1,p.2⟩ hints rats then .ok (some (s.add cl)) else .error "RAT check"
  | .del ids => .ok (some (s.deleteMany ids))

def Safe (s : State) (r : Except String (Option State)) : Prop :=
  match r with
  | .ok none => s.toCNF.Unsat
  | .ok (some s') => s'.toCNF.Unsat → s.toCNF.Unsat
  | .error _ => True

theorem step_sound (s : State) (a : IntAction) : Safe s (step s a) := by
  cases a with
  | addEmpty id hints =>
    simp only [step]
    split
    · trivial
    split
    next h =>
      apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
      exact State.entails_clause_empty_of_checkEmpty h
    · trivial
  | addRup id c hints =>
    simp only [step]
    split
    · trivial
    split
    next h =>
      intro hu
      apply CNF.unsat_of_entails_unsat (h1 := hu)
      apply State.entails_add_of_entails_clause
      exact State.entails_clause_of_checkRup h
    · trivial
  | addRat id c p hints rats =>
    simp only [step]
    split
    · trivial
    split
    next h =>
      intro hu
      apply CNF.unsat_of_forall_exists
      intro a ha
      exact State.unsat_of_unsat_of_checkRat h ha
      exact hu
    · trivial
  | del ids =>
    simp only [step, Safe]
    intro hu
    exact CNF.unsat_of_entails_unsat (h1 := hu) State.entails_deleteMany

def run (s : State) : List IntAction → Except String (Option State)
  | [] => .ok (some s)
  | a::as => match step s a with
    | .error e => .error e
    | .ok none => .ok none
    | .ok (some t) => run t as

theorem run_sound (s : State) (as : List IntAction) : Safe s (run s as) := by
  induction as generalizing s with
  | nil => simp [run, Safe]
  | cons a as ih =>
    simp only [run]
    have hs := step_sound s a
    cases h : step s a with
    | error e => simp [Safe]
    | ok x =>
      cases x with
      | none => simpa [h, Safe] using hs
      | some t =>
        have ht : t.toCNF.Unsat → s.toCNF.Unsat := by simpa [h, Safe] using hs
        have hr := ih t
        change Safe s (run t as)
        cases h2 : run t as with
        | error e => simp [Safe]
        | ok y =>
          cases y with
          | none => exact ht (by simpa [h2, Safe] using hr)
          | some u => exact fun hu => ht ((by simpa [h2, Safe] using hr : u.toCNF.Unsat → t.toCNF.Unsat) hu)

-- A composition of validated chunks, preserving the original CNF implication.
def runChunks (s : State) : List (List IntAction) → Except String (Option State)
  | [] => .ok (some s)
  | as::rest => match run s as with
    | .error e => .error e
    | .ok none => .ok none
    | .ok (some t) => runChunks t rest

theorem chunks_sound (s : State) (chunks : List (List IntAction)) : Safe s (runChunks s chunks) := by
  induction chunks generalizing s with
  | nil => simp [runChunks, Safe]
  | cons as rest ih =>
    simp only [runChunks]
    have hs := run_sound s as
    cases h : run s as with
    | error e => simp [Safe]
    | ok x =>
      cases x with
      | none => simpa [h, Safe] using hs
      | some t =>
        have ht : t.toCNF.Unsat → s.toCNF.Unsat := by simpa [h, Safe] using hs
        have hr := ih t
        change Safe s (runChunks t rest)
        cases h2 : runChunks t rest with
        | error e => simp [Safe]
        | ok y =>
          cases y with
          | none => exact ht (by simpa [h2, Safe] using hr)
          | some u => exact fun hu => ht ((by simpa [h2, Safe] using hr : u.toCNF.Unsat → t.toCNF.Unsat) hu)

theorem checked_chunks_unsat (f : CNF Nat) (chunks : List (List IntAction))
    (h : runChunks (State.ofCNF f) chunks = .ok none) : f.Unsat := by
  have hs := chunks_sound (State.ofCNF f) chunks
  simpa [h, Safe] using hs

#print axioms checked_chunks_unsat
#print axioms step_sound
#print axioms run_sound
end StreamCore37

-- Streaming IO: splitting is done only at a complete LRAT action boundary.
-- Each chunk is parsed by the library parser; validation uses the proved core.
namespace StreamCore37

def binaryBoundary (b : ByteArray) : Nat := Id.run do
  let mut last := 0
  let mut left := 0
  for i in [:b.size] do
    let c := b.get! i
    if left == 0 then
      if c == 'a'.toUInt8 then left := 2
      else if c == 'd'.toUInt8 then left := 1
      else return last
    else if c == 0 then
      left := left - 1
      if left == 0 then last := i + 1
  return last

def textBoundary (b : ByteArray) : Nat := Id.run do
  let mut last := 0
  for i in [:b.size] do
    if b.get! i == '\n'.toUInt8 then last := i + 1
  return last

partial def stream (h : IO.FS.Handle) (s : State) (pending : ByteArray)
    (binary : Bool) (n : Nat) : IO UInt32 := do
  let more ← h.read (1024*1024)
  let input := pending ++ more
  if input.isEmpty then
    IO.eprintln "FAIL no validated empty clause"
    return 1
  let k := if binary then binaryBoundary input else textBoundary input
  let k := if more.isEmpty then input.size else k
  if k == 0 then stream h s input binary n
  else
    match parseLRATProof (input.extract 0 k) with
    | .error e => throw (IO.userError s!"parse error after {n} actions: {e}")
    | .ok actions =>
      match run s actions.toList with
      | .error e => throw (IO.userError s!"check error after {n} actions: {e}")
      | .ok none =>
        IO.println s!"PASS streaming, at most {n+actions.size} actions"
        return 0
      | .ok (some t) => stream h t (input.extract k input.size) binary (n+actions.size)

def readCNF (path : System.FilePath) : IO (CNF Nat) := do
  let s ← IO.FS.readFile path
  let lines := (s.splitOn "\n").filter (· != "")
  let header := lines.head!.splitOn " "
  if header.length != 4 || header[0]! != "p" || header[1]! != "cnf" then
    throw (IO.userError "bad DIMACS header")
  let some nv := header[2]!.toNat? | throw (IO.userError "bad var count")
  let some nc := header[3]!.toNat? | throw (IO.userError "bad clause count")
  let mut clauses := #[]
  for line in lines.tail! do
    let words := (line.splitOn " ").filter (· != "")
    if words.isEmpty || words.getLast! != "0" then
      throw (IO.userError "missing clause terminator")
    let mut clause : CNF.Clause Nat := .empty
    for w in words.dropLast do
      let some i := w.toInt? | throw (IO.userError "bad literal")
      if i == 0 || i.natAbs > nv then throw (IO.userError "invalid literal")
      clause := clause.add (i.natAbs - 1) (i > 0)
    clauses := clauses.push clause
  if clauses.size != nc then throw (IO.userError "incorrect clause count")
  return ⟨clauses⟩


end StreamCore37

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let f ← StreamCore37.readCNF cnf
    IO.FS.withFile proof .read fun h => do
      let first ← h.read 1
      if first.isEmpty then throw (IO.userError "empty proof")
      let binary := first.get! 0 == 'a'.toUInt8 || first.get! 0 == 'd'.toUInt8
      StreamCore37.stream h (State.ofCNF f) first binary 0
  | _ => throw (IO.userError "usage: StreamCore37 <cnf> <lrat>")
