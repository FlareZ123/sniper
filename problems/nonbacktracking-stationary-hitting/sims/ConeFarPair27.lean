import Lean
import Std

namespace ConeFarPair27

def pow2R (k : Int) : Rat :=
  if k ≥ 0 then (2 : Rat)^k.toNat else 1 / (2 : Rat)^(-k).toNat

def valTwo (x : Rat) (k : Int) : Bool :=
  let y := x / pow2R k
  y.num % 2 == 1 && y.den % 2 == 1

def X : Rat := 24
def f : Rat := 3
def b : Rat := 7
def p : Rat := 260
def u : Rat := X-1-f
def a : Rat := p-1
def q : Rat := b+1
def Y : Rat := X*a/b
def v0 : Rat := p*q/u
def t : Rat := 1/(X+Y)
def w : Rat := 1/(u+p)
def v : Rat := 1/(v0+q)
def h : Rat := X/(X+Y)
def eta : Rat := 1/(h/w+(1-h)/v)
def G : Rat := 1/(1-t-w)
def Go : Rat := 1/(1-t-v)
def ci : Rat := 1/(1-2*w)
def co : Rat := 1/(1-2*v)
def c : Rat := 1/(1-w-v)
def D : Rat := (1-t-w)*(w+t-2*t*eta/(1+eta))
def U : Rat := (1-2*t)*t/(1+eta)+(w-t)^2
def Q : Rat := (1-t-w)*(h+(1-h)*w/(1-t))
def Lam : Rat := G+(u+1)*ci+a*c
def beta : Rat := (Lam/ci+f)*U-Q

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
theorem profile_certificate :
  Y = 888 ∧ v0 = 104 ∧
  valTwo Go 0 = true ∧ valTwo (b*c) 4 = true ∧
  valTwo co 3 = true ∧ valTwo c 4 = true ∧
  valTwo ci 2 = true ∧ valTwo Lam 2 = true ∧
  valTwo D (-8) = true ∧ valTwo U (-8) = true ∧
  valTwo Q (-5) = true ∧
  beta = (15759145929841307 : Rat) / 55945772560730400 ∧
  valTwo beta (-5) = true := by decide +kernel

theorem local_gate_arithmetic (j : Int) (hj : j ≤ -10) :
    min (-8) (j+6) - 1 > j := by omega

theorem far_pair_gate_arithmetic (j : Int) (hj : j ≥ -9) :
    8+j-2 > -5 := by omega

theorem radius_two_count : (24 : Nat) > 1+3+3*(3-1) := by decide

#print axioms profile_certificate
#print axioms local_gate_arithmetic
#print axioms far_pair_gate_arithmetic
#print axioms radius_two_count
end ConeFarPair27
