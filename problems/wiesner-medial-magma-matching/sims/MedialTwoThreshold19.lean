import Lean

namespace MedialTwoThreshold19

def x : Rat := 631/250
def d : Rat := x*x
def delta : Rat := 3/50
def c : Rat := 11/50
def u : Rat := 7/50
def eps : Rat := 1/10000

def qmin (v w L : Rat) : Rat :=
  if 2*v*L <= w then v*L*L-w*L else -w*w/(4*v)

def lower (h0 h1 l0 l1 : Rat) : Option Rat :=
  let r0 := l0*l0
  let r1 := l1*l1
  let inv0 := 1/h1
  let inv1 := 1/h0
  let q0 := 1-h1-r1
  let q1 := 1-h0-r0
  let s0 := 1-h1
  let s1 := 1-h0
  let br0 := 1-x+x*(inv0/d+r0)/s1
  let k_br := 1-x+x*(2*(inv0+delta)/d+r0)/s1
  let k_lo := k_br/(d*q1)
  if q0 <= 0 || s0 <= 0 || br0 <= 0 || k_lo <= 0 then none else
  let H_lo := inv0/(d*q1)*br0
  let A_hi := x/(d*d*s0*q0)
  let a_lo := max 0 (3-inv1)
  let b_lo := max 0 (4-max 3 inv1)
  some (H_lo-A_hi*delta*delta-l1+c/4+u/8+qmin (k_lo*a_lo) c (1/2)+qmin (k_lo*b_lo) u (1/4))

def check (h0 h1 l0 l1 : Rat) (fuel : Nat) : Bool :=
  if (lower h0 h1 l0 l1).any (fun b => decide (b > eps)) then true
  else match fuel with
  | 0 => false
  | k+1 => if h1-h0 >= l1-l0 then
      let m := (h0+h1)/2
      check h0 m l0 l1 k && check m h1 l0 l1 k
    else
      let m := (l0+l1)/2
      check h0 h1 l0 m k && check h0 h1 m l1 k

theorem endpoint_checks : (5:Rat)/36 < 1/d ∧ 1-2/x < 1/4 ∧ 1-x+4/x > 0 := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rectangle_check : check (1/6) (1/2) 0 (1/2) 32 = true := by native_decide

#print axioms endpoint_checks
#print axioms rectangle_check
end MedialTwoThreshold19
