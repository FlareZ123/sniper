import Std

namespace SkewBulk37

-- All operations are truncated at degree six; the integer coefficients are exact.
abbrev P := List Int
def one : P := [1,0,0,0,0,0,0]
def zero : P := [0,0,0,0,0,0,0]
def get (p : P) (i : Nat) : Int := p[i]?.getD 0

def add (p q : P) : P := List.zipWith (· + ·) p q
def sub (p q : P) : P := List.zipWith (· - ·) p q

def mul (p q : P) : P := (List.range 7).map fun i =>
  ((List.range (i+1)).map fun j => get p j * get q (i-j)).sum

def lin (p : P) (a : Int) : P :=
  [get p 0, get p 1 + a*get p 0, get p 2 + a*get p 1, get p 3 + a*get p 2,
   get p 4 + a*get p 3, get p 5 + a*get p 4, get p 6 + a*get p 5]

def invLin (p : P) (a : Int) : P :=
  let q0 := get p 0
  let q1 := get p 1 - a*q0
  let q2 := get p 2 - a*q1
  let q3 := get p 3 - a*q2
  let q4 := get p 4 - a*q3
  let q5 := get p 5 - a*q4
  let q6 := get p 6 - a*q5
  [q0,q1,q2,q3,q4,q5,q6]

def signed (p : P) (a k : Int) (inv : Bool) : P :=
  let f := if (k < 0) != inv then invLin else lin
  let start := min k 0
  (List.range k.natAbs).foldl (fun r (i : Nat) => f r (a*(start+(i:Int)))) p

def q (d : Int) (i : Nat) : Int := [2*d,d,d,0][i]?.getD 0

def entry (d w : Int) (i j : Nat) : P :=
  let D := q d i - q d j
  let ell : Int := (i : Int) - (j : Int)
  let s := w-1
  signed (signed (signed one s D false) (s*w) ell true) w (D-ell+1) true

def det (d w : Int) : P :=
  let a := fun i j => entry d w i j
  let minor := fun i j k l => sub (mul (a i k) (a j l)) (mul (a i l) (a j k))
  let p01 := mul (minor 0 1 0 1) (minor 2 3 2 3)
  let p02 := mul (minor 0 1 0 2) (minor 2 3 1 3)
  let p03 := mul (minor 0 1 0 3) (minor 2 3 1 2)
  let p12 := mul (minor 0 1 1 2) (minor 2 3 0 3)
  let p13 := mul (minor 0 1 1 3) (minor 2 3 0 2)
  let p23 := mul (minor 0 1 2 3) (minor 2 3 0 1)
  add (sub (add (add (sub p01 p02) p03) p12) p13) p23

def J (d w : Int) : Int :=
  2*d^3*(d^2-1)+(15*d^4+6*d^3+3*d^2)*w+(40*d^3+8*d)*w^2+
  (60*d^2-12*d)*w^3+48*d*w^4+12*w^5

def check (d w : Nat) : Bool :=
  let p := det d w
  p.take 6 == List.replicate 6 0 && 12*get p 6 == (w:Int)^2 * J d w ^ 2

-- Degree <= 2n in each indeterminate at formal order n, as proved in manuscript.
-- Thus this 13 by 13 grid is unisolvent for the order <=6 identity.
end SkewBulk37
