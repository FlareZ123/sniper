import Std

namespace AffineCubicTrace21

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

def pow (p f a n : Nat) : Nat := powAux p f (n+1) a n

def trace (p f a : Nat) : Nat :=
  let b := pow p f a p
  add p (add p a b) (pow p f b p)

def val (p f c0 c1 c2 a : Nat) : Nat :=
  let b := pow p f a p
  let c := pow p f b p
  let A := add p (add p (mul p f c0 a) (mul p f c1 b)) (mul p f c2 c)
  trace p f (mul p f (pow p f a (p-1)) A)

def rootFree (p f : Nat) : Bool := (List.range p).all fun x =>
  (x^3 + digit p f 2 * x^2 + digit p f 1 * x + digit p f 0) % p != 0

def projective (p : Nat) : List Nat :=
  ((List.range p).flatMap fun a => (List.range p).map fun b => 1+p*a+p^2*b) ++
  ((List.range p).map fun b => p+p^2*b) ++ [p^2]

def witness (p f c0 c1 c2 : Nat) : Bool :=
  rootFree p f && (projective p).all fun a => val p f c0 c1 c2 a != 0

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness3 : witness 3 7 1 20 4 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness5 : witness 5 6 1 1 0 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness7 : witness 7 2 1 55 34 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness11 : witness 11 15 1 3 2 = true := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem witness17 : witness 17 20 1 4 9 = true := by decide

-- Numeric slope certificates.  Identity avoids rounding rational values.
theorem slope3 : (27-1)*(27^2-27*(27-1)/3)*3 = 1430*27 := by decide
theorem slope5 : (125-1)*(125^2-125*(125-1)/5)*5 = 62124*125 := by decide
theorem slope7 : (343-1)*(343^2-343*(343-1)/7)*7 = 704178*343 := by decide
theorem slope11 : (1331-1)*(1331^2-1331*(1331-1)/11)*11 = 17703630*1331 := by decide
theorem slope17 : (4913-1)*(4913^2-4913*(4913-1)/17)*17 = 386127408*4913 := by decide

#print axioms witness3
#print axioms witness5
#print axioms witness7
#print axioms witness11
#print axioms witness17
#print axioms slope3
#print axioms slope5
#print axioms slope7
#print axioms slope11
#print axioms slope17
end AffineCubicTrace21
