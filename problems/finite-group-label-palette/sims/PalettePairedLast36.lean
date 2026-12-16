import Std.Tactic

namespace PalettePairedLast36

def sp (b : Bool) : Int := if b then 1 else -1

theorem sign_unit (a : Bool) : sp a * sp a = 1 := by cases a <;> decide

-- If the augmented four-port cut has size two, both distinguished
-- replacement pairs lie entirely on one side or the other.
theorem two_cut (inside cross internal : Nat) (hi : inside <= 4)
    (hlo : internal + inside >= 4)
    (hhi : internal + (4-inside) >= 4)
    (h : internal + cross = 2) : inside = 2 ∧ cross = 0 := by omega

theorem four_cut_min (inside cross internal : Nat) (hi : inside <= 4)
    (hlo : internal + inside >= 4)
    (hhi : internal + (4-inside) >= 4) : internal + cross >= 2 := by omega

-- The x/y closure constraint gives exactly one aligned port when
-- w sends equal bits and r sends opposite bits.
theorem exactly_one_aligned (sx sy rx ry : Bool)
    (h : sp sx * sp sy * sp rx * sp ry = 1) :
    ((-sp rx = sp sx) ∧ (sp ry = -sp sy)) ∨
    ((-sp rx = -sp sx) ∧ (sp ry = sp sy)) := by
  cases sx <;> cases sy <;> cases rx <;> cases ry <;> simp_all [sp]

def virtOK (sum inc : Int) : Bool := sum == -2*inc

def genuineOK (a b : Int) : Bool := a == -b

-- r-side spins on r-x,r-y are -1,+1. r's total spin is
-- +2 when x is aligned, -2 otherwise. The T group supplies 2*sigma
-- on the opposite pin and 0 on the aligned pin.
def witnessOK (sx sy rx ry : Bool) : Bool :=
  let X := sp sx; let Y := sp sy
  let P := -sp rx; let Q := sp ry
  let a := X == P
  let R : Int := if a then 2 else -2
  let tx : Int := if a then 0 else 2*X
  let ty : Int := if a then 2*Y else 0
  let x := X+P+tx; let y := Y+Q+ty
  (x==2*X) && (y==2*Y) &&
  ((tx==0 && (ty==2 || ty== -2)) || (ty==0 && (tx==2 || tx== -2))) &&
  (R==2 || R== -2) &&
  (virtOK R (-1) || virtOK x P) && (virtOK R 1 || virtOK y Q) &&
  (if rx then genuineOK R x else true) && (if ry then genuineOK R y else true)

theorem all_last_profiles (sx sy rx ry : Bool)
    (h : sp sx * sp sy * sp rx * sp ry = 1) : witnessOK sx sy rx ry = true := by
  cases sx <;> cases sy <;> cases rx <;> cases ry <;>
    simp_all [sp,witnessOK,virtOK,genuineOK] <;> decide

-- Product constraint in R0 is obtained by eliminating the core
-- boundary product and the odd R-group product.
theorem residual_product (a b c d p q sx sy : Bool)
    (hcore : sp a * sp b * sp c * sp d = -1)
    (hR : sp sx * sp sy * sp c * sp d * sp p * sp q = -1) :
    sp a * sp b * sp p * sp q = sp sx * sp sy := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases p <;> cases q <;> cases sx <;> cases sy <;> simp_all [sp]

#print axioms sign_unit
#print axioms two_cut
#print axioms four_cut_min
#print axioms exactly_one_aligned
#print axioms all_last_profiles
#print axioms residual_product
end PalettePairedLast36
