import Std
open Lean.Grind
namespace AUF4Inflation31

-- Polynomial identities over a ring of characteristic two; no field cancellation.
theorem crossConstant {F : Type} [CommRing F] (a h u x y k z : F)
    (hc : (2 : F) = 0) (hy : x = y*z)
    (he : (a+h)*y+x*k+u*y*y=0) :
    y*(a+h+z*k+u*y)=0 := by
  rw [hy] at he
  grind

theorem crossTheta {F : Type} [CommRing F] (x y z c k : F)
    (hc : (2 : F) = 0) (hx : x = y*z)
    (he : y*(x*x+c)+(x+1)*y*y+k=0) :
    y*y*y*(z*z+z)+c*y+y*y+k=0 := by
  rw [hx] at he
  grind

theorem quinticElim {F : Type} [CommRing F] (y z k c B : F)
    (hB : B=z*k) (he : y*y*y*(z*z+z)+c*y+y*y+k=0) :
    y*y*y*(B*B+k*B)+(c*y+y*y+k)*k*k=0 := by
  rw [hB]
  calc
    _ = (y*y*y*(z*z+z)+c*y+y*y+k)*k*k := by grind
    _ = 0 := by rw [he]; grind

-- The nonzero slice-pair determinant after y=omega*x+z and w=x+z.
theorem pairConstant {F : Type} [CommRing F]
    (omega a h k u c x y z w : F) (hc : (2 : F)=0)
    (ho : omega*omega=omega+1) (hy : y=omega*x+z) (hw : w=x+z) :
    (a+h)*y+(a*omega*omega+k)*x+
      u*(omega*(x*x+c)+y*y+c*omega*omega) =
    u*(w*w+c)+(a+omega*h+k)*w+(omega*omega*h+k)*z := by
  rw [hy,hw]
  grind

theorem pairTheta {F : Type} [CommRing F]
    (omega a h k c x y z w : F) (hc : (2 : F)=0)
    (ho : omega*omega=omega+1) (hy : y=omega*x+z) (hw : w=x+z) :
    (x*x+c)*(y+omega)+(y*y+c*omega*omega)*(x+1)+
      (a+h)*omega+(a*omega*omega+k) =
    (w+1)*(w*w+c)+z*z*z+(a+omega*h+k) := by
  rw [hy,hw]
  grind

theorem sexticElim {F : Type} [CommRing F] (u w c D J z : F)
    (hc : (2 : F)=0) (hJ : J*J*J=1)
    (hF : u*(w*w+c)+D*w+J*z=0)
    (hG : (w+1)*(w*w+c)+z*z*z+D=0) :
    (u*(w*w+c)+D*w)*(u*(w*w+c)+D*w)*(u*(w*w+c)+D*w)+
      (w+1)*(w*w+c)+D=0 := by
  have h : u*(w*w+c)+D*w=J*z := by grind
  rw [h]
  calc
    _ = (J*J*J)*(z*z*z)+(w+1)*(w*w+c)+D := by grind
    _ = 0 := by rw [hJ]; grind

-- Exact degree-10 witness: low-first coefficients in F2[X]/(X^10+X^3+1).
def m : Nat := 10
def Q : Nat := 1024
def p : Nat := 1033
def mul (x y : Nat) : Nat := Id.run do
  let mut a := x
  let mut b := y
  let mut z := 0
  for _ in List.range m do
    if b % 2 == 1 then z := z ^^^ a
    b := b/2
    a := 2*a
    if a ≥ Q then a := a ^^^ p
  return z

def modPoly (a b d : Nat) : Nat := Id.run do
  let mut z := a
  for i in (List.range (m+1-d)).reverse do
    if z.testBit (i+d) then z := z ^^^ (b <<< i)
  return z

def irreducible : Bool := [1,2,3,4,5].all fun d =>
  (List.range (2^d)).all fun a => modPoly p (2^d+a) d != 0

def trace (x : Nat) : Nat := Id.run do
  let mut v := x
  let mut s := 0
  for _ in List.range m do
    s := s ^^^ v
    v := mul v v
  return s

