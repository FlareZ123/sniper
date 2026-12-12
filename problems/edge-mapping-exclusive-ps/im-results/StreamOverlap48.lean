import Std.Tactic.BVDecide.LRAT.Checker
import Std.Tactic.BVDecide.LRAT.Parser
import Std.Tactic.BVDecide.LRAT.Internal.Add
import Std.Tactic.BVDecide.LRAT.Internal.Delete
import Std.Tactic.BVDecide.LRAT.Internal.Rup
import Std.Tactic.BVDecide.LRAT.Internal.Empty
import Std.Tactic.BVDecide.LRAT.Internal.Rat
import Std
open Std.Sat Std.Tactic.BVDecide.LRAT Std.Tactic.BVDecide.LRAT.Internal

namespace StreamLRAT

inductive Result where
  | cont (state : State)
  | done
  | bad

-- A result that preserves the sufficient condition for unsatisfiability.
def Result.Sound (r : Result) (s : State) : Prop :=
  match r with
  | .cont t => t.toCNF.Unsat → s.toCNF.Unsat
  | .done => s.toCNF.Unsat
  | .bad => True

def convertClause (clause : Array Int) : CNF.Clause Nat :=
  .ofLiterals <| clause.toList.filterMap fun int =>
    if int > 0 then some (int.natAbs - 1, true)
    else if int < 0 then some (int.natAbs - 1, false)
    else none

def step (s : State) (a : IntAction) : Result :=
  match a with
  | .addEmpty _ hints => if s.checkEmpty hints then .done else .bad
  | .addRup _ c hints =>
    let c := convertClause c
    if s.checkRup c hints then .cont (s.add c) else .bad
  | .addRat _ c pivot hints rats =>
    let c := convertClause c
    if s.checkRat c (pivot.1 - 1, pivot.2) hints rats then .cont (s.add c) else .bad
  | .del ids => .cont (s.deleteMany ids)

theorem step_sound (s : State) (a : IntAction) : (step s a).Sound s := by
  cases a with
  | addEmpty id hints =>
    simp only [step]
    split
    · rename_i h
      change s.toCNF.Unsat
      apply CNF.unsat_of_entails_clause_unsat (c := .empty) (h1 := by simp)
      exact State.entails_clause_empty_of_checkEmpty h
    · trivial
  | addRup id c hints =>
    simp only [step]
    split
    · rename_i h
      change (s.add (convertClause c)).toCNF.Unsat → s.toCNF.Unsat
      intro hu
      exact CNF.unsat_of_entails_unsat hu (State.entails_add_of_entails_clause (State.entails_clause_of_checkRup h))
    · trivial
  | addRat id c pivot hints rats =>
    simp only [step]
    split
    · rename_i h
      change (s.add (convertClause c)).toCNF.Unsat → s.toCNF.Unsat
      intro hu
      apply CNF.unsat_of_forall_exists
      intro a ha
      exact State.unsat_of_unsat_of_checkRat h ha
      exact hu
    · trivial
  | del ids =>
    change (s.deleteMany ids).toCNF.Unsat → s.toCNF.Unsat
    intro hu
    exact CNF.unsat_of_entails_unsat hu State.entails_deleteMany

def consume (s : State) : List IntAction → Result
  | [] => .cont s
  | a :: as => match step s a with
    | .cont t => consume t as
    | .done => .done
    | .bad => .bad

theorem consume_sound (s : State) (as : List IntAction) : (consume s as).Sound s := by
  induction as generalizing s with
  | nil => exact fun h => h
  | cons a as ih =>
    simp only [consume]
    have hs := step_sound s a
    cases h : step s a with
    | cont t =>
      rw [h] at hs
      have ht := ih t
      cases h' : consume t as <;> rw [h'] at ht <;> simp only [Result.Sound] at hs ht <;> simp only [h', Result.Sound]
      · exact fun hu => hs (ht hu)
      · exact hs ht
    | done => simpa only [h, Result.Sound] using hs
    | bad => simp only [Result.Sound]

def consumeChunks (s : State) : List (List IntAction) → Result
  | [] => .cont s
  | as :: ass => match consume s as with
    | .cont t => consumeChunks t ass
    | .done => .done
    | .bad => .bad

theorem consumeChunks_sound (s : State) (ass : List (List IntAction)) : (consumeChunks s ass).Sound s := by
  induction ass generalizing s with
  | nil => exact fun h => h
  | cons as ass ih =>
    simp only [consumeChunks]
    have hs := consume_sound s as
    cases h : consume s as with
    | cont t =>
      rw [h] at hs
      have ht := ih t
      cases h' : consumeChunks t ass <;> rw [h'] at ht <;> simp only [Result.Sound] at hs ht <;> simp only [h', Result.Sound]
      · exact fun hu => hs (ht hu)
      · exact hs ht
    | done => simpa only [h, Result.Sound] using hs
    | bad => simp only [Result.Sound]

theorem checkChunks_sound (cnf : CNF Nat) (ass : List (List IntAction))
    (h : consumeChunks (.ofCNF cnf) ass = .done) : cnf.Unsat := by
  have hs := consumeChunks_sound (.ofCNF cnf) ass
  rw [h] at hs
  simpa [Result.Sound] using hs

#print axioms step_sound
#print axioms consume_sound
#print axioms checkChunks_sound

end StreamLRAT

-- IO layer: untrusted parsing (as in the Std wrapper), but every parsed
-- action is passed through the sound checker. Binary LRAT records end
-- in one zero byte for deletes and two zero delimiters for additions.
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

-- Keep just the bytearray and a small parsed chunk alive. The State is
-- not reinitialized or renumbered across chunks.
def nextChunk (b : ByteArray) (start : Nat) (limit : Nat) : IO Nat := do
  let mut i := start
  while i < b.size && i < limit do
    let k := b[i]!
    let mut zeros := if k == 'a'.toUInt8 then 2 else if k == 'd'.toUInt8 then 1 else 0
    if zeros == 0 then throw (IO.userError s!"invalid binary LRAT record at {i}")
    i := i+1
    while i < b.size && zeros > 0 do
      if b[i]! == 0 then zeros := zeros-1
      i := i+1
    if zeros != 0 then throw (IO.userError "truncated record")
  return i

def main (args : List String) : IO UInt32 := do
  match args with
  | [cnf, proof] =>
    let c ← parseDimacs (← IO.FS.readFile cnf)
    let nc := c.clauses.size
    let mut s := State.ofCNF c
    let bytes ← IO.FS.readBinFile proof
    let mut i := 0
    let mut total := 0
    while i < bytes.size do
      let j ← nextChunk bytes i (i + 1048576)
      let part := bytes.extract i j
      let as ← match parseLRATProof part with
        | .ok as => pure as
        | .error e => throw (IO.userError e)
      total := total + as.size
      match StreamLRAT.consume s as.toList with
      | .done =>
        IO.println s!"clauses={nc} actions={total} bytesThrough={j}/{bytes.size} LRAT=true"
        return 0
      | .bad =>
        IO.eprintln s!"bad chunk ending at {j}, actions={total}"
        return 1
      | .cont t => s := t
      i := j
    IO.eprintln "No checked empty clause"
    return 1
  | _ => throw (IO.userError "usage: StreamOverlap48 file.cnf binary-proof.lrat")
