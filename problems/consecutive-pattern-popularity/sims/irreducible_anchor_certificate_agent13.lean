import Std

/-! Kernel-reduced integer certificate for the d=5, m=10 anchor construction.
The manuscript proves the analytic tail bound and its interpretation. All
weighted vectors are scaled by a common positive integer denominator. -/
namespace IrreducibleAnchor

structure V where
  a : Nat
  b0 : Nat
  b1 : Nat
  x : Nat
  y : Nat

def choose4 (s : Nat) : Nat :=
  ((5*s+1)*(5*s+2)*(5*s+3)*(5*s+4))/24

def step (s : Nat) (v : V) : V :=
  let c := choose4 s
  ⟨2*c*(v.a+v.y), c*(v.b1+v.x), 4*c*v.b0, v.a, v.b0⟩

def total (v : V) : Nat := v.a+v.b0+v.b1+v.x+v.y

def suffix (v : V) : V := (List.range 21).reverse.foldl (fun w s => step s w) v

def den : Nat := (List.range 21).foldl (fun d s => 2 * choose4 s * d) 2

def wEven := total (suffix ⟨2,1,4,0,0⟩)
def wOdd := total (suffix ⟨2,2,2,0,0⟩)
def u := total (suffix ⟨2,0,0,0,0⟩)
-- err = 20/(1 - 4*32/625) * (4*24/(625*3*20^3))/(1 - 4*24/(625*3*20^3))
def errNum : Nat := 100000
def errDen : Nat := 621246024

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separation :
  0 < den ∧ 0 < wEven ∧ 0 < wOdd ∧ 0 < errDen ∧
  3999 * (wEven * errDen + errNum * den) < 10000 * u * errDen ∧
  5 * (u * errDen + errNum * den) < 2 * wEven * errDen ∧
  3335 * (wOdd * errDen + errNum * den) < 10000 * u * errDen ∧
  10000 * (u * errDen + errNum * den) < 3336 * wOdd * errDen := by
  decide

#print axioms separation
end IrreducibleAnchor
