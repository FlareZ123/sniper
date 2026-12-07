import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev F := Fin 13

def chi (x : F) : F := if x=0 then 0 else if ([1,3,4,9,10,12] : List F).contains x then 1 else 12

def fpow (t : F) : Nat → F
  | 0 => 1
  | n+1 => fpow t n * t

def moment (a b : F) (k : Nat) : F :=
  ((List.finRange 13).map fun t => (1 + chi (t+a) - chi (t+b)) * fpow t k).foldl (· + ·) 0

def uniformMoment (k : Nat) : F :=
  ((List.finRange 13).map fun t => fpow t k).foldl (· + ·) 0

-- The literal row profiles supplied by the integer character-transform
-- inversion have a nonzero degree-seven moment at every unit direction.
theorem unitMomentFormula : ∀ a b : F, moment a b 7 = 7 * (a-b) := by decide

theorem unitMomentNonzero : ∀ a b : F, a ≠ b → moment a b 7 ≠ 0 := by decide

theorem unitLowerMoments : ∀ a b : F, ∀ k : Fin 7, moment a b k.val = 0 := by decide

theorem uniformMoments : ∀ k : Fin 12, uniformMoment k.val = 0 := by decide

-- Nine pairs distributed among u unit and b nonunit directions. At least
-- seven active directions forces u >= 5. This covers all unit cases.
theorem atLeastFiveUnits (u b : Nat) (h : u+2*b ≤ 9)
    (active : 7 ≤ u+b) : 5 ≤ u := by omega

-- No unit direction implies at most four active, hence ten empty directions.
theorem noUnitTenEmpty (b z : Nat) (h : 2*b ≤ 9)
    (total : b+z=14) : 10 ≤ z := by omega

-- For 19 points, two lines each containing at least 11 points cannot both
-- exist (distinct projective lines have at most one common point).
theorem uniqueBigLine (a b inter total : Nat) (ha : 11 ≤ a) (hb : 11 ≤ b)
    (hi : inter ≤ 1) (hu : a+b ≤ total+inter) (ht : total=19) : False := by omega

#print axioms unitMomentFormula
#print axioms unitMomentNonzero
#print axioms unitLowerMoments
#print axioms uniformMoments
#print axioms atLeastFiveUnits
#print axioms noUnitTenEmpty
#print axioms uniqueBigLine

-- A projective support E of size 19 containing a full 14-point line has
-- five remaining points. Every odd secant of those five is an even secant
-- of E, and the five-point incidence/pair lower bound is 50.
theorem fullLineParityBudget (oddSecants : Nat) (h : 5*14 ≤ oddSecants + 2*10)
    (cap : oddSecants ≤ 19) : False := by omega

-- A signed sum of at most 19 terms +/-1 which is divisible by 13
-- is one of 0,+13,-13; its parity identifies the nonzero case.
theorem nonzeroIffOdd (v : Int) (hlo : -19 ≤ v) (hhi : v ≤ 19)
    (hd : v % 13 = 0) : (v ≠ 0 ↔ v % 2 = 1) := by omega

#print axioms fullLineParityBudget
#print axioms nonzeroIffOdd
