import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace GenericGrid97

-- All modular elimination uses p=1009, a prime. Multiplying a row by a
-- nonzero pivot and subtracting a multiple of the pivot row is invertible.
def p : Nat := 1009

def modInt (x : Int) : Nat := (x % Int.ofNat p).toNat

def nodes : Array (Array Int) := #[#[1,1,1], #[1,1,0], #[1,0,1], #[1,0,0]]

def mons : Array (Array Nat) := Id.run do
  let mut out := #[]
  for i in [:7] do
    for j in [:(7-i)] do
      out := out.push #[i,j,6-i-j]
  return out

def gradEntry (x : Array Int) (e : Array Nat) (k : Nat) : Nat := Id.run do
  if e[k]! == 0 then return 0
  let mut a := Int.ofNat e[k]!
  for t in [:3] do
    a := a * x[t]! ^ (e[t]! - (if t == k then 1 else 0))
  return modInt a

def matrix (s : Array Int) : Array (Array Nat) := Id.run do
  let mut m := #[]
  for i in [:4] do
    for j in [(i+1):4] do
      for sg in ([-1,1] : List Int) do
        let x := (Array.range 3).map fun t => s[i]! * nodes[i]![t]! + sg * s[j]! * nodes[j]![t]!
        for k in [:3] do
          m := m.push (mons.map fun e => gradEntry x e k)
  return m

def rankMod (m0 : Array (Array Nat)) : Nat := Id.run do
  let mut m := m0
  let mut r := 0
  for j in [:28] do
    let mut pivot : Option Nat := none
    for k in [r:m.size] do
      if m[k]![j]! != 0 then
        pivot := some k
        break
    match pivot with
    | none => pure ()
    | some k =>
      let row := m[k]!
      m := (m.set! k m[r]!).set! r row
      let a := row[j]!
      for l in [(r+1):m.size] do
        let b := m[l]![j]!
        if b != 0 then
          let old := m[l]!
          let new := (Array.range 28).map fun t => (a * old[t]! + p*p - b * row[t]!) % p
          m := m.set! l new
      r := r+1
  return r

-- Compiled evaluation is a cross-check, not an axiom-free theorem of rank.
#eval rankMod (matrix #[1,2,3,4])

-- Kernel-checked cleared coefficient identities used in the analytic cubic.
theorem diagonalCancellation : (4 : Int) - (1+1+1+1) = 0 := by decide

theorem tripleCancellation (a b c d : Int) :
    ((a+b+c+d)-2*c) + ((a+b+c+d)-2*d) = 2*(a+b) := by omega

theorem negativeHessian (C : Int) (h : 0 < C) :
    3*(2*C) + 6*(-2*C) < 0 := by omega

theorem gramJacobian : (3 : Int) * (-1)^3 = -3 := by decide

#print axioms diagonalCancellation
#print axioms tripleCancellation
#print axioms negativeHessian
#print axioms gramJacobian

end GenericGrid97
