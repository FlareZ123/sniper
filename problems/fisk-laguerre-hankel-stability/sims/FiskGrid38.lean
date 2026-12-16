import Lean
namespace FiskBoundary38
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A coarser independently chosen grid, mesh 1/50 in both parameters.
def S : Nat := 100000

def fLower (a b : Nat) : Nat :=
  let u := a^4
  let v := b^4
  S*u*(3*v-u)*v/(u+v)^3

def gUpper (a b : Nat) : Nat :=
  let u := a^4
  let v := b^4
  let d := (u+v)^3
  (S*u*(u-3*v)*v+d-1)/d

def lowIntSum : Nat := (List.range 150).foldl (fun s j =>
  let i := 60+j
  s+min (fLower i 200) (fLower (i+1) 200)) 0

def highIntSum : Nat := (List.range 670).foldl (fun s j =>
  let i := 130+j
  s+(if i=166 then 5600 else max (gUpper i 100) (gUpper (i+1) 100))) 0

theorem lower_integral : lowIntSum = 3586588 := by decide +kernel
theorem upper_integral : highIntSum = 660836 := by decide +kernel
theorem integral_bounds : lowIntSum * 1000 > 179*200*S ∧
    1000*(1536*highIntSum+100*S) < 67*100*S*1536 := by
  rw [lower_integral, upper_integral]
  decide

def gridSum (i k : Nat) : Nat := (List.range 31).foldl (fun s j =>
  let lo := i*(100+j*k)
  let hi := (i+2)*(400+5*j*(k+2))
  if hi <= 52000 then s+min (fLower lo 10000) (fLower hi 40000) else s) 0

def gridOK (i k : Nat) : Bool := gridSum i k * i*k > 670*S + 5600*i*k

def gridRow (i : Nat) : Bool := (List.range 10).all (fun k => gridOK i (45+2*k))

theorem grid_all : (List.range 45).all (fun i => gridRow (10+2*i)) = true := by decide +kernel

-- Exact scalar checks in rational arithmetic.
def q (a b : Nat) : Rat := (a : Rat)/(b : Rat)

def scalarOK : Bool :=
  let l := q 3605 1000
  let h := q 3606 1000
  let a := 4-h
  let b := 4-l
  let c := 4+l
  let d := 4+h
  l*l < 13 && 13 < h*h &&
  b*(3-a)/(1+a)^3 < q 19 50 &&
  d*(d-3)/(1+c)^3 < q 7 125 &&
  (q 13 10)^4 < 3 && (q 289 500)^2*3 > 1 &&
  (q 166 100)^4 < 4+l && 4+h < (q 167 100)^4 &&
  1-(q 21 20)^2*q 289 500-q 5 288 > q 1 3 &&
  1-(q 13 10)^2*q 4800 (206^2)-q 5 32 > q 16 25 &&
  (q 7 4)^2>3 && q 179 1000 / q 7 4-q 67 1000 > q 13 200*(q 19 50+q 7 125) &&
  (q 314 100)^2 > (q 9 20)^2*48 && (q 22 7)^2 < (q 13 20)^2*24

theorem scalar_bounds : scalarOK = true := by decide +kernel
#print axioms lower_integral
#print axioms upper_integral
#print axioms integral_bounds
#print axioms grid_all
#print axioms scalar_bounds
end FiskBoundary38
