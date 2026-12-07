import Std
open Lean.Grind
namespace AURankTwoInverse31

-- Algebraic core of the one-vector extension of a restricted scattered graph.
theorem char_two_neg {F : Type} [CommRing F] (h2 : (2 : F)=0) (x : F) : x+x=0 := by
  calc x+x=2*x := by grind
       _=0 := by rw [h2]; grind

theorem determinant_iff {F : Type} [Field F] (h2 : (2 : F)=0)
    (a x y : F) (hx : x≠0) :
    (y*y+a)*x=y*(x*x) ↔ y*(x+y)=a := by
  have hy := char_two_neg h2 (y*y)
  constructor
  · intro h
    have h' : x*(a-y*(x+y))=0 := by grind
    grind
  · intro h
    grind

theorem coset_third {F : Type} [CommRing F] (h2 : (2 : F)=0) (a y z : F) :
    (y*y+a)+(y+z)*(y+z)=z*z+a := by
  have hy := char_two_neg h2 (y*y)
  have hyz := char_two_neg h2 (y*z)
  grind

theorem pair_distinct {F : Type} [CommRing F] (h2 : (2 : F)=0) (y z : F) :
    y+z=0 ↔ y=z := by
  have hy := char_two_neg h2 y
  have hz := char_two_neg h2 z
  grind

-- Scaled integer check of the exact 14th-order Bonferroni lower bound.
-- Common denominator = 13! * 2^2048. No floating point arithmetic.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n k : Nat) : Nat := if k≤n then fact n/(fact k*fact (n-k)) else 0

def exponent (k e f : Nat) : Int :=
  let g := k-e-f
  let t := 2*e+f
  if f>0 then (t : Int)*(f+g)+2*f-104*f-3*g
  else (4*e+2*e*g : Nat) - (205 : Int) - 3*g

def termExponents (k : Nat) : List Int := Id.run do
  let mut l := [(2*k : Int)-104, -205]
  for e in List.range k do
    for f in List.range (k-e+1) do
      if e>0 || f>0 then l := exponent k e f :: l
  return l

def p2scaled (e : Int) : Nat := 2^((2048+e).toNat)

def errorScaled (k : Nat) : Nat := Id.run do
  let mut z := p2scaled ((2*k : Int)-104)+k*(k+1)*p2scaled (-205)
  for e in List.range k do
    for f in List.range (k-e+1) do
      let c := choose k e * choose (k-e) f
      if f>0 then
        z := z+c*p2scaled (exponent k e f)
      else if e>0 then
        z := z+c*(2*e+2)*p2scaled (exponent k e f)
  return z

def weight (k : Nat) : Nat := 4^k*(fact 13/fact (k-1))
def denominator : Nat := fact 13*2^2048

def lowScaled : Int := Id.run do
  let mut z := 0
  for i in List.range 14 do
    let k := i+1
    let w : Int := (weight k * 2^2048 : Nat)
    z := if i%2==0 then z+w else z-w
  return z

def totalErrorScaled : Nat := Id.run do
  let mut z := 0
  for i in List.range 14 do
    let k := i+1
    z := z+weight k*errorScaled k
  return z

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem scaled_exponents_valid :
    ((List.range 14).all fun i => (termExponents (i+1)).all fun e => e≥ -2048)=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem denominators_valid :
    ((List.range 14).all fun i => fact 13 % fact i == 0)=true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem odd_threshold_lower : 1000*lowScaled > 63*(denominator : Int) := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem odd_threshold_error : 1000*totalErrorScaled < 59*denominator := by decide +kernel

-- Independent literal inverse-pair count for small certified degrees.
def pmod (a b : Nat) : Nat := Id.run do
  let mut x := a
  for _ in List.range (a.log2+1) do
    if x==0 || x.log2 < b.log2 then break
    x := x ^^^ (b <<< (x.log2-b.log2))
  return x

def pgcd (a b : Nat) : Nat := Id.run do
  let mut x := a; let mut y := b
  for _ in List.range (a.log2+b.log2+2) do
    if y==0 then break
    let z := pmod x y
    x := y; y := z
  return x

def mul (m p a b : Nat) : Nat := Id.run do
  let mut z := 0
  for i in List.range m do
    if b.testBit i then z := z ^^^ (a <<< i)
  return pmod z p

def inv (m p a : Nat) : Nat := Id.run do
  let mut x := a; let mut y := p
  let mut u := 1; let mut v := 0
  for _ in List.range (2*m+2) do
    if x==1 then break
    if x==0 then return 0
    if x.log2 < y.log2 then
      let t := x; x := y; y := t
      let t := u; u := v; v := t
    let d := x.log2-y.log2
    x := x ^^^ (y <<< d)
    u := u ^^^ (v <<< d)
  return if x==1 then pmod u p else 0

def modulusOK (m p : Nat) : Bool := Id.run do
  if p.log2 != m then return false
  let mut x := 2
  for i in List.range m do
    x := mul m p x x
    if 2*(i+1)≤m && pgcd (x ^^^ 2) p != 1 then return false
  return x==2

def witness (m d p a : Nat) : Bool := Id.run do
  if !modulusOK m p || a==0 || a≥2^m then return false
  let mut cnt := 0
  for i in List.range (2^d-1) do
    let x := i+1
    let y := mul m p a (inv m p x)
    if mul m p x y != a then return false
    if x<y && y<2^d then cnt := cnt+1
  return cnt==1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem width7 : witness 7 5 0x83 0x5f = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem width9 : witness 9 6 0x373 0x51 = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem width11 : witness 11 7 0xce9 0x25d = true := by decide +kernel

#print axioms char_two_neg
#print axioms determinant_iff
#print axioms coset_third
#print axioms pair_distinct
#print axioms scaled_exponents_valid
#print axioms denominators_valid
#print axioms odd_threshold_lower
#print axioms odd_threshold_error
#print axioms width7
#print axioms width9
#print axioms width11
end AURankTwoInverse31
