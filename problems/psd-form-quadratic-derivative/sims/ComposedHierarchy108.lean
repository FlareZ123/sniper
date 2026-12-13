import Std

/-! Exact scalar certificate for Agent108's composed hierarchy.
The real-polynomial interpolation and cone arguments are in the manuscript. -/
namespace ComposedHierarchy108
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def delta : Rat := 3/10
def K : Rat := 15
def d0 : Rat := 70
def h : Rat := 999/1000
def E : Rat := ((List.range 5).map fun i => (choose 6 (i+2) : Rat) * delta^(4*(i+1))).foldl (· + ·) 0
def W : Rat := 7+E

theorem baseline_budget : 16-W-d0*E > 1/4 := by decide +kernel
theorem singleton_budget : 16-W-K*E > 7 := by decide +kernel
theorem derivative_budget : -(3/4:Rat)/K+6*delta^4/h < 0 := by decide +kernel

def low : Rat := (W+4*K*delta^4)*(((32/27:Rat)/K+2*delta^4/h+delta^2/4*(1+delta^2/4)/h)/(1-delta^2/4)^2+delta^2/(4*d0))
theorem low_budget : low < 19/20 := by decide +kernel

-- All coefficient arrays are in increasing power order, with missing entries zero.
def coeff (p : List Rat) (k : Nat) : Rat := p[k]?.getD 0
def add (p q : List Rat) : List Rat := (List.range (max p.length q.length)).map fun i => coeff p i + coeff q i
def mul (p q : List Rat) : List Rat := (List.range (p.length+q.length-1)).map fun k => ((List.range (k+1)).map fun i => coeff p i * coeff q (k-i)).foldl (·+·) 0
def scale (p : List Rat) (c : Rat) : List Rat := p.map (· * c)
def C : List Rat := [W+4*K*delta^4,0,-4*K*delta^4]
def g : List Rat := add (scale [1,1,-1,-1] (1/K)) [0,0,delta^4/h,0,delta^4/h]
def Bnum : List Rat := add g [0,0,delta^2/h,0,delta^4/h]
def P : List Rat := add (mul (mul [1,0,-delta^2] [1,0,-delta^2]) (add [1] (scale (mul C [0,0,delta^2]) (-1/d0)))) (scale (mul C Bnum) (-1))
def bernPower (j k : Nat) : Rat := (((List.range (min j k+1)).map fun a => ((choose k a : Rat)*(choose j a : Rat)/(choose 8 a : Rat))*(1/2:Rat)^(k-a)*(1/2:Rat)^a).foldl (·+·) 0)
def bern (j : Nat) : Rat := (((List.range 9).map fun k => coeff P k * bernPower j k).foldl (·+·) 0)

theorem degree_check : P.length = 9 := by decide +kernel
theorem bernstein_budget : ((List.range 9).all fun j => decide (bern j > 1/200)) = true := by decide +kernel

#print axioms baseline_budget
#print axioms singleton_budget
#print axioms derivative_budget
#print axioms low_budget
#print axioms degree_check
#print axioms bernstein_budget
end ComposedHierarchy108