def H : List Nat := [0,1,237,236]
def u : Nat := 680
def a : Nat := 380
def c : Nat := 907

def pow (x n : Nat) : Nat := Id.run do
  let mut b := x
  let mut k := n
  let mut z := 1
  for _ in List.range (m+1) do
    if k % 2 == 1 then z := mul z b
    k := k/2
    b := mul b b
  return z

def traces : Bool := trace u == 1 && H.all fun h =>
  let v := mul u (pow (a ^^^ h) (Q-2))
  trace v == 0 && trace (mul c (mul v v)) == 1

def quintic (h k y : Nat) : Nat :=
  let b := a ^^^ h ^^^ mul u y
  let y3 := mul (mul y y) y
  let k2 := mul k k
  mul y3 (mul b b ^^^ mul k b) ^^^ mul (mul c y ^^^ mul y y ^^^ k) k2

def sextic (h w : Nat) : Nat :=
  let s := mul w w ^^^ c
  let b := mul u s ^^^ mul (a ^^^ h) w
  mul (mul b b) b ^^^ mul (w ^^^ 1) s ^^^ a ^^^ h

-- Exact low-degree polynomial remainder certificates; low-first coefficients.
abbrev P := List Nat

def trim (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse

def addP (a b : P) : P := trim <| (List.range (max a.length b.length)).map
  fun i => (a[i]?.getD 0) ^^^ (b[i]?.getD 0)

def scaleP (a : P) (c : Nat) : P := trim (a.map (mul c))

def shiftP (a : P) (n : Nat) : P := List.replicate n 0 ++ a

def lc (a : P) : Nat := a.getLast?.getD 0

def squareP (a : P) : P := trim (a.flatMap fun x => [mul x x,0])

def mulP (a b : P) : P := Id.run do
  let mut z : P := []
  for i in List.range a.length do
    z := addP z (shiftP (scaleP b (a[i]?.getD 0)) i)
  return z

def remP (a b : P) (pseudo : Bool) : P := Id.run do
  let mut z := trim a
  for _ in List.range 16 do
    if !z.isEmpty && z.length ≥ b.length then
      let term := shiftP (scaleP b (lc z)) (z.length-b.length)
      z := addP (if pseudo then scaleP z (lc b) else z) term
  return z

def gcdP (a b : P) : P := Id.run do
  let mut x := a
  let mut y := b
  for _ in List.range 8 do
    if !y.isEmpty then
      let z := remP x y true
      x := y
      y := z
  return if y.isEmpty then x else []

def rootfree (p0 : P) : Bool := Id.run do
  let p := scaleP p0 (pow (lc p0) (Q-2))
  if lc p != 1 then return false
  let mut x : P := [0,1]
  for _ in List.range m do
    x := remP (squareP x) p false
  return (gcdP p (addP x [0,1])).length == 1

def quinticP (h k : Nat) : P :=
  let D := a ^^^ h
  let k2 := mul k k
  [mul k2 k, mul c k2, k2, mul D D ^^^ mul k D, mul k u, mul u u]

def sexticP (h : Nat) : P :=
  let D := a ^^^ h
  let b := [mul u c,D,u]
  addP (mulP (squareP b) b) [c ^^^ D,c,1,1]

def quints : Bool := H.all fun h => [1,237,236].all fun k =>
  if h < (h ^^^ k) then rootfree (quinticP h k) else true

def sexts : Bool := H.all fun h => rootfree (sexticP h)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem irreducible_cert : irreducible = true := by decide +kernel

theorem subfield_cert : mul 237 237 = 236 ∧ H.Nodup ∧ a ∉ H := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem trace_cert : traces = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quintic_cert : quints = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sextic_cert : sexts = true := by decide +kernel

#print axioms crossConstant
#print axioms crossTheta
#print axioms quinticElim
#print axioms pairConstant
#print axioms pairTheta
#print axioms sexticElim
#print axioms irreducible_cert
#print axioms subfield_cert
#print axioms trace_cert
#print axioms quintic_cert
#print axioms sextic_cert
end AUF4Inflation31
