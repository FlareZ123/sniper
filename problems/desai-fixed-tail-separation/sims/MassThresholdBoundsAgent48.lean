import Std

namespace MassThresholdBoundsAgent48

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1
def choose (n k : Nat) : Nat := if k <= n then fact n / (fact k * fact (n-k)) else 0
def rat (n : Nat) : Rat := Rat.ofInt (Int.ofNat n)
def a (m q : Nat) : Rat := rat (choose (m/3) q) / rat (choose m (3*q))
def abar (m : Nat) : Rat := ((List.range (m/6)).map (fun i => a m (i+1))).foldl (· + ·) 0
def dbar (m : Nat) : Rat := ((List.range (m/6)).map (fun i =>
  let h := 3*(i+1)
  rat (h*(m-h)) / rat (m+1) * a m (i+1))).foldl (· + ·) 0

def lower (m : Nat) : Rat := -1/(2*rat (m+1)) - rat (m+1)*abar m/(2*(1+abar m))
def upper (m : Nat) : Rat := -1/(2*rat (m+1)) + rat ((m+2)*(m+3))/(4*rat (m+1))*dbar m/(1+dbar m)
def check (m : Nat) : Bool := decide (-(1:Rat)/8 ≤ lower m ∧ upper m < (1:Rat)/8)
theorem allOddMid : ((List.range 12).all fun i => check (i+28)) = true := by decide +kernel

theorem oddMid (m : Nat) (h28 : 28 ≤ m) (h40 : m < 40) : check m = true := by
  have hm : m-28 < 12 := by omega
  have hp := List.all_eq_true.mp allOddMid (m-28) (List.mem_range.mpr hm)
  have he : m-28+28=m := by omega
  simpa only [he] using hp

theorem meanPolynomialBase : 32*7^2+51*7 > 1734 := by decide
theorem upperConstant : (2023 : Rat)/16224 < (1:Rat)/8 := by decide +kernel
theorem lowerConstant : (5488 : Rat)/(6591*7) < (1:Rat)/8 := by decide +kernel

#print axioms allOddMid
#print axioms oddMid
#print axioms meanPolynomialBase
#print axioms upperConstant
#print axioms lowerConstant
end MassThresholdBoundsAgent48
