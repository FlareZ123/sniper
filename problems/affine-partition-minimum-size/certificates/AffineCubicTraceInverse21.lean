import Std

namespace AffineCubicTraceInverse21

-- Base-prime coordinates, with cubic X^3 + f2 X^2 + f1 X + f0.
def digit (p a i : Nat) : Nat := a / p^i % p

def enc (p x y z : Nat) : Nat := x % p + p * (y % p) + p^2 * (z % p)

def add (p a b : Nat) : Nat := enc p (digit p a 0 + digit p b 0)
  (digit p a 1 + digit p b 1) (digit p a 2 + digit p b 2)

def sub (p a b : Nat) : Nat := (a % p + p - b % p) % p

def mul (p f a b : Nat) : Nat :=
  let x := digit p a 0; let y := digit p a 1; let z := digit p a 2
  let u := digit p b 0; let v := digit p b 1; let w := digit p b 2
  let c0 := x*u; let c1 := x*v+y*u; let c2 := x*w+y*v+z*u
  let c3 := y*w+z*v; let c4 := z*w
  let f0 := digit p f 0; let f1 := digit p f 1; let f2 := digit p f 2
  let d1 := sub p c1 (c4*f0)
  let d2 := sub p c2 (c4*f1)
  let d3 := sub p c3 (c4*f2)
  enc p (sub p c0 (d3*f0)) (sub p d1 (d3*f1)) (sub p d2 (d3*f2))

def powAux (p f : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | fuel+1, a, n =>
    if n = 0 then 1 else
      let z := powAux p f fuel (mul p f a a) (n/2)
      if n%2 = 0 then z else mul p f a z

def pow (p f a n : Nat) : Nat := powAux p f 16 a n

def trace (p f a : Nat) : Nat :=
  let b := pow p f a p
  add p (add p a b) (pow p f b p)

-- Norm-scaled value: N(a) Tr(a^(p^2-1) A(a)).
def scalar (p a c : Nat) : Nat := enc p (digit p a 0*c) (digit p a 1*c) (digit p a 2*c)
def frobWith (p f u a : Nat) : Nat :=
  add p (digit p a 0) (add p (scalar p u (digit p a 1))
    (scalar p (mul p f u u) (digit p a 2)))
def traceFast (p f a : Nat) : Nat :=
  (3*digit p a 0 + sub p 0 (digit p f 2)*digit p a 1 +
   sub p (digit p f 2 ^ 2) (2*digit p f 1)*digit p a 2) % p

def val (p f c0 c1 c2 a : Nat) : Nat :=
  let b := frobWith p f (pow p f p p) a
  let c := frobWith p f (pow p f p (p^2)) a
  let A := add p (add p (mul p f c0 a) (mul p f c1 c)) (mul p f c2 b)
  traceFast p f (mul p f (mul p f b (mul p f c c)) A)

def rootFree (p f : Nat) : Bool := (List.range p).all fun x =>
  (x^3 + digit p f 2 * x^2 + digit p f 1 * x + digit p f 0) % p != 0

def projective (p : Nat) : List Nat :=
  ((List.range p).flatMap fun a => (List.range p).map fun b => 1+p*a+p^2*b) ++
  ((List.range p).map fun b => p+p^2*b) ++ [p^2]

def witness (p f c0 c1 c2 : Nat) : Bool :=
  rootFree p f && (projective p).all fun a => val p f c0 c1 c2 a != 0

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness13 : witness 13 2 1 829 1374 = true := by decide
theorem slope13 : (2197-1)*(2197^2-2197*(2197-1)/13)*13 = 57897540*2197 := by decide
#print axioms witness13
#print axioms slope13
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness23 : witness 23 26 1 22 12 = true := by decide
theorem slope23 : (12167-1)*(12167^2-12167*(12167-1)/23)*23 = 3256534050*12167 := by decide
#print axioms witness23
#print axioms slope23
end AffineCubicTraceInverse21
