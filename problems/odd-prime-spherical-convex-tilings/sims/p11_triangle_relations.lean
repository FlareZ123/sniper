import Lean

namespace P11Triangle

abbrev Interval := Int × Int

structure Bounds where
  a : Interval
  b : Interval
  c : Interval
deriving DecidableEq, Repr

def coeffs : List Int :=
  (List.range 23).map (fun n => (Int.ofNat n) - 11)

def norm1 (a b c : Int) : Nat := a.natAbs + b.natAbs + c.natAbs

def lowerTerm (c : Int) (i : Interval) : Int :=
  if 0 ≤ c then c * i.1 else c * i.2

def upperTerm (c : Int) (i : Interval) : Int :=
  if 0 ≤ c then c * i.2 else c * i.1

def intervalDisjoint (bs : Bounds) (a b c : Int) : Bool :=
  let lo := lowerTerm a bs.a + lowerTerm b bs.b + lowerTerm c bs.c
  let hi := upperTerm a bs.a + upperTerm b bs.b + upperTerm c bs.c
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

def boundsA : Bounds := {
  a := (1155642869944, 1155642869945),
  b := (1478263635640, 1478263635641),
  c := (1663329017949, 1663329017950)
}

def boundsB : Bounds := {
  a := (590198857689, 590198857690),
  b := (2125912740705, 2125912740706),
  c := (2257971838456, 2257971838457)
}

def boundsC : Bounds := {
  a := (847765741265, 847765741266),
  b := (1760636853245, 1760636853246),
  c := (2016109626590, 2016109626591)
}

def boundsD : Bounds := {
  a := (1035785785253, 1035785785254),
  b := (1690895824941, 1690895824942),
  c := (2564352445265, 2564352445266)
}

/-- Given the certified rational side intervals, no nonzero integer
coefficient vector of L1 norm at most 11 can have a zero linear combination. -/
theorem no_small_relation_A : allChecks boundsA = true := by decide

theorem no_small_relation_B : allChecks boundsB = true := by decide

theorem no_small_relation_C : allChecks boundsC = true := by decide

theorem no_small_relation_D : allChecks boundsD = true := by decide

end P11Triangle
