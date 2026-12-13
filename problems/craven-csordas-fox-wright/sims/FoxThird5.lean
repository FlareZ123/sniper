import Lean
open Lean.Grind

namespace FoxThird5

def fact (n : Nat) : Nat := (List.range (n+1)).foldl (fun a j => a*(max 1 j)) 1
def expLower (x : Rat) (n : Nat) : Rat := (List.range (n+1)).foldl (fun a j => a+x^j/(fact j : Nat)) 0
def expUpper (x : Rat) (n : Nat) : Rat := expLower x n+x^(n+1)/(fact (n+1) : Nat)/(1-x/(n+2 : Nat))
def logLower (x : Rat) (n : Nat) : Rat :=
  let t := (x-1)/(x+1)
  2*((List.range n).foldl (fun a j => a+t^(2*j+1)/(2*j+1 : Nat)) 0)
def logUpper (x : Rat) (n : Nat) : Rat :=
  let t := (x-1)/(x+1)
  logLower x n+2*t^(2*n+1)/((2*n+1 : Nat)*(1-t*t))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem stirling :
  let x : Rat := 2/15
  let y : Rat := 2/5
  logLower (5/2) 12 > 916/1000 ∧ logUpper 3 12 < 1099/1000 ∧
  (3/5)*(y-x)-(157/50)^2/12*(y^2-x^2)+(5/12)*(y^3-x^3)-(1/4)*(y^4-x^4)+(21/100)*(y^5-x^5)
   -(y-x)*(916/1000)+(x+1/2)*(1099/1000)+x-y < 1/4 ∧
  expUpper (36/100) 10 - 1 < 11/25 ∧ (3/8 : Rat)*(157/50)^2 > 369/100 := by decide +kernel

theorem sqrtTangent (x : Rat) (hx : 0 <= x) : 0 <= x/3+3/4 ∧ x <= (x/3+3/4)^2 := by
  have h : 0 <= (x/3-3/4)*(x/3-3/4) := by
    by_cases h : 0 <= x/3-3/4
    · exact Rat.mul_nonneg h h
    · have h' : x/3-3/4 <= 0 := by grind
      have hh := Rat.mul_nonneg (show 0 <= 3/4-x/3 by grind) (show 0 <= 3/4-x/3 by grind)
      grind
  grind

def signOK (i j : Nat) (b0 b1 eps : Rat) (balanced : Bool) : Bool :=
  let kl : Rat := 2+(i : Rat)/20
  let kh : Rat := 2+((i+1 : Nat) : Rat)/20
  let bl : Rat := b0+(b1-b0)*(j : Rat)/10
  let bh : Rat := b0+(b1-b0)*((j+1 : Nat) : Rat)/10
  let a := max (1/3) (if balanced then bl else 2*bl)
  let ratio := (a+bh+kh-1)/(a*kh)
  let t := if balanced then (150/157)*ratio/3+3/4-1 else (1117/1000)*(ratio/3+3/4)-1
  let t1 := min t (11/25)
  let p := (369/100 : Rat)*(kl-2)/kl
  let l := 1/expLower p 8
  let s := t1+(t-t1)*l
  let c := (kh-2)*l/2
  let v4 := 1+12*bl*p/kh+(6*bl*(3/4)*(157/50)/kh)^2
  let z := (1+s)*eps+(1+t)*c
  decide (0 <= t ∧ 0 <= s ∧ s < 1 ∧ 0 <= z ∧ (1-s)^4*v4 > z^4)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem allSignCells : (List.range 10).all (fun i => (List.range 10).all (fun j =>
  signOK i j 0 (1/5) (1/8) false &&
  signOK i j (1/5) (1/4) (6/25) false &&
  signOK i j (1/6) (1/5) (1/8) true &&
  signOK i j (1/5) (6/13) (6/25) true &&
  signOK i j (6/13) (1/2) (41/100) true)) = true := by decide +kernel

#print axioms stirling
#print axioms sqrtTangent
#print axioms allSignCells
end FoxThird5
