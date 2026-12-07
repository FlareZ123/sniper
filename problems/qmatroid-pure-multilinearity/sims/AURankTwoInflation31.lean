import Std
open Lean.Grind
namespace AURankTwoInflation31

-- Algebraic elimination for the normalized cross pair. No division in this core.
theorem eliminate_cross {F : Type} [CommRing F]
    (a h u y z k c t : F)
    (s : a+h = z*k + u*y)
    (e : k = y*y*y*(z*z-z)+c*y-t*y*y) :
    y*y*y*((a+h-u*y)*(a+h-u*y)-k*(a+h-u*y)) +
      (c*y-t*y*y-k)*k*k = 0 := by
  have hz : a+h-u*y = z*k := by grind
  -- Avoid nonlinear reasoning from the hypotheses: substitute the two identities.
  calc
    _ = (y*y*y*(z*z-z)+c*y-t*y*y-k)*k*k := by rw [hz]; grind
    _ = 0 := by rw [← e]; grind

-- The strict line-cover count used by the extension lemma.
theorem strict_cover_budget (a b c d : Nat) (hab : b ≤ a) (hc : 0 < c)
    (hd : d < b*c) : (a-b)*c+d < a*c := by
  have he : a-b+b = a := Nat.sub_add_cancel hab
  have hf : (a-b)*c + b*c = a*c := by rw [← Nat.add_mul, he]
  omega

-- Arithmetic in GF(64)=GF(2)[X]/(X^6+X+1). Integers encode low-first bits.
def mulStep (x y z : Nat) : Nat × Nat × Nat :=
  let z' := if y % 2 == 1 then z ^^^ x else z
  let xx := 2*x
  let x' := if xx ≥ 64 then xx ^^^ 67 else xx
  (x',y/2,z')
def mul (x y : Nat) : Nat := Id.run do
  let mut st := (x,y,0)
  for _ in List.range 6 do
    st := mulStep st.1 st.2.1 st.2.2
  return st.2.2

def modPoly (p f : Nat) (d : Nat) : Nat := Id.run do
  let mut r := p
  for i in (List.range (7-d)).reverse do
    if r.testBit (i+d) then r := r ^^^ (f <<< i)
  return r

def irreducible6 : Bool :=
  [1,2,3].all fun d =>
    (List.range (2^d)).all fun a => modPoly 67 (2^d+a) d != 0

def head : List Nat := [0,1,14,15]
def u : Nat := 32
def a : Nat := 54
def c : Nat := 10

def crossPoly (h k y : Nat) : Nat :=
  let b := a ^^^ h ^^^ mul u y
  let y3 := mul (mul y y) y
  let k2 := mul k k
  mul y3 (mul b b ^^^ mul k b) ^^^
    mul (mul c y ^^^ mul y y ^^^ k) k2

def nonzeroCross : Bool := head.all fun h => [1,14,15].all fun k =>
  (List.range 64).all fun y => crossPoly h k y != 0

-- If k=0, y is fixed by u*y=a+h. Check all y to avoid trusting inversion.
def zeroCross : Bool := head.all fun h =>
  (List.range 64).all fun y =>
    if mul u y == a ^^^ h then
      y != 0 && (List.range 64).all fun z =>
        mul (mul y y) (mul z z ^^^ z) ^^^ c ^^^ y != 0
    else true

def quadraticIrred : Bool :=
  (List.range 64).all fun z => mul z z ^^^ z ^^^ u != 0

-- Finite certificates evaluated by the ordinary kernel; not native_decide.
theorem modulus_cert : irreducible6 = true := by decide +kernel
theorem quad_cert : quadraticIrred = true := by decide +kernel
theorem cross_cert : nonzeroCross = true := by decide +kernel
theorem zero_cert : zeroCross = true := by decide +kernel
theorem head_cert : head.Nodup ∧ (a ∉ head) ∧ u ≠ 0 := by decide +kernel

#print axioms eliminate_cross
#print axioms strict_cover_budget
#print axioms modulus_cert
#print axioms quad_cert
#print axioms cross_cert
#print axioms zero_cert
#print axioms head_cert
end AURankTwoInflation31
