import Std
open Lean.Grind
namespace AURankTwoMonodromy31

-- The degree-five collision polynomial and the h -> h+k symmetry.
-- The abstract ring checks are algebraic; no claim that the curve theory is formalized.
theorem char_two_neg {F : Type} [CommRing F] (h2 : (2 : F) = 0) (x : F) :
    x+x=0 := by calc x+x = 2*x := by grind
                     _ = 0 := by rw [h2]; grind

theorem representative_symmetry {F : Type} [CommRing F] (h2 : (2 : F) = 0)
    (b k : F) : (b+k)*(b+k)+k*(b+k)=b*b+k*b := by
  have hk : k+k=0 := char_two_neg h2 k
  have hb : (b*k)+(b*k)=0 := char_two_neg h2 (b*k)
  have hk2 : k*k+k*k=0 := char_two_neg h2 (k*k)
  grind

theorem collision_expand {F : Type} [CommRing F] (h2 : (2 : F) = 0)
    (a h u y k c : F) :
    y*y*y*((a+h+u*y)*(a+h+u*y)+k*(a+h+u*y))+(c*y+y*y+k)*k*k =
      (u*u)*(y*y*y*y*y)+(k*u)*(y*y*y*y)+
      ((a+h)*(a+h)+k*(a+h))*(y*y*y)+(k*k)*(y*y)+(c*k*k)*y+k*k*k := by
  have h0 := char_two_neg h2 ((a+h)*u*y)
  grind

-- At a critical point y^2 = k*w, the quadratic for w is u*w^2+w+1=0.
theorem critical_normalization {F : Type} [Field F] (u k y w : F)
    (hk : k ≠ 0) (hy : y*y=k*w)
    (hc : u*(y*y)*(y*y)+k*(y*y)+k*k=0) :
    u*w*w+w+1=0 := by
  have h : (k*k)*(u*w*w+w+1)=0 := by grind
  grind

-- The coefficient of the linear term in the critical-value polynomial in a is w;
-- its quadratic coefficient is w/k. These two identify (k,w) for w != 0.
theorem branch_coefficients_identify {F : Type} [Field F] (w v k l : F)
    (hw : w ≠ 0) (hk : k ≠ 0) (hl : l ≠ 0)
    (hlin : w=v) (hquad : w/k=v/l) : k=l := by
  subst v
  have h : (w/k)*k = w := by grind
  have h' : (w/l)*l = w := by grind
  grind

-- Within a fixed (k,w) the two h-representatives differ by delta not in {0,k};
-- hence their constant terms differ by w*delta*(delta+k)/k.
theorem branch_same_pair_distinct {F : Type} [Field F]
    (h2 : (2 : F)=0) (w k delta : F) (hw : w≠0) (hk : k≠0)
    (hd : delta≠0) (hdk : delta≠k) :
    (w/k)*delta*delta+w*delta ≠ 0 := by
  have h : delta+k≠0 := by
    intro hz
    have hkk := char_two_neg h2 k
    grind
  have hf : (w/k)*delta*delta+w*delta=(w/k)*delta*(delta+k) := by grind
  rw [hf]
  grind

-- The cubic coefficient at a critical point is nonzero even in char 2;
-- in fact it is 1/y^2 after using R'(y)=0 (clear denominators).
theorem critical_cubic_nonzero {F : Type} [Field F]
    (h2 : (2:F)=0) (u k y : F) (hy : y≠0) (hk : k≠0)
    (hc : u*(y*y)*(y*y)+k*(y*y)+k*k=0) :
    u/k+k/(y*y*y*y) ≠ 0 := by
  intro hz
  have h : u*(y*y)*(y*y)+k*k=0 := by
    have hu : (u/k)*k=u := by grind
    have hv : (k/(y*y*y*y))*(y*y*y*y)=k := by grind
    grind
  have h' : k*(y*y)=0 := by grind
  grind

-- Arithmetic bounds for avoiding special a and the twisted-cover Weil estimate.
def forbiddenA : Nat := 4 + 12*2 + 66*2 + 15*3
def coverDegree : Nat := 16 * 120^6
theorem parameter_budget : forbiddenA=205 ∧ forbiddenA<256 := by decide
theorem cover_degree_value : coverDegree=47775744000000 := by decide
theorem threshold_budget : 70*coverDegree < 2^52 := by decide

