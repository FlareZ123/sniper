import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiskA3
-- f(a/b) = a^4 (3 b^4-a^4) b^4/(a^4+b^4)^3 on the positive lobe.
def fFloor (a b : Nat) : Nat :=
  1000000 * a^4 * (3*b^4-a^4) * b^4 / (a^4+b^4)^3

def boxMass (i k : Nat) : Nat :=
  (List.range 40).foldl (fun s j =>
    let b := (i+1)*(400+5*j*(k+1))
    if 10*b <= 13*40000 then
      s + min (fFloor (i*(100+j*k)) 10000) (fFloor b 40000)
    else s) 0

def boxOK (i k : Nat) : Bool :=
  decide (boxMass i k * i * k > 670000000 + 56000*i*k)

def rowOK (i : Nat) : Bool := (List.range 18).all (fun k => boxOK i (35+k))

def blockOK (lo : Nat) : Bool := (List.range 10).all (fun i => rowOK (lo+i))
theorem grid_10_19 : blockOK 10 = true := by decide
#print axioms grid_10_19
theorem grid_20_29 : blockOK 20 = true := by decide
#print axioms grid_20_29
theorem grid_30_39 : blockOK 30 = true := by decide
#print axioms grid_30_39
theorem grid_40_49 : blockOK 40 = true := by decide
#print axioms grid_40_49
theorem grid_50_59 : blockOK 50 = true := by decide
#print axioms grid_50_59
theorem grid_60_69 : blockOK 60 = true := by decide
#print axioms grid_60_69
theorem grid_70_79 : blockOK 70 = true := by decide
#print axioms grid_70_79
theorem grid_80_89 : blockOK 80 = true := by decide
#print axioms grid_80_89
theorem grid_90_99 : blockOK 90 = true := by decide
#print axioms grid_90_99
end FiskA3
