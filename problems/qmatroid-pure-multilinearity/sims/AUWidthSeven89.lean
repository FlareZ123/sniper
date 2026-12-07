import Std
open Lean.Grind

namespace AUWidthSeven89

-- Algebraic elimination of the last free basis coordinate.
theorem eliminate (R : Type) [CommRing R]
    (C e E c B p0 p1 p2 p3 u w b : R) :
    let A0 := p3-c+u*C-B*e+w
    let a0 := B*c-p1
    let A := A0+b*E
    let a := a0-b*C
    let k := E*(e+C)-1
    let l := E*c+C*C
    let r2 := p2-A0*e+w*C+a0*E
    let r0 := p0-A0*c+a0*C
    ((A*e-w*C-b-a*E=p2) ∧ (A*c-a*C=p0)) ↔
    ((k*b=r2) ∧ (l*b=r0)) := by
  dsimp
  constructor <;> intro h <;> obtain ⟨h1,h2⟩ := h <;> constructor <;> grind

-- All fields represented in their standard digit bases. For 8 use z^3=z+1;
-- for 9 use z^2=-1. Else q is a prime among the listed witnesses.
def plus (q a b : Nat) : Nat :=
  if q == 8 then a ^^^ b else
  if q == 9 then (a%3+b%3)%3 + 3*((a/3+b/3)%3) else (a+b)%q

def neg (q a : Nat) : Nat :=
  if q == 8 then a else
  if q == 9 then (3-a%3)%3 + 3*((3-a/3)%3) else (q-a)%q

def minus (q a b : Nat) := plus q a (neg q b)

def mul8 (a b : Nat) : Nat :=
  let x := if a<4 then a*2 else (a*2) ^^^ 11
  let y := if x<4 then x*2 else (x*2) ^^^ 11
  (if b%2==1 then a else 0) ^^^
  (if (b/2)%2==1 then x else 0) ^^^ (if b/4==1 then y else 0)

def times (q a b : Nat) : Nat :=
  if q == 8 then mul8 a b else
  if q == 9 then
    (a%3*(b%3)+9-a/3*(b/3))%3 + 3*((a%3*(b/3)+a/3*(b%3))%3)
  else (a*b)%q

def goodUW (q u w : Nat) : Bool := (List.range q).all fun d =>
  let x := plus q d u
  plus q (times q x x) (plus q d 1) != 0 && plus q (times q d d) d != w

def inv (q x : Nat) : Nat := ((List.range q).find? fun y => times q x y == 1).getD 0

def collisionAt (q u w : Nat) (p : List Nat) (C e : Nat) : Bool :=
  let a := plus q; let s := minus q; let m := times q
  let E := s (a (a e C) 1) p[6]!
  let z := s (m (a C 1) e) (a p[5]! 1)
  let B := a (a (a p[4]! C) u) (m w E)
  let k := s (m E (a e C)) 1
  let h := a (s (a p[3]! (m u C)) (m B e)) w
  let cs := if E != 0 then [s (m z (inv q E)) u] else if z == 0 then List.range q else []
  cs.any fun c =>
    let A0 := s h c
    let a0 := s (m B c) p[1]!
    let l := a (m E c) (m C C)
    let r2 := a (a (s p[2]! (m A0 e)) (m w C)) (m a0 E)
    let r0 := a (s p[0]! (m A0 c)) (m a0 C)
    if k != 0 then m l r2 == m k r0 else r2 == 0 && (l != 0 || r0 == 0)

def collision (q u w : Nat) (p : List Nat) : Bool :=
  (List.range q).any fun C => (List.range q).any fun e => collisionAt q u w p C e

-- Irreducibility is separately checked by exhaustive trial division in the Python checker.
def valid (q u w : Nat) (p : List Nat) : Bool :=
  goodUW q u w && !(collision q u w p)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert7 : valid 7 4 1 [1,0,0,0,5,3,6,1] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert8 : valid 8 6 1 [3,0,2,6,3,3,7,1] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert9 : valid 9 4 4 [7,7,4,2,1,6,1,1] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert11 : valid 11 0 5 [2,3,7,10,0,4,4,1] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert13 : valid 13 9 10 [3,5,4,9,2,5,2,1] = true := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert17 : valid 17 10 14 [10,13,11,5,3,8,14,1] = true := by decide +kernel

#print axioms eliminate
#print axioms cert7
#print axioms cert8
#print axioms cert9
#print axioms cert11
#print axioms cert13
#print axioms cert17
end AUWidthSeven89
