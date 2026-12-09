import Std

namespace CoupledPower35

def ks : List Nat := [1,2,3,4]
def js : List Nat := [1,2,3,4,5,6,7,8]
def tn : Nat → Nat
  | 1 => 37
  | 2 => 63
  | 3 => 31
  | _ => 3
def td : Nat → Nat
  | 1 => 125
  | 2 => 200
  | 3 => 100
  | _ => 10
def wn : Nat → Nat
  | 1 => 1525781250000
  | 2 => 212195000000
  | 3 => 42548520000
  | _ => 44852378613
def wd : Nat := 1825377148613
def D : Nat := 10629258754476632424000000000000000000000000
def denom (k j : Nat) : Nat := wd * td k ^ j * j
def tailDenom (k : Nat) : Nat := wd * td k ^ 8 * (td k-tn k)
def term (k j : Nat) : Nat := (D/denom k j)*wn k*tn k^j
def tail (k : Nat) : Nat := (D/tailDenom k)*wn k*tn k^9
def eps (k : Nat) : Int := if k=3 then -1 else 1
def C (n : Nat) : Int :=
  (ks.map (fun k => (js.map (fun j =>
    if k*j=n then (-1:Int)^(j-1)*eps k^j*(term k j:Int)
    else 0)).sum)).sum
def P : Nat := (ks.map (fun k =>
  ([2,3,4,5,6,7,8].map (fun j => (j-1)*term k j)).sum + tail k)).sum
def E : Nat := (ks.map (fun k => ([2,4,6,8].map (term k)).sum)).sum
def A : Int := C 1 - ((List.range 31).map (fun i => (C (i+2)).natAbs)).sum - (P:Int)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_denominators :
    (ks.map wn).sum = wd ∧
    ks.all (fun k => js.all (fun j => D%denom k j=0) && D%tailDenom k=0)=true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cancellation : C 2 = 0 ∧ C 3 = 0 ∧ C 4 = 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem lower :
    A*809848286055362470400000 = 140855719045328088930817*(D:Int) ∧
    23*A > 4*(D:Int) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem correction : 23*(P+E) < 3*D := by decide

theorem mass : 715*50 > 1541*23 := by decide

#print axioms exact_denominators
#print axioms cancellation
#print axioms lower
#print axioms correction
#print axioms mass

end CoupledPower35
