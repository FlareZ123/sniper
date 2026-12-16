import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace RowOverlap13

def esym : List Int → Nat → Int
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | x::xs, k+1 => esym xs (k+1) + x * esym xs k

def overlapVec (k : Nat) (a b : Int) : List Int :=
  match k with
  | 0 => [a+b, -a+b, -a+b, a-b, a-b]
  | 1 => [a+b, a+b, -a-b, -a+b, a-b]
  | _ => [a+b, a+b, a+b, -a-b, -a-b]

def value (k : Nat) (a b : Int) : List Int :=
  let y := overlapVec k a b
  let e := esym y 2
  let f := esym y 4
  let g := esym y 5
  [1,e,e^2,f,g,e^3,e*f]

def delta (a b : Int) : List Int :=
  (List.range 7).map fun i =>
    (value 0 a b)[i]! - 2*(value 1 a b)[i]! + (value 2 a b)[i]!

def deltaExpected (a b : Int) : List Int :=
  [0,0,32*a^2*b^2,16*a^2*b^2,16*a^2*b^2*(a+b),
    -192*a^2*b^2*(a^2+b^2),-64*a^2*b^2*(a^2+b^2)]

-- Each coordinate is a polynomial of degree at most six in each variable.
-- The 7x7 integer grid therefore certifies the real polynomial identity.
theorem overlapTable :
    (List.range 7).all (fun a => (List.range 7).all (fun b =>
      decide (delta (Int.ofNat a) (Int.ofNat b) = deltaExpected (Int.ofNat a) (Int.ofNat b)))) = true := by decide

def degree : List Nat := [0,2,4,4,5,6,6]

def ep (i : Nat) (z : Int) : Int :=
  (1+z)^(6-degree[i]!) * (3*(value 0 1 z)[i]! + 6*(value 1 1 z)[i]! + (value 2 1 z)[i]!)

-- 360 times the t^2 coefficient by even interpolation at 0,+/-1,+/-2,+/-3;
-- the extra factor 150 is overlap denominator ten and polarization 15.
def targetNumerators : List Int :=
  (List.range 7).map fun i => -490*ep i 0 + 270*(ep i 1 + ep i (-1))
    - 27*(ep i 2 + ep i (-2)) + 2*(ep i 3 + ep i (-3))

theorem diagonalTable : targetNumerators = [54000,-38880,43200,2160,2160,-224640,-38880] := by decide

def massCheck (k d : Int) : Bool :=
  -- All masses and identities multiplied by 75.
  let m1 := 24 - 80*d
  let m3 := 48 + 160*d
  let m5 := 3 - 5*k - 80*d
  decide (m1+m3+m5 = 75-5*k ∧ -m3-2*m5 = -54+10*k ∧
    m3+4*m5 = 60-20*k-160*d ∧
    -312+40*k+m3+8*m5+960*d = -240+480*d ∧
    -54+10*k+2*m5+320*d = -48+160*d)

-- All five identities are affine in k,d. These three samples suffice.
theorem massIdentities : massCheck 0 0 = true ∧ massCheck 1 0 = true ∧ massCheck 0 1 = true := by decide

-- Denominator-cleared constants in the star budget.
theorem starSmall : (20:Nat)+2*5=30 := by decide
theorem starMixed : (20:Nat)+5=25 := by decide
theorem starNearMaximum : (5:Nat)*(9*19+20*29)*16 < 15*8*29*19 := by decide
theorem additiveCost : (16:Nat)*15=15*16 := by decide

#print axioms overlapTable
#print axioms diagonalTable
#print axioms massIdentities
#print axioms starSmall
#print axioms starMixed
#print axioms starNearMaximum
#print axioms additiveCost
end RowOverlap13
