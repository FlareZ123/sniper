import Lean

namespace P11Triangle

abbrev Interval := Int × Int
abbrev Bounds := Interval × Interval × Interval

def coeffs : List Int :=
  (List.range 23).map (fun n => (Int.ofNat n) - 11)

def norm1 (a b c : Int) : Nat := a.natAbs + b.natAbs + c.natAbs

def lowerTerm (c : Int) (i : Interval) : Int :=
  if 0 ≤ c then c * i.1 else c * i.2

def upperTerm (c : Int) (i : Interval) : Int :=
  if 0 ≤ c then c * i.2 else c * i.1

def intervalDisjoint (bs : Bounds) (a b c : Int) : Bool :=
  let lo := lowerTerm a bs.1.1 + lowerTerm b bs.1.2 + lowerTerm c bs.2
  let hi := upperTerm a bs.1.1 + upperTerm b bs.1.2 + upperTerm c bs.2
  decide (hi < 0) || decide (0 < lo)

def checkTriple (bs : Bounds) (a b c : Int) : Bool :=
  if norm1 a b c ≤ 11 && (a != 0 || b != 0 || c != 0) then
    intervalDisjoint bs a b c
  else
    true

def allChecks (bs : Bounds) : Bool :=
  coeffs.all (fun a =>
    coeffs.all (fun b =>
      coeffs.all (fun c => checkTriple bs a b c)))

def boundsA : Bounds :=
  ((1155642869944, 1155642869945),
   (1478263635640, 1478263635641),
   (1663329017949, 1663329017950))

def boundsB : Bounds :=
  ((590198857689, 590198857690),
   (2125912740705, 2125912740706),
   (2257971838456, 2257971838457))

def boundsC : Bounds :=
  ((847765741265, 847765741266),
   (1760636853245, 1760636853246),
   (2016109626590, 2016109626591))

def boundsD : Bounds :=
  ((1035785785253, 1035785785254),
   (1690895824941, 1690895824942),
   (2564352445265, 2564352445266))

/-- Given the certified rational side intervals, no nonzero integer
coefficient vector of L1 norm at most 11 can have a zero linear combination. -/
theorem no_small_relation_A : allChecks boundsA = true := by decide

theorem no_small_relation_B : allChecks boundsB = true := by decide

theorem no_small_relation_C : allChecks boundsC = true := by decide

theorem no_small_relation_D : allChecks boundsD = true := by decide

end P11Triangle
