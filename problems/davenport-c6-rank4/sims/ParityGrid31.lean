import Std

/-! Finite certificate for the centered parity-grid obstruction.
The analytic Fourier-degree bridge is proved in the companion manuscript. -/
namespace ParityGrid31

abbrev Vec := Nat × Nat × Nat
abbrev Entry := Nat × Nat × Nat × Nat × Nat

def monomials : List Vec := (List.range 5).flatMap fun a =>
  (List.range 5).flatMap fun b => (List.range 5).filterMap fun c =>
    if [0,1,2,3,5].contains (a+b+c) then some (a,b,c) else none

def point (v : Vec) (e : Entry) : Vec :=
  let (a,b,c,d,_) := e
  let (x,y,z) := v
  ((a+d*x)%5,(b+d*y)%5,(c+d*z)%5)

def center (v : Vec) : Vec :=
  let (x,y,z) := v
  (3*(3+x)%5,3*(3+y)%5,3*(2+z)%5)

def feasible (e : Entry) : Bool :=
  let (a,b,c,d,w) := e
  a ≤ 3 && b ≤ 3 && c ≤ 2 && d ≤ 1 && (a+b+c+d)%2 == 0 && w < 5

def contribution (v : Vec) (m : Vec) (e : Entry) : Nat :=
  let (x,y,z) := point v e
  let (u,w,t) := center v
  let (a,b,c) := m
  let (_,_,_,_,k) := e
  (k * ((x+5-u)%5)^a * ((y+5-w)%5)^b * ((z+5-t)%5)^c)%5

def checks (v : Vec) (es : List Entry) : Bool :=
  es.all feasible &&
  ((es.map fun e => if point v e == (0,0,0) then e.2.2.2.2 else 0).sum % 5 == 1) &&
  monomials.all (fun m => ((es.map (contribution v m)).sum % 5 == 0))

set_option maxHeartbeats 0
set_option maxRecDepth 10000

theorem monomial_count : monomials.length = 38 := by decide
#print axioms monomial_count

def c123 : List Entry := [
  (0,0,0,0,1),
  (0,0,2,0,3),
  (0,1,1,0,3),
  (0,2,0,0,4),
  (0,2,2,0,3),
  (0,3,1,0,2),
  (0,3,2,1,2),
  (0,3,0,1,2),
  (1,1,0,0,2),
  (1,1,2,0,4),
  (1,2,1,0,2),
  (0,0,1,1,3),
  (0,1,2,1,2),
  (1,3,2,0,4),
  (2,0,0,0,3),
  (2,0,2,0,2),
  (1,3,1,1,3),
  (2,1,1,0,2),
  (1,0,2,1,3),
  (2,2,2,0,2),
  (1,0,0,1,3),
  (2,3,1,0,3),
  (1,1,1,1,2),
  (1,2,2,1,2),
  (1,2,0,1,1),
  (2,3,2,1,1),
  (3,0,1,0,3),
  (2,3,0,1,3),
  (3,1,2,0,2),
  (2,0,1,1,2),
  (3,0,0,1,1)]
theorem c123_valid : checks (1,2,3) c123 = true := by decide
#print axioms c123_valid

def c132 : List Entry := [
  (0,0,0,0,1),
  (0,0,2,0,3),
  (0,1,1,0,3),
  (0,2,0,0,4),
  (0,2,2,0,3),
  (0,3,1,0,2),
  (0,2,1,1,4),
  (0,3,0,1,3),
  (0,3,2,1,1),
  (1,2,1,0,4),
  (1,3,0,0,3),
  (0,0,1,1,2),
  (0,1,0,1,3),
  (0,1,2,1,1),
  (2,0,0,0,3),
  (1,2,0,1,3),
  (1,2,2,1,2),
  (2,1,1,0,1),
  (1,3,1,1,4),
  (2,2,0,0,2),
  (2,3,1,0,4),
  (1,0,0,1,3),
  (1,0,2,1,3),
  (1,1,1,1,1),
  (3,0,1,0,4),
  (3,1,0,0,2),
  (2,3,0,1,3),
  (2,3,2,1,3),
  (3,2,1,0,2),
  (3,3,2,0,3),
  (2,0,1,1,4),
  (3,0,0,1,1)]
theorem c132_valid : checks (1,3,2) c132 = true := by decide
#print axioms c132_valid

def c222 : List Entry := [
  (0,0,0,0,1),
  (3,3,1,1,1),
  (0,1,1,0,2),
  (0,2,0,0,4),
  (0,2,2,0,3),
  (0,3,1,0,3),
  (3,1,1,1,4),
  (3,2,0,1,2),
  (2,0,0,0,2),
  (0,3,2,1,3),
  (2,1,1,0,4),
  (2,2,0,0,3),
  (2,2,2,0,1),
  (0,0,1,1,4),
  (2,3,1,0,1),
  (0,1,0,1,4),
  (0,1,2,1,2),
  (0,2,1,1,1),
  (3,0,1,0,3),
  (1,3,1,1,2),
  (3,1,2,0,1),
  (3,2,1,0,2),
  (1,1,1,1,3),
  (1,2,0,1,4)]
theorem c222_valid : checks (2,2,2) c222 = true := by decide
#print axioms c222_valid

def c231 : List Entry := [
  (0,0,0,0,1),
  (3,2,0,1,2),
  (0,0,2,0,3),
  (3,2,2,1,4),
  (0,1,1,0,3),
  (3,3,1,1,2),
  (0,2,2,0,2),
  (0,3,1,0,4),
  (3,0,2,1,2),
  (3,1,1,1,2),
  (0,2,1,1,1),
  (0,3,0,1,1),
  (0,3,2,1,1),
  (2,2,0,0,4),
  (2,2,2,0,3),
  (2,3,1,0,1),
  (0,1,2,1,4),
  (1,2,2,1,2),
  (3,1,0,0,1),
  (3,2,1,0,4),
  (3,3,0,0,4),
  (1,0,2,1,2),
  (1,1,1,1,2)]
theorem c231_valid : checks (2,3,1) c231 = true := by decide
#print axioms c231_valid

end ParityGrid31
