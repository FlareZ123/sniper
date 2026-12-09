import Std

/- Integer certificate for the interval bound in p8-tangent-agent51.md.
   All quantities are scaled rationals; each integer square-root lower witness is checked. -/
namespace P8Interval

def N : Nat := 5000
def D : Nat := 6*N
def L : Nat := 30*D
def den : Nat := 2*L*D

def al (i : Nat) : Nat := 42*D - 35*(3*N+i)
def c (i : Nat) : Nat := D-(3*N+i)
def r (i : Nat) : Nat := 2*(3*N+i+1)-D

def isqrtAux (n : Nat) : Nat → Nat → Nat → Nat
  | 0, lo, _ => lo
  | fuel+1, lo, hi =>
    let mid := (lo+hi+1)/2
    if mid*mid ≤ n then isqrtAux n fuel mid hi else isqrtAux n fuel lo (mid-1)
def isqrt (n : Nat) : Nat := isqrtAux n 20 0 1000000

def radC (i : Nat) : Nat := al (i+1)*al (i+1) - c i * 900*D
def radR (i : Nat) : Nat := al (i+1)*al (i+1) - r i * 900*D

def num (i : Nat) : Nat :=
  2*al i*(3*N+i+1) + c i*(3*al (i+1) - 2*isqrt (radC i) - isqrt (radR i))

def valid (i : Nat) : Bool :=
  decide (c i*900*D ≤ al (i+1)*al (i+1) ∧
          r i*900*D ≤ al (i+1)*al (i+1) ∧
          isqrt (radC i)*isqrt (radC i) ≤ radC i ∧
          isqrt (radR i)*isqrt (radR i) ≤ radR i ∧
          2*isqrt (radC i)+isqrt (radR i) ≤ 3*al (i+1) ∧
          500*num i*num i ≤ 189*den*den)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem certificate : (List.range N).all valid = true := by decide

#print axioms certificate
end P8Interval
