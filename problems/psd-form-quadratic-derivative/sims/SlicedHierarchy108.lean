import Std

/-! Exact rational certificates for the four sliced/suffix cases.
The real-polynomial and weighted covariance arguments are in the manuscript. -/
namespace SlicedHierarchy108
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)
def extra (R : Nat) (e : Rat) : Rat := ((List.range (R-1)).map fun i => (choose R (i+2) : Rat) * e^(i+1)).foldl (· + ·) 0

def coeff (p : List Rat) (k : Nat) : Rat := p[k]?.getD 0
def add (p q : List Rat) : List Rat := (List.range (max p.length q.length)).map fun i => coeff p i + coeff q i
def mul (p q : List Rat) : List Rat := (List.range (p.length+q.length-1)).map fun k => ((List.range (k+1)).map fun i => coeff p i * coeff q (k-i)).foldl (·+·) 0
def scale (p : List Rat) (c : Rat) : List Rat := p.map (· * c)
def bernPower (j k : Nat) : Rat := (((List.range (min j k+1)).map fun a => ((choose k a : Rat)*(choose j a : Rat)/(choose 8 a : Rat))*(1/2:Rat)^(k-a)*(1/2:Rat)^a).foldl (·+·) 0)
def bern (P : List Rat) (j : Nat) : Rat := (((List.range 9).map fun k => coeff P k * bernPower j k).foldl (·+·) 0)

def interp (R : Nat) (W e d K d0 beta beta0 gamma : Rat) : Bool :=
  let h : Rat := 999/1000
  let a := e/(h*gamma*beta)
  let b := d^2/(h*beta0)
  let A := (R-2 : Nat)*K*e
  let low := (W+A)*(((32/27:Rat)/K+2*a+b/4*(1+d^2/4))/(1-d^2/4)^2+d^2/(4*d0))
  let C := [W+A,0,-A]
  let g := add (scale [1,1,-1,-1] (1/K)) [0,0,a,0,a]
  let Bnum := add g [0,0,b,0,b*d^2]
  let P := add (mul (mul [1,0,-d^2] [1,0,-d^2]) (add [1] (scale (mul C [0,0,d^2]) (-1/d0)))) (scale (mul C Bnum) (-1))
  decide (-(3/4:Rat)/K+6*a < 0 ∧ low < 1 ∧ P.length = 9) && ((List.range 9).all fun j => decide (bern P j > 0))

def sliced (R M : Nat) (d K d0 : Rat) : Bool :=
  let e := d^4
  let E := extra R e
  let W := (M:Rat)*((R:Rat)+1+E)
  decide (16-W-K*E>0 ∧ 16-W-d0*E>0) && interp R W e d K d0 1 1 1

def hybrid (sr e d K d0 : Rat) : Bool :=
  let s := sr^2
  let H := 1+4/(1+s)
  let bm := 1/(5+s)
  let bM := 1/H
  let beta := bm/4
  let beta0 := 1/(4*H*(1+4*s*(1+s)*e))
  let rho0 := 4/H-1-(1-sr)/2
  let eta : Rat := 1/20
  let rho := (1-eta)*rho0+eta*(4*bm-1)
  let E := bM*extra 4 e
  let Es := E/4
  let gamma := 1-e*(1+s)
  decide (d^4>=e*(1+s) ∧ gamma>0 ∧ (rho-E)*beta>K*Es ∧ (rho-E)*beta0>d0*Es) && interp 4 (1+E) e d K d0 beta beta0 gamma

theorem sliced_binary : sliced 5 2 (123/500) 26 100 = true := by decide +kernel
theorem sliced_ternary : sliced 4 3 (9/40) 34 60 = true := by decide +kernel
theorem correlated_81 : hybrid (9/10) (9/5000) (239/1000) (5/2) 13 = true := by decide +kernel
theorem correlated_64 : hybrid (4/5) (1/2000) (17/100) 3 12 = true := by decide +kernel

#print axioms sliced_binary
#print axioms sliced_ternary
#print axioms correlated_81
#print axioms correlated_64
end SlicedHierarchy108
