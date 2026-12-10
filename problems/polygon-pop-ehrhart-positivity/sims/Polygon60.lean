import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Polygon60

def choose (n k : Nat) : Nat := Id.run do
  if k > n then return 0
  let mut x := 1
  for i in [0:k] do
    x := x * (n-i) / (i+1)
  return x

def detCoeff (t k : Nat) : Int :=
  let c : Int := Int.ofNat (choose (t+k) (2*k))
  if k % 2 = 0 then c else -c

def powers (t n : Nat) : Array Int := Id.run do
  let mut p : Array Int := #[0]
  for r in [1:n+1] do
    let mut x := -(Int.ofNat r) * detCoeff t r
    for k in [1:r] do
      x := x - detCoeff t k * p[r-k]!
    p := p.push x
  return p

def samples (n : Nat) : Array Int := Id.run do
  let mut s : Int := 0
  let mut u : Int := 0
  let mut a : Array Int := #[]
  for t in [1:2*n+4] do
    s := s + (powers t n)[n]!
    u := u + s
    a := a.push u
  return a

def differences (a : Array Int) : Array Int := Id.run do
  let mut v := a
  let mut out : Array Int := #[]
  for _ in [0:a.size] do
    out := out.push v[0]!
    v := (List.range (v.size-1)).toArray.map fun i => v[i+1]! - v[i]!
  return out

def fact (n : Nat) : Nat := (List.range n).foldl (fun x i => x*(i+1)) 1

def scaledCoeffs (a : Array Int) : Array Int := Id.run do
  let d := a.size - 1
  let delta := differences a
  let mut out : Array Int := Array.replicate (d+1) 0
  let mut b : Array Int := #[1]
  for k in [0:d+1] do
    let q := delta[k]! * Int.ofNat (fact d / fact k)
    for i in [0:b.size] do
      out := out.set! i (out[i]! + q*b[i]!)
    let mut nb : Array Int := Array.replicate (b.size+1) 0
    for i in [0:b.size] do
      nb := nb.set! i (nb[i]! - Int.ofNat k * b[i]!)
      nb := nb.set! (i+1) (nb[i+1]! + b[i]!)
    b := nb
  return out

def finitePositive (n : Nat) : Bool := (scaledCoeffs (samples n)).all (fun x => x >= 0)
def parityNegative (n : Nat) : Bool :=
  let p := scaledCoeffs (samples n)
  if n % 2 = 1 then p[1]! < 0 else p[2]! < 0

-- Compiler-evaluated checks only, NOT a kernel-only geometric theorem.
theorem n3positive : finitePositive 3 = true := by native_decide
theorem n4positive : finitePositive 4 = true := by native_decide
theorem rangePositive : (List.range 10).all (fun k => finitePositive (k+3)) = true := by native_decide
-- Full 13..99 signs checked by the separate exact Python certificate;
-- direct native_decide for that range exceeded the local command timeout.
#print axioms n3positive
#print axioms n4positive
#print axioms rangePositive
end Polygon60
