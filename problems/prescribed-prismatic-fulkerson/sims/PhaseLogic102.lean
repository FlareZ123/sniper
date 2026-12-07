import Std
namespace PhaseLogic102

inductive Pairing where
  | I | X | Y
  deriving DecidableEq, Repr, Inhabited
open Pairing

-- A,B,C,D are respectively 0,1,2,3. I is straight, X pairs
-- left-left/right-right, Y crosses from left to right.
def mate : Pairing → Nat → Nat
  | I, i => ([1,0,3,2] : List Nat)[i]!
  | X, i => ([2,3,0,1] : List Nat)[i]!
  | Y, i => ([3,2,1,0] : List Nat)[i]!

def paired (p q : Pairing) (i : Nat) : Nat :=
  if i<4 then mate p i else 4+mate q (i-4)
def join (i : Nat) : Option Nat :=
  if i==1 then some 4 else if i==4 then some 1 else
  if i==3 then some 6 else if i==6 then some 3 else none

def trace (p q : Pairing) : Nat → Nat → Nat
  | 0,i => i
  | fuel+1,i =>
    let j := paired p q i
    match join j with
    | none => j
    | some k => trace p q fuel k

def compose (p q : Pairing) : Pairing :=
  let t := trace p q 8 0
  if t==5 then I else if t==2 then X else Y

theorem trace_valid (p q : Pairing) :
    trace p q 8 0 = 5 ∨ trace p q 8 0 = 2 ∨ trace p q 8 0 = 7 := by
  cases p <;> cases q <;> decide

def enc (b : Bool) : Pairing := if b then Y else I

def swapBlue (i : Nat) : Nat := if i==2 then 3 else if i==3 then 2 else i
def reverseBlue (p : Pairing) : Pairing :=
  let i := swapBlue (mate p 0)
  if i==1 then I else if i==2 then X else Y

theorem xor_compose (a b : Bool) : compose (enc a) (enc b) = enc (a != b) := by
  cases a <;> cases b <;> decide

theorem or_compose (a b : Bool) :
    reverseBlue (compose (reverseBlue (enc a)) (reverseBlue (enc b))) = enc (a || b) := by
  cases a <;> cases b <;> decide

theorem and_identity (a b : Bool) : ((a || b) != (a != b)) = (a && b) := by
  cases a <;> cases b <;> decide

theorem reverse_involutive (p : Pairing) : reverseBlue (reverseBlue p) = p := by
  cases p <;> decide

inductive Formula where
  | var : Nat → Formula
  | xor : Formula → Formula → Formula
  | disj : Formula → Formula → Formula

def eval (f : Formula) (a : Nat → Bool) : Bool :=
  match f with
  | .var i => a i
  | .xor l r => eval l a != eval r a
  | .disj l r => eval l a || eval r a

def circuit (f : Formula) (a : Nat → Bool) : Pairing :=
  match f with
  | .var i => enc (a i)
  | .xor l r => compose (circuit l a) (circuit r a)
  | .disj l r => reverseBlue (compose (reverseBlue (circuit l a)) (reverseBlue (circuit r a)))

theorem compiler_semantics (f : Formula) (a : Nat → Bool) : circuit f a = enc (eval f a) := by
  induction f with
  | var i => rfl
  | xor l r hl hr => simp only [circuit,eval,hl,hr]; exact xor_compose _ _
  | disj l r hl hr => simp only [circuit,eval,hl,hr]; exact or_compose _ _

-- Local fusion: labels 0,1,2 and 3,4,5; 2 and 5 replace old
-- labels at their external gap connections. The phase endpoints are
-- 6,7 and 8,9.
def phaseRed : List (Nat × Nat) := [(6,0),(1,2),(8,3),(4,5)]
def phaseBlue : List (Nat × Nat) := [(7,1),(3,2),(9,4),(0,5)]
def gapRed : List (Nat × Nat) := [(0,1),(3,4)]
def gapBlue : List (Nat × Nat) := [(3,1),(0,4)]
def adj (E : List (Nat × Nat)) (u v : Nat) : Bool :=
  E.any (fun (a,b) => (a==u && b==v) || (a==v && b==u))
def path (E : List (Nat × Nat)) : List Nat → Bool
  | [] => true
  | [_] => true
  | u::v::xs => adj E u v && path E (v::xs)

theorem fusion_phase_paths :
    path (phaseRed++phaseBlue) [6,0,5,4,9] = true ∧
    path (phaseRed++phaseBlue) [8,3,2,1,7] = true := by decide

theorem fusion_private_cycle :
    path (gapRed++gapBlue) [0,1,3,4,0] = true ∧
    (gapRed++gapBlue).all (fun (u,v) => !([2,5] : List Nat).contains u && !([2,5] : List Nat).contains v) = true := by decide

#print axioms trace_valid
#print axioms xor_compose
#print axioms or_compose
#print axioms and_identity
#print axioms reverse_involutive
#print axioms compiler_semantics
#print axioms fusion_phase_paths
#print axioms fusion_private_cycle
end PhaseLogic102
