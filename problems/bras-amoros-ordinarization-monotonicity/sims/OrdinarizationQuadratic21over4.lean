import Std

/-! Exact scalar certificate for the 21/4 quadratic half-genus cutoff.
The analytic reconstruction and inequalities are proved in the accompanying manuscript.
The certificate checks the finite list 7 <= r < 30 and the single uniform tail bound.
-/
namespace OrdinarizationQuadratic21over4

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat :=
  if k > n then 0 else (List.range k).foldl (fun a i => a * (n-i)) 1 / fac k

def Q (n : Nat) : Rat := (n : Rat)

def sum (n : Nat) (f : Nat → Rat) : Rat :=
  (List.range n).foldl (fun s i => s + f i) 0

def expUpper (y : Rat) : Rat := 1 + y + y^2 / (2*(1-y/3))

def m0 (r : Nat) : Nat := (21*r*r+3)/4

def R0 (r : Nat) : Nat := r*(r+1)/2

def V (r : Nat) : Rat := Q (m0 r + 3 - R0 r - r)
def W (r : Nat) : Rat := Q (m0 r + 2 - R0 r - r)
def xprime (r : Nat) : Rat := Q r / W r
def T (r : Nat) : Rat := Q (m0 r+1) * (Q r)^2 / (W r)^2

def weight (r j : Nat) : Rat := Q (choose r j) / Q (choose (m0 r-r+j) j)
def pairCost (r j : Nat) : Nat := j*r-j*(j-1)/2
def ratio (r j : Nat) : Rat := (1+Q (pairCost r j+r-2)/V r)^(r-1)
def P (r : Nat) : Rat := Q (m0 r+r)/Q r
def PE (r : Nat) : Rat := (2*Q (m0 r)/3+Q r)/Q r
def q (r : Nat) : Rat := (2*Q (m0 r)/3+Q r)/V r

def good (r : Nat) : Rat := sum (r-1) fun i =>
  let k := i+1
  weight r k * Q (r*choose (r-2) (k-1)) * ratio r k

def bad (r : Nat) : Rat := sum (r-2) fun i =>
  let k := i+1
  let extra := if k >= 2 then (r+2)*choose (r-3) (k-2) else 0
  weight r (k+1) * Q (r*(choose (r-2) (k-1)+extra)) * P r * ratio r (k+1)

def exceptional (r : Nat) : Rat := sum (r-1) fun i =>
  let k := i+1
  weight r k * Q (choose (r-2) (k-1)) * PE r * (q r)^(r-1)

def generic (r : Nat) : Rat := sum (r/2) fun i =>
  let k := i+1
  (T r)^(k-1) / Q (fac (k-1)) * sum (r-k) (fun l =>
    let j := l+1
    Q (j*j*(j+1)/2) * (xprime r)^(max j k-k+1))

def total (r : Nat) : Rat := good r + bad r + exceptional r + generic r

-- The rational bounds are all positive, with an explicit finite margin.
theorem finite_7 : total 7 < 1 := by decide +kernel
theorem finite_8 : total 8 < 1 := by decide +kernel
theorem finite_9 : total 9 < 1 := by decide +kernel
theorem finite_10 : total 10 < 1 := by decide +kernel
theorem finite_11 : total 11 < 1 := by decide +kernel
theorem finite_12 : total 12 < 1 := by decide +kernel
theorem finite_13 : total 13 < 1 := by decide +kernel
theorem finite_14 : total 14 < 1 := by decide +kernel
theorem finite_15 : total 15 < 1 := by decide +kernel
theorem finite_16 : total 16 < 1 := by decide +kernel
theorem finite_17 : total 17 < 1 := by decide +kernel
theorem finite_18 : total 18 < 1 := by decide +kernel
theorem finite_19 : total 19 < 1 := by decide +kernel
theorem finite_20 : total 20 < 1 := by decide +kernel
theorem finite_21 : total 21 < 1 := by decide +kernel
theorem finite_22 : total 22 < 1 := by decide +kernel
theorem finite_23 : total 23 < 1 := by decide +kernel
theorem finite_24 : total 24 < 1 := by decide +kernel
theorem finite_25 : total 25 < 1 := by decide +kernel
theorem finite_26 : total 26 < 1 := by decide +kernel
theorem finite_27 : total 27 < 1 := by decide +kernel
theorem finite_28 : total 28 < 1 := by decide +kernel
theorem finite_29 : total 29 < 1 := by decide +kernel

-- Uniform regime r >= 30.
def C : Rat := 21/4
def R : Rat := 30
def gamma : Rat := 1/2+3/(2*R)
def rho : Rat := 1/(C-1/R)
def x : Rat := 1/(C-gamma)
def beta : Rat := 1+2*rho/R
def betaE : Rat := 2/3+5*rho/(3*R)
def qInf : Rat := (2/3+1/(C*R))/(1-gamma/C)
def xp : Rat := x/R
def ti : Rat := C/(C-gamma)^2

def p2 (t : Rat) := 1+3*t+t^2
def p3 (t : Rat) := 1+7*t+6*t^2+t^3
def p4 (t : Rat) := 1+15*t+25*t^2+10*t^3+t^4

def gInf : Rat := rho*expUpper (2*x+rho*expUpper x)
def bInf : Rat := beta*expUpper (3*x+rho*expUpper x)*(rho+(1+2/R)*rho^2*expUpper x)
def eInf : Rat := betaE*qInf^29*expUpper rho
def lInf : Rat := xp*expUpper ti*((p4 ti+2*p3 ti+p2 ti)/4+8*xp/(1-8*xp)*p3 ti)

theorem tail_domain : 0 < rho ∧ 0 < x ∧ 0 < xp ∧ 0 < ti ∧ 8*xp < 1 ∧ 0 < qInf ∧ qInf < 1 ∧
  x < 3 ∧ rho < 3 ∧ ti < 3 ∧ 2*x+rho*expUpper x < 3 ∧ 3*x+rho*expUpper x < 3 := by decide +kernel

theorem uniform_tail : gInf+bInf+eInf+lInf < 1 := by decide +kernel

theorem finite_seven_margin : total 7 < 991/1000 := by decide +kernel

theorem uniform_tail_margin : gInf+bInf+eInf+lInf < 994/1000 := by decide +kernel

#print axioms finite_7
#print axioms finite_29
#print axioms uniform_tail
#print axioms tail_domain
#print axioms finite_seven_margin
#print axioms uniform_tail_margin
end OrdinarizationQuadratic21over4
