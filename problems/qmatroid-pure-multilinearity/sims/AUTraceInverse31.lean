import Std
open Lean.Grind
namespace AUTraceInverse31

-- The two components of a product in L(theta), theta^2=theta+u.
def prod0 {F : Type} [CommRing F] (u x t y s : F) : F := x*y+u*t*s
def prod1 {F : Type} [CommRing F] (x t y s : F) : F := x*s+y*t+t*s

theorem quadratic_product {F : Type} [CommRing F] (u theta x t y s : F)
    (ht : theta*theta=theta+u) :
    (x+t*theta)*(y+s*theta)=prod0 u x t y s+prod1 x t y s*theta := by
  unfold prod0 prod1
  grind

theorem char_two_neg {F : Type} [CommRing F] (h2 : (2 : F)=0) (x : F) : x+x=0 := by
  calc x+x=2*x := by grind
       _=0 := by rw [h2]; grind

-- This is the exact Artin-Schreier obstruction for the nonzero t,s slice.
-- z is (x*s)/(a1+t*s); the statement avoids division syntax.
theorem artin_schreier_cross {F : Type} [CommRing F] (h2 : (2 : F)=0)
    (u x t y s a0 a1 z : F)
    (h0 : prod0 u x t y s=a0) (h1 : prod1 x t y s=a1)
    (hz : z*(a1+t*s)=x*s) :
    (z*z+z)*(a1+t*s)*(a1+t*s)=a0*(t*s)+u*(t*s)*(t*s) := by
  have hp := char_two_neg h2 (t*s)
  have hx := char_two_neg h2 (x*s)
  have hu := char_two_neg h2 (u*t*s)
  unfold prod0 at h0
  unfold prod1 at h1
  have hsum : a1+t*s=x*s+y*t := by grind
  have hprod : (x*s)*(y*t)=a0*(t*s)+u*(t*s)*(t*s) := by grind
  calc
    (z*z+z)*(a1+t*s)*(a1+t*s) = (z*(a1+t*s))*(z*(a1+t*s))+(z*(a1+t*s))*(a1+t*s) := by grind
    _ = (x*s)*(x*s)+(x*s)*(x*s+y*t) := by rw [hz, hsum]
    _ = (x*s)*(y*t) := by grind
    _ = a0*(t*s)+u*(t*s)*(t*s) := hprod

