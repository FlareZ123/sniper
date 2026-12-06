import Std

namespace MakMixedLiteral86

-- All permutations of {0,...,n-1}, by unique insertion of n-1.
def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap (fun w => (List.range (n+1)).map (fun i => w.insertIdx i n))

def core (w : List Nat) : Nat :=
  ((List.range (w.length-1)).map fun i =>
    let a:=w.getD i 0
    let b:=w.getD (i+1) 0
    if a>b then (w.drop (i+2)).countP (·<a)+(w.take i).countP (·<b) else 0).sum

def desc (w : List Nat) : Nat :=
  (List.range (w.length-1)).countP (fun i=>w.getD i 0>w.getD (i+1) 0)

def mak (w : List Nat) : Int := (core w+desc w : Nat)
def alt (w : List Nat) : Int := (core w+(w.length-1)*(if w.headD 0<w.getLastD 0 then 1 else 0) : Nat)
def inv (w : List Nat) : Int :=
  (((List.range w.length).map fun i=>(w.drop (i+1)).countP (·<w.getD i 0)).sum : Nat)

-- Norm-four S4/S5 witness, in literal pattern notation rather than table code.
def witness (w : List Nat) : Int :=
  let a:=w.getD (w.length-3) 0
  let b:=w.getD (w.length-2) 0
  let c:=w.getLastD 0
  let z:Int:=if (a<b ∧ c<a) ∨ (a>b ∧ b<c ∧ c<a) then 1 else 0
  let e:Int:=if w.headD 0>c then ((w.drop 1).take (w.length-2)).countP (·<c) else 0
  let t:Int:=((List.range (w.length-4)).countP (fun j=>w.getD (j+2) 0<w.getD (j+1) 0 ∧ w.getD (j+1) 0<w.getD (j+3) 0))
  mak w+z-e+t

def scores (f : List Nat → Int) (n : Nat) : List Int := (perms n).map f

def distribution (f : List Nat → Int) (n : Nat) : List Nat :=
  let vals := scores f n
  (List.range (n*(n-1)/2+1)).map (fun k => vals.count (Int.ofNat k))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness4 : distribution witness 4=distribution inv 4 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness5 : distribution witness 5=distribution inv 5 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness6 : (scores witness 6).count 3=31 ∧ (scores inv 6).count 3=29 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem alt_checks : distribution alt 4=distribution inv 4 ∧
    distribution alt 5=distribution inv 5 ∧ distribution alt 6=distribution inv 6 := by decide

/-- The nonzero S6 survivor's prefix/suffix/triple tables reduce to
    first descent, last two descents, and ascent of the first internal pair. -/
def bit (p : Prop) [Decidable p] : Int := if p then 1 else 0

def X (a b c : Nat) : Int :=
  if b<c then (if a>b ∨ a>c then -1 else 0)
  else (if a>b ∧ a>c then -1 else 0)

def Z (a b c : Nat) : Int :=
  if a<b then 2+(if c>a ∧ c>b then 1 else 0)
  else 1+(if c>a ∨ c>b then 1 else 0)

def T (a b c : Nat) : Int :=
  if a<b ∧ b<c then 1 else if a<c ∧ c<b then 1 else if c<a ∧ a<b then 1 else 0

theorem X_collapse (a b c : Nat) (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
    X a b c = -bit (a>b) := by
  unfold X bit; split <;> split <;> split <;> omega

theorem Z_collapse (a b c : Nat) (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
    Z a b c=3-bit (a>b)-bit (b>c) := by
  unfold Z bit; split <;> split <;> split <;> split <;> omega

theorem T_collapse (a b c : Nat) (hab:a≠b) (hac:a≠c) (hbc:b≠c) :
    T a b c=1-bit (a>b) := by
  unfold T bit; split <;> (try split) <;> (try split) <;> (try split) <;> omega

#print axioms witness4
#print axioms witness5
#print axioms witness6
#print axioms alt_checks
#print axioms X_collapse
#print axioms Z_collapse
#print axioms T_collapse

end MakMixedLiteral86