-- Independently of the search algorithm, exact checking of bit polynomial arithmetic.
-- A bit string encodes the coefficients in increasing degree. Polynomial mod
-- and gcd are Euclid in F2[X], not ordinary integer division.
def pmod (a b : Nat) : Nat := Id.run do
  let mut x := a
  for _ in List.range (a.log2+1) do
    if x==0 || x.log2 < b.log2 then break
    x := x ^^^ (b <<< (x.log2-b.log2))
  return x

def pgcd (a b : Nat) : Nat := Id.run do
  let mut x := a
  let mut y := b
  for _ in List.range (a.log2+b.log2+2) do
    if y==0 then break
    let z := pmod x y
    x := y; y := z
  return x

def mul (r p a b : Nat) : Nat := Id.run do
  let mut z := 0
  for i in List.range r do
    if b.testBit i then z := z ^^^ (a <<< i)
  return pmod z p

def sq (r p a : Nat) : Nat := Id.run do
  let mut z := 0
  for i in List.range r do
    if a.testBit i then z := z ^^^ (1 <<< (2*i))
  return pmod z p

def inv (r p a : Nat) : Nat := Id.run do
  let mut x := a; let mut b := p
  let mut v := 1; let mut w := 0
  for _ in List.range (2*r+2) do
    if x==1 then break
    if x==0 then return 0
    if x.log2 < b.log2 then
      let t := x; x := b; b := t
      let s := v; v := w; w := s
    let d := x.log2-b.log2
    x := x ^^^ (b <<< d)
    v := v ^^^ (w <<< d)
  return if x==1 then pmod v p else 0

def trace (r p a : Nat) : Nat := Id.run do
  let mut z := 0; let mut x := a
  for _ in List.range r do
    z := z ^^^ x; x := sq r p x
  return z

def modulusOK (r p : Nat) : Bool := Id.run do
  if p.log2 != r || p%2 != 1 then return false
  let mut x := 2
  for i in List.range r do
    x := sq r p x
    let d := i+1
    if d<r && r%d==0 && pgcd (x ^^^ 2) p != 1 then return false
  return x==2

-- Fixed array length 9 holds degrees 0,...,8. Values are field elements.
def degree (a : Array Nat) : Nat := Id.run do
  for i in (List.range a.size).reverse do
    if a[i]! != 0 then return i+1
  return 0

def rem (r p : Nat) (a b : Array Nat) : Array Nat := Id.run do
  let mut x := a
  let db := degree b
  if db==0 then return x
  let bi := inv r p b[db-1]!
  for i in (List.range x.size).reverse do
    if i+1>=db && x[i]! != 0 then
      let k := mul r p x[i]! bi
      for j in List.range db do
        let t := i+1-db+j
        x := x.set! t (x[t]! ^^^ mul r p k b[j]!)
  return x

def rootFree (r p : Nat) (poly : Array Nat) : Bool := Id.run do
  let mut x := #[0,1,0,0,0,0,0,0,0]
  for _ in List.range r do
    let mut y := #[0,0,0,0,0,0,0,0,0]
    for i in List.range 5 do
      y := y.set! (2*i) (sq r p x[i]!)
    x := rem r p y poly
  x := x.set! 1 (x[1]! ^^^ 1)
  let mut a := poly; let mut b := x
  for _ in List.range 9 do
    if degree b==0 then break
    let c := rem r p a b
    a := b; b := c
  return degree a==1 && degree b==0

def witness (r p u b a c : Nat) : Bool := Id.run do
  if !modulusOK r p || trace r p u != 1 || b<2 then return false
  let H := [0,1,b,b^^^1]
  if H.contains a then return false
  for h in H do
    let iv := mul r p u (inv r p (a^^^h))
    if mul r p iv (a^^^h) != u then return false
    if trace r p (mul r p c (sq r p iv) ^^^ iv) != 1 then return false
    for k in H.drop 1 do
      if h<(h^^^k) then
        let A := a^^^h; let k2 := sq r p k
        let poly := #[mul r p k k2, mul r p c k2, k2,
                      sq r p A ^^^ mul r p k A, mul r p k u, sq r p u,0,0,0]
        if !rootFree r p poly then return false
  return true

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree13 : witness 13 0x201b 0x1250 0x185f 0x1110 0x12dd = true := by decide +kernel

#print axioms char_two_neg
#print axioms representative_symmetry
#print axioms collision_expand
#print axioms critical_normalization
#print axioms branch_coefficients_identify
#print axioms branch_same_pair_distinct
#print axioms critical_cubic_nonzero
#print axioms parameter_budget
#print axioms cover_degree_value
#print axioms threshold_budget
#print axioms degree13
end AURankTwoMonodromy31
