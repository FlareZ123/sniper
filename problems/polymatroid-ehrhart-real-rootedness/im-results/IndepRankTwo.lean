import Std
namespace IndepRankTwo

def row (n : Nat) : Array Nat := Id.run do
  let mut a := #[1]
  let mut v := 1
  for k in [:n] do
    v := v * (n-k) / (k+1)
    a := a.push v
  return a

def coef (a b c : Array Nat) (j : Nat) : Nat := Id.run do
  let mut h := 0
  for eps in [:2] do
    if eps <= j then
      for k in [:min (a.size-1) (j-eps)+1] do
        for ell in [j-k:j-eps+1] do
          let z := 2*j-k-eps-ell
          h := h + a[k]! * b.getD ell 0 * c.getD z 0
  return h

def hstar (a b c : Nat) : Array Nat := Id.run do
  let A := row a
  let B := row b
  let C := row c
  let mut h := #[]
  for j in [:(a+b+c+1)/2+1] do
    h := h.push (coef A B C j)
  return h

def trim (h : Array Nat) : Array Nat := Id.run do
  let mut r := h
  while r.size > 1 && r.back! == 0 do
    r := r.pop
  return r

def horner (h : Array Nat) (p q : Int) : Int × Int × Int := Id.run do
  let mut A : Int := h[0]!
  let mut B : Int := 0
  let mut D : Int := 0
  let mut scale : Int := 1
  for i in [1:h.size] do
    scale := scale*q
    D := p*D+2*B
    B := p*B+A
    A := p*A+(Int.ofNat h[i]!)*scale
  return (A,B,D)

def witness := trim (hstar 3 561 600)
def laguerre : Int :=
  let (A,B,D) := horner witness (-481) (564*564)
  B*B-A*D

#eval (witness.size-1, witness[0]!, witness[1]!, witness.back!)
#eval (laguerre < 0 : Bool)
-- Executable arithmetic check, not a kernel-only proof. The compiled
-- declaration has a native-decision axiom; see #print axioms below.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exactWitness : laguerre < 0 := by native_decide
#print axioms exactWitness
end IndepRankTwo
