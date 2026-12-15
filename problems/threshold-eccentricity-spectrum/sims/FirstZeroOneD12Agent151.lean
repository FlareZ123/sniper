import Lean

/-!
Exact D = 12 arithmetic for first-zero-one four-pair threshold cores.
The inherited endpoint inversion and positive-run determinant identity are
analytic and documented in the accompanying manuscript. This file checks
all finite endpoint candidates, the positive integral T filter, and the
remaining linear Diophantine exclusions.
-/

def kDen (b h bp hp : Nat) : Int :=
  ((bp : Int) - b) * h * (hp - 1) - (b : Int) * (bp + 1) * (h - hp)

def endpointRow (b h bp hp : Nat) : Option (Nat × Nat × Nat × Nat × Nat) := Id.run do
  if !(0 < b && 2 <= h && b < bp && b + 2 <= hp && hp < h && bp + 2 <= h && b + h <= 10 && bp + hp <= 10) then
    return none
  let k := kDen b h bp hp
  if k <= 0 then return none
  let den := k.toNat
  let num := 2 * h * hp * (bp - b)
  if num % den != 0 then return none
  let t := num / den
  if t < 5 then return none
  return some (b,h,bp,hp,t)

def endpointCandidates : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 13).flatMap fun b =>
  (List.range 13).flatMap fun h =>
  (List.range 13).flatMap fun bp =>
  (List.range 13).filterMap fun hp => endpointRow b h bp hp

theorem endpoint_candidates_exact : endpointCandidates = [
  (1,5,3,3,5), (1,6,2,3,12), (1,6,3,3,6),
  (1,7,2,3,21), (1,7,3,3,7), (1,8,2,3,48),
  (1,8,3,3,8), (1,9,2,4,6), (1,9,3,3,9),
  (1,9,5,3,6), (2,6,3,4,24), (2,6,4,4,6),
  (2,8,3,5,10), (2,8,4,4,16), (2,8,5,4,8),
  (3,7,5,5,7)
] := by decide

def zDen (b hp t : Nat) : Int :=
  (t : Int) * (b + 1) - (hp : Int) * ((t : Int) - 2 - 4*b)

def tNum (b hp t : Nat) : Nat := 2*b*hp*25^2*(t+2)

def rowTData (r : Nat × Nat × Nat × Nat × Nat) : Option (Nat × Nat × Nat × Nat × Nat × Nat) := Id.run do
  let (b,h,bp,hp,t) := r
  let z := zDen b hp t
  if z <= 0 then return none
  let zn := z.toNat
  let n := tNum b hp t
  if n % zn != 0 then return none
  return some (b,h,bp,hp,t,n/zn)

def positiveIntegralRows : List (Nat × Nat × Nat × Nat × Nat × Nat) :=
  endpointCandidates.filterMap rowTData

theorem positive_integral_T_exact : positiveIntegralRows = [
  (1,6,2,3,12,8750), (1,6,3,3,6,2500),
  (1,8,3,3,8,3750), (1,9,5,3,6,2500),
  (2,6,3,4,24,16250), (2,8,3,5,10,5000),
  (2,8,4,4,16,7500), (2,8,5,4,8,3125)
] := by decide

def q (t z : Nat) : Nat := 8*z^2 + t*(4*z-1)

theorem case_A_f1 (c e g : Nat)
    (h : 1484*c + 716*e + 564*g = 4550) : False := by omega

theorem case_A_f2 (c e g : Nat)
    (h : 1484*c + 884*e + 564*g = 4550) : False := by omega

theorem case_A_f3 (c e g : Nat)
    (h : 1484*c + 1068*e + 564*g = 4550) : False := by omega

theorem case_A_f4 (c e g : Nat)
    (h : 1484*c + 1268*e + 564*g = 4550) : False := by omega

theorem case_B_f1 (c e g : Nat)
    (h : 1736*c + 1040*e + 840*g = 8450) : False := by omega

theorem case_B_f2 (c e g : Nat)
    (h : 1736*c + 1256*e + 840*g = 8450) : False := by omega

theorem case_B_f3 (c e g : Nat)
    (h : 1736*c + 1488*e + 840*g = 8450) : False := by omega

theorem case_A2_f1 (c e g : Nat)
    (h : 1226*c + 554*e + 426*g = 100) : False := by omega

theorem case_A2_f2 (c e g : Nat)
    (h : 1226*c + 698*e + 426*g = 100) : False := by omega

theorem case_A2_f3 (c e g : Nat)
    (h : 1226*c + 858*e + 426*g = 100) : False := by omega

theorem case_A2_f4 (c e g : Nat)
    (h : 1226*c + 1034*e + 426*g = 100) : False := by omega

theorem case_A3_f1 (c e g : Nat)
    (h : 1312*c + 928*e + 760*g = 750) : False := by omega

theorem case_A3_f2 (c e g : Nat)
    (h : 1312*c + 1112*e + 760*g = 750) : False := by omega

theorem case_A4_f1 (c e g : Nat)
    (h : 1226*c + 1034*e + 858*g = 100) : False := by omega

theorem case_B2_f1 (c e g : Nat)
    (h : 1190*c + 998*e + 822*g = 1400) : False := by omega

theorem case_B3_f1 (c e g : Nat)
    (h : 1424*c + 1208*e + 1008*g = 2100) : False := by omega

theorem case_B4_f1 (c e g : Nat)
    (h : 1112*c + 928*e + 760*g = 125) : False := by omega

theorem coefficient_values_A :
    q 12 11 = 1484 ∧ q 12 7 = 716 ∧ q 12 8 = 884 ∧
    q 12 9 = 1068 ∧ q 12 10 = 1268 ∧ q 12 6 = 564 := by decide

theorem coefficient_values_B :
    q 24 10 = 1736 ∧ q 24 7 = 1040 ∧ q 24 8 = 1256 ∧
    q 24 9 = 1488 ∧ q 24 6 = 840 := by decide

#print axioms endpoint_candidates_exact
#print axioms positive_integral_T_exact
#print axioms case_A_f1
#print axioms case_A_f2
#print axioms case_A_f3
#print axioms case_A_f4
#print axioms case_B_f1
#print axioms case_B_f2
#print axioms case_B_f3
#print axioms case_A2_f1
#print axioms case_A2_f2
#print axioms case_A2_f3
#print axioms case_A2_f4
#print axioms case_A3_f1
#print axioms case_A3_f2
#print axioms case_A4_f1
#print axioms case_B2_f1
#print axioms case_B3_f1
#print axioms case_B4_f1
#print axioms coefficient_values_A
#print axioms coefficient_values_B