-- Exact uniqueness for the t=0,s!=0 slice; no hypothesis on y.
theorem zero_slice_unique {F : Type} [Field F] (s a0 a1 x y x' y' : F)
    (hs : s≠0) (ha : a1≠0)
    (h1 : prod1 x 0 y s=a1) (h1' : prod1 x' 0 y' s=a1)
    (h0 : prod0 0 x 0 y s=a0) (h0' : prod0 0 x' 0 y' s=a0) :
    x=x' ∧ y=y' := by
  unfold prod0 at h0 h0'
  unfold prod1 at h1 h1'
  have hx : x=x' := by grind
  have hxn : x≠0 := by grind
  constructor
  · exact hx
  · grind

theorem zero_slice_exists {F : Type} [Field F] (s a0 a1 x y : F)
    (hx : x*s=a1) (hy : x*y=a0) :
    prod0 0 x 0 y s=a0 ∧ prod1 x 0 y s=a1 := by
  unfold prod0 prod1
  grind

-- Rank-two bridge: one-vector extension of restricted squaring graph.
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

-- Exact scalar bad-specialization thresholds for k=4 (r>=129).
theorem reciprocal_bad_bound : 15+14*(2^15-1) < (2:Nat)^19 := by decide +kernel
theorem trace_bad_bound : 121+240*(2^121-1) < (2:Nat)^129 := by decide +kernel
theorem k3_trace_bound : 29+56*(2^29-1) < (2:Nat)^35 := by decide +kernel
theorem k2_trace_bound : 7+12*(2^7-1) < (2:Nat)^11 := by decide +kernel

-- GF(4) polynomial bitplanes a+b*w, w^2=w+1, 0,1,w,w+1 encoded 0..3.
abbrev Poly := Nat × Nat

def zeroP : Poly := (0,0)
def oneP : Poly := (1,0)
def xp : Poly := (2,0)
def addP (a b : Poly) : Poly := (a.1 ^^^ b.1,a.2 ^^^ b.2)
def degP (a : Poly) : Nat := max a.1.log2 a.2.log2
def coeff (a : Poly) (i : Nat) : Nat := (if a.1.testBit i then 1 else 0)+(if a.2.testBit i then 2 else 0)
def constP (c : Nat) : Poly := (c%2,c/2)
def scal (a : Poly) (c : Nat) : Poly :=
  if c==0 then zeroP else if c==1 then a else if c==2 then (a.2,a.1^^^a.2) else (a.1^^^a.2,a.1)
def inv4 (a : Nat) : Nat := if a==2 then 3 else if a==3 then 2 else a
def mul4 (a b : Nat) : Nat := coeff (scal (constP a) b) 0
def sh (a : Poly) (j : Nat) : Poly := (a.1 <<< j,a.2 <<< j)

def divremP (a b : Poly) : Poly × Poly := Id.run do
  let mut q := zeroP
  let mut x := a
  let d := degP b
  let ilc := inv4 (coeff b d)
  for _ in List.range (degP a+1) do
    if x==zeroP || degP x<d then break
    let j := degP x-d
    let c := mul4 (coeff x (degP x)) ilc
    q := addP q (sh (constP c) j)
    x := addP x (sh (scal b c) j)
  return (q,x)

def remP (a b : Poly) : Poly := (divremP a b).2

def gcdP (a b : Poly) : Poly := Id.run do
  let mut x := a
  let mut y := b
  for _ in List.range (degP a+degP b+3) do
    if y==zeroP then break
    let z := remP x y
    x := y; y := z
  return scal x (inv4 (coeff x (degP x)))

def fourthP (a b : Poly) : Poly := Id.run do
  let mut z := zeroP
  for i in List.range (degP a+1) do
    z := addP z (sh (constP (coeff a i)) (4*i))
  return remP z b

def modulusOK (r : Nat) (p : Poly) : Bool := Id.run do
  if degP p != r || coeff p r != 1 || coeff p 0 == 0 then return false
  let mut h := xp
  for i in List.range r do
    h := fourthP h p
    if 2*(i+1)≤r && gcdP p (addP h xp) != oneP then return false
  return h==xp

-- Strip all factors of degree i by gcd with X^(4^i)-X, including repetitions.
-- Return the possible divisor-degree bitset (after checking total factor degrees).
def divisorBits (a : Poly) : Option Nat := Id.run do
  let n := degP a
  let mut f := a
  let mut h := xp
  let mut bits := 1
  let mut total := 0
  for i0 in List.range n do
    let i := i0+1
    if 2*i>degP f then break
    h := fourthP h f
    for _ in List.range (n+1) do
      let g := gcdP f (addP h xp)
      let d := degP g
      if d==0 then break
      if d%i != 0 then return none
      for _ in List.range (d/i) do
        bits := bits ||| (bits <<< i)
      total := total+d
      let (q,r) := divremP f g
      if r != zeroP then return none
      f := q
      if degP f==0 then break
      h := remP h f
    if degP f==0 then break
  if degP f>0 then
    bits := bits ||| (bits <<< degP f)
    total := total+degP f
  return if total==n then some bits else none

def translateOK (r : Nat) (p : Poly) (a b : Nat) : Bool := Id.run do
  let f := addP (addP (scal p a) (sh (scal p b) 1)) oneP
  let n := degP f
  let h := (r+1)/2
  match divisorBits f with
  | none => return false
  | some bits =>
    return ((List.range (h+1)).all fun i => !(n-i≤h && bits.testBit i))

def witnessOK (r : Nat) (p : Poly) : Bool := Id.run do
  if !modulusOK r p then return false
  for a in List.range 4 do
    for b in List.range 4 do
      if (a != 0 || b != 0) && !translateOK r p a b then return false
  return true

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem odd_ground_15 : witnessOK 11 (3477,1097)=true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem odd_ground_17 : witnessOK 13 (8419,4399)=true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem odd_ground_19 : witnessOK 15 (42695,0)=true := by decide +kernel

#print axioms quadratic_product
#print axioms char_two_neg
#print axioms artin_schreier_cross
#print axioms zero_slice_unique
#print axioms zero_slice_exists
#print axioms determinant_iff
#print axioms coset_third
#print axioms pair_distinct
#print axioms reciprocal_bad_bound
#print axioms trace_bad_bound
#print axioms k3_trace_bound
#print axioms k2_trace_bound
#print axioms odd_ground_15
#print axioms odd_ground_17
#print axioms odd_ground_19
end AUTraceInverse31
