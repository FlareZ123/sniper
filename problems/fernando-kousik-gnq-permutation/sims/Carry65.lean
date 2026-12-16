import Std

namespace FKCarry65

-- Parity carry-state automaton for the odd-degree Hermite witness.
def exps : List Nat := [1,4,13,37,52,148]
def addCarry (c d : Nat) (m : Nat) : Nat :=
  if (c+d)%2=1 then m ^^^ (1 <<< ((c+d-1)/2)) else m

def stepAux : Nat → Nat → Bool → Nat
  | 0, _, _ => 0
  | n+1, mask, b =>
    if mask=0 then 0 else
      let c := mask.log2
      let rest := stepAux n (mask ^^^ (1 <<< c)) b
      (if b then exps else [0]).foldl (fun m d => addCarry c d m) rest

def step (mask : Nat) (b : Bool) : Nat := stepAux 150 mask b

def word : Nat → Nat → Nat → Nat
  | 0, mask, _ => mask
  | n+1, mask, s => word n (step mask (s%2=1)) (s/2)

set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem edge0 : word 4 1 15 = 189518846497627281037889933190398025 := by decide
theorem accepts0 : word 16 1 495 % 2 = 1 := by decide
theorem edge1 : word 4 189518846497627281037889933190398025 15 = 5445868197586775857605339107865995280449 := by decide
theorem accepts1 : word 16 189518846497627281037889933190398025 486 % 2 = 1 := by decide
theorem edge2 : word 4 5445868197586775857605339107865995280449 15 = 353904485311445906587113498007423060050497 := by decide
theorem accepts2 : word 16 5445868197586775857605339107865995280449 447 % 2 = 1 := by decide
theorem edge3 : word 4 353904485311445906587113498007423060050497 15 = 22654649660471038640885618552702929740009545 := by decide
theorem accepts3 : word 16 353904485311445906587113498007423060050497 486 % 2 = 1 := by decide
theorem edge4 : word 4 22654649660471038640885618552702929740009545 15 = 767154078118802481347936202738733683201 := by decide
theorem accepts4 : word 16 22654649660471038640885618552702929740009545 447 % 2 = 1 := by decide
theorem edge5 : word 4 767154078118802481347936202738733683201 15 = 22301512329243394960878114323323352910954561 := by decide
theorem accepts5 : word 16 767154078118802481347936202738733683201 447 % 2 = 1 := by decide
theorem edge6 : word 4 22301512329243394960878114323323352910954561 15 = 22655406011645298169045824318467764025070153 := by decide
theorem accepts6 : word 16 22301512329243394960878114323323352910954561 501 % 2 = 1 := by decide
theorem edge7 : word 4 22655406011645298169045824318467764025070153 15 = 354574395451499159165893253527094710764033 := by decide
theorem accepts7 : word 16 22655406011645298169045824318467764025070153 489 % 2 = 1 := by decide
theorem edge8 : word 4 354574395451499159165893253527094710764033 15 = 354659463442011444970947129872410063700489 := by decide
theorem accepts8 : word 16 354574395451499159165893253527094710764033 489 % 2 = 1 := by decide
theorem edge9 : word 4 354659463442011444970947129872410063700489 15 = 189518846497627281037889933190398025 := by decide
theorem accepts9 : word 16 354659463442011444970947129872410063700489 495 % 2 = 1 := by decide
theorem seed_bounds : ([495,486,447,486,447,447,501,489,489,495] : List Nat).all (fun s => s%3=0 && 65536 ≤ 148*s && 148*(s+1) < 7*65536/4-2) = true := by decide
#print axioms edge0
#print axioms accepts0
#print axioms edge1
#print axioms accepts1
#print axioms edge2
#print axioms accepts2
#print axioms edge3
#print axioms accepts3
#print axioms edge4
#print axioms accepts4
#print axioms edge5
#print axioms accepts5
#print axioms edge6
#print axioms accepts6
#print axioms edge7
#print axioms accepts7
#print axioms edge8
#print axioms accepts8
#print axioms edge9
#print axioms accepts9
#print axioms seed_bounds
end FKCarry65
