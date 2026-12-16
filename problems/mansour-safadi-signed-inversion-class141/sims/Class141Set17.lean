import Std
namespace Class141Set17
inductive Letter where
  | U (v : Nat)
  | B (v : Nat)
  deriving DecidableEq, Repr
open Letter
abbrev Word := List Letter

def slide (u : Nat) : Word → Option (Word × Nat)
  | [] => none
  | U v :: w => (slide u w).map (fun (z,j) => (U v :: z,j))
  | B v :: w =>
    match slide u w with
    | some (z,j) => some (B j :: z,v)
    | none => if u ≤ v then some (U u :: w,v) else none

def unslide (j : Nat) : Word → Option (Word × Nat)
  | [] => none
  | U v :: w => if v ≤ j then some (B j :: w,v)
                  else (unslide j w).map (fun (z,u) => (U v :: z,u))
  | B v :: w => (unslide v w).map (fun (z,u) => (B j :: z,u))

theorem slide_mem (u a : Nat) (w z : Word) (j : Nat)
    (h : slide u w = some (z,j)) : (U a ∈ z ↔ a = u ∨ U a ∈ w) := by
  induction w generalizing z j with
  | nil => simp [slide] at h
  | cons l w ih =>
    cases l with
    | U v =>
      cases hs : slide u w with
      | none => simp [slide,hs] at h
      | some p =>
        rcases p with ⟨z',j'⟩
        simp [slide,hs] at h
        rcases h with ⟨rfl,rfl⟩
        have e := ih z' j' hs
        simp [e,or_left_comm]
    | B v =>
      cases hs : slide u w with
      | none =>
        by_cases hu : u ≤ v
        · simp [slide,hs,hu] at h
          rcases h with ⟨rfl,rfl⟩
          simp
        · simp [slide,hs,hu] at h
      | some p =>
        rcases p with ⟨z',j'⟩
        simp [slide,hs] at h
        rcases h with ⟨rfl,rfl⟩
        simpa using ih z' j' hs

def SameU (w z : Word) : Prop := ∀ a : Nat, U a ∈ w ↔ U a ∈ z

def stepA (w : Word) (c : Option Nat) : Word :=
  match c with
  | none => B w.length :: w
  | some u => match slide u w with
    | none => U u :: w
    | some (z,j) => B j :: z

def stepB (w : Word) (c : Option Nat) : Word :=
  match c with
  | none => B 0 :: w
  | some u => U u :: w

theorem step_preserves (w z : Word) (c : Option Nat) (h : SameU w z) :
    SameU (stepA w c) (stepB z c) := by
  intro a
  cases c with
  | none => simpa [stepA,stepB] using h a
  | some u =>
    cases hs : slide u w with
    | none => simp [stepA,stepB,hs,h a]
    | some p =>
      rcases p with ⟨w',j⟩
      simp [stepA,stepB,hs,slide_mem u a w w' j hs,h a]

def buildA : List (Option Nat) → Word
  | [] => []
  | c::cs => stepA (buildA cs) c
def buildB : List (Option Nat) → Word
  | [] => []
  | c::cs => stepB (buildB cs) c

theorem build_preserves (cs : List (Option Nat)) : SameU (buildA cs) (buildB cs) := by
  induction cs with
  | nil => intro a; rfl
  | cons c cs ih => exact step_preserves _ _ c ih

-- The literal stronger invariant does not need legality or size hypotheses.
-- For legal histories the mathematical inverse gives a bijection of the two classes.
#print axioms slide_mem
#print axioms step_preserves
#print axioms build_preserves
end Class141Set17
