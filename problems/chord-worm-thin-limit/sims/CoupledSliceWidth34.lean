import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-!
Exact arithmetic certificate for the coupled-slice width cut.
Rationals are stored as (integer numerator, positive natural denominator).
The order is cross-multiplication, so every decide below reduces to integer
arithmetic; no floating-point or external tactic is involved.
-/

structure Q where
  num : Int
  den : Nat

def q (n d : Nat) : Q := ⟨Int.ofNat n, d⟩
def qneg (a : Q) : Q := ⟨-a.num, a.den⟩
def qadd (a b : Q) : Q :=
  ⟨a.num * Int.ofNat b.den + b.num * Int.ofNat a.den, a.den * b.den⟩
def qsub (a b : Q) : Q :=
  ⟨a.num * Int.ofNat b.den - b.num * Int.ofNat a.den, a.den * b.den⟩
def qmul (a b : Q) : Q := ⟨a.num * b.num, a.den * b.den⟩
def qle (a b : Q) : Prop :=
  a.num * Int.ofNat b.den ≤ b.num * Int.ofNat a.den
def qlt (a b : Q) : Prop :=
  a.num * Int.ofNat b.den < b.num * Int.ofNat a.den
instance (a b : Q) : Decidable (qle a b) :=
  inferInstanceAs (Decidable (a.num * Int.ofNat b.den ≤ b.num * Int.ofNat a.den))
instance (a b : Q) : Decidable (qlt a b) :=
  inferInstanceAs (Decidable (a.num * Int.ofNat b.den < b.num * Int.ofNat a.den))

def zeroQ : Q := q 0 1
def oneQ : Q := q 1 1
def qNonneg (a : Q) : Bool := decide (qle zeroQ a)
def qRootLower (r x : Q) : Bool := qNonneg r && decide (qle (qmul r r) x)

def pointwiseRoots : List (Q × Q) := [
  (q 987420882 1000000000, q 39 40),
  (q 974679434 1000000000, q 38 40),
  (q 961769203 1000000000, q 37 40),
  (q 948683298 1000000000, q 36 40),
  (q 935414346 1000000000, q 35 40),
  (q 921954445 1000000000, q 34 40),
  (q 908295106 1000000000, q 33 40),
  (q 894427190 1000000000, q 32 40),
  (q 880340843 1000000000, q 31 40),
  (q 866025403 1000000000, q 30 40),
  (q 851469318 1000000000, q 29 40),
  (q 836660026 1000000000, q 28 40),
  (q 821583836 1000000000, q 27 40),
  (q 806225774 1000000000, q 26 40)
]

def pairRootChecks : List (Q × Q) := [
  (q 2015810522 1000000000, q 256 63),
  (q 1943002380 1000000000, q 14984 3969),
  (q 2010075630 1000000000, q 400 99),
  (q 1948474113 1000000000, q 37210 9801),
  (q 2005648842 1000000000, q 6400 1591),
  (q 1956945090 1000000000, q 9693880 2531281),
  (q 2002504697 1000000000, q 1600 399),
  (q 1968368143 1000000000, q 616820 159201),
  (q 2000625293 1000000000, q 6400 1599),
  (q 1982719864 1000000000, q 10051240 2556801)
]

def slopeRoot : Q := q 1257488637 1000000000
def slopeRadicand : Q := q 2500 1581
def tailRoot : Q := q 125726782 1000000000
def tailRadicand : Q := q 3951805941 250000000000

theorem pointwise_root_lower :
    pointwiseRoots.all (fun p => qRootLower p.1 p.2) = true := by decide
theorem pair_root_lower :
    pairRootChecks.all (fun p => qRootLower p.1 p.2) = true := by decide
theorem slope_root_lower : qRootLower slopeRoot slopeRadicand = true := by decide
theorem tail_root_lower : qRootLower tailRoot tailRadicand = true := by decide

/- Grid: x_i=i/80, i=0,...,80. The objective coefficients are twice the
   trapezoidal weights on [0,1]. -/
def c (i : Nat) : Q := if i = 0 || i = 80 then q 1 80 else q 1 40

def concWeight (i : Nat) : Q :=
  match i with
  | 25 => q 334553 4606056
  | 26 => q 63967 354312
  | 27 => q 168533 639730
  | 28 => q 264313 822510
  | 29 => q 8158583 23030280
  | 30 => q 556043 1535352
  | 31 => q 794695 2303028
  | 32 => q 3488749 11515140
  | 33 => q 1810763 7676760
  | 34 => q 3311323 23030280
  | 35 => q 2195 82251
  | 36 => q 1203 91390
  | 37 => q 77 14820
  | 38 => q 1 780
  | 46 => q 3 40
  | 47 => q 1 8
  | 48 => q 3 20
  | 49 => q 3 20
  | 50 => q 1 8
  | 51 => q 3 40
  | _ => zeroQ

def pairWeight (i : Nat) : Q :=
  match i with
  | 35 => q 8 35
  | 36 => q 1 18
  | 37 => q 2 37
  | 38 => q 1 19
  | 39 => q 2 39
  | _ => zeroQ

def pairRhs (i : Nat) : Q :=
  match i with
  | 35 => q 3958812902 1000000000
  | 36 => q 3958549743 1000000000
  | 37 => q 3962593932 1000000000
  | 38 => q 3970872840 1000000000
  | 39 => q 3983345157 1000000000
  | _ => zeroQ

def pairCoeff (k : Nat) : Q :=
  match k with
  | 35 => qmul (pairWeight 35) (q 45 80)
  | 36 => qmul (pairWeight 36) (q 44 80)
  | 37 => qmul (pairWeight 37) (q 43 80)
  | 38 => qmul (pairWeight 38) (q 42 80)
  | 39 => qmul (pairWeight 39) (q 41 80)
  | 41 => qmul (pairWeight 39) (q 39 80)
  | 42 => qmul (pairWeight 38) (q 38 80)
  | 43 => qmul (pairWeight 37) (q 37 80)
  | 44 => qmul (pairWeight 36) (q 36 80)
  | 45 => qmul (pairWeight 35) (q 35 80)
  | _ => zeroQ

def residual (i : Nat) : Q :=
  qsub
    (qadd
      (qadd (c i) (concWeight (i-1)))
      (qadd (qneg (qmul (q 2 1) (concWeight i))) (concWeight (i+1)))
    )
    (pairCoeff i)

def pointwiseFloor (i : Nat) : Q :=
  match i with
  | 41 => q 987420882 1000000000
  | 42 => q 974679434 1000000000
  | 43 => q 961769203 1000000000
  | 44 => q 948683298 1000000000
  | 45 => q 935414346 1000000000
  | 46 => q 921954445 1000000000
  | 47 => q 908295106 1000000000
  | 48 => q 894427190 1000000000
  | 49 => q 880340843 1000000000
  | 50 => q 866025403 1000000000
  | 51 => q 851469318 1000000000
  | 52 => q 836660026 1000000000
  | 53 => q 821583836 1000000000
  | 54 => q 806225774 1000000000
  | _ => zeroQ

def widthW : Q := q 6581 5000
def slope : Q := slopeRoot

def lower (i : Nat) : Q :=
  if i ≤ 40 then oneQ
  else if i ≤ 54 then pointwiseFloor i
  else qmul slope (qsub widthW (q i 80))

def sumQ : List Q → Q
  | [] => zeroQ
  | x :: xs => qadd x (sumQ xs)

def pairContribution (i : Nat) : Q :=
  qmul (qmul (qmul (pairWeight i) (q i 80)) (q (80-i) 80)) (pairRhs i)

def residualSum : Q :=
  sumQ ((List.range 81).map (fun i => qmul (residual i) (lower i)))
def pairSum : Q := sumQ ([35,36,37,38,39].map pairContribution)
def dualValue : Q := qadd (qadd residualSum pairSum) tailRoot

def residualChecks : Bool :=
  (List.range 81).all (fun i => qNonneg (residual i))
def weightChecks : Bool :=
  ([25,26,27,28,29,30,31,32,33,34,35,36,37,38,46,47,48,49,50,51].all
    (fun i => qNonneg (concWeight i))) &&
  ([35,36,37,38,39].all (fun i => qNonneg (pairWeight i)))

theorem residuals_nonnegative : residualChecks = true := by decide
theorem dual_weights_nonnegative : weightChecks = true := by decide
theorem exact_width_cut : qlt (q 1147 625) dualValue = true := by decide


def qDenPos (a : Q) : Bool := decide (0 < a.den)
def denominatorChecks : Bool :=
  qDenPos slopeRoot && qDenPos slopeRadicand &&
  qDenPos tailRoot && qDenPos tailRadicand && qDenPos widthW &&
  pointwiseRoots.all (fun p => qDenPos p.1 && qDenPos p.2) &&
  pairRootChecks.all (fun p => qDenPos p.1 && qDenPos p.2) &&
  (List.range 81).all (fun i => qDenPos (lower i) && qDenPos (residual i)) &&
  ([35,36,37,38,39].all (fun i => qDenPos (pairWeight i) && qDenPos (pairRhs i))) &&
  qDenPos dualValue

theorem denominators_positive : denominatorChecks = true := by decide

def expectedLower : Q := q 422652485821054043629 230302800000000000000
def exactDualChecks : Bool :=
  decide (qle dualValue expectedLower) && decide (qle expectedLower dualValue)

theorem exact_dual_value : exactDualChecks = true := by decide


def qRootFloor (r x : Q) : Bool :=
  qRootLower r x &&
  decide (qlt x (qmul (qadd r (q 1 1000000000)) (qadd r (q 1 1000000000))))
theorem pointwise_roots_are_floors :
    pointwiseRoots.all (fun p => qRootFloor p.1 p.2) = true := by decide
theorem pair_roots_are_floors :
    pairRootChecks.all (fun p => qRootFloor p.1 p.2) = true := by decide
theorem slope_is_floor : qRootFloor slopeRoot slopeRadicand = true := by decide
theorem tail_is_floor : qRootFloor tailRoot tailRadicand = true := by decide


def expectedMargin : Q := q 787261054043629 230302800000000000000
def exactMarginChecks : Bool :=
  decide (qle (qsub dualValue (q 1147 625)) expectedMargin) &&
  decide (qle expectedMargin (qsub dualValue (q 1147 625)))
theorem exact_margin : exactMarginChecks = true := by decide


def qEq (a b : Q) : Bool := decide (qle a b) && decide (qle b a)
def pointwiseRootValues : List Q := pointwiseRoots.map Prod.fst
def pointwiseFloorValues : List Q := (List.range 14).map (fun j => pointwiseFloor (j+41))
def pointwiseFloorMatches : Bool := (List.zipWith qEq pointwiseRootValues pointwiseFloorValues).all id
theorem pointwise_floors_match_area_profile : pointwiseFloorMatches = true := by decide

def pairRootValues : List Q := pairRootChecks.map Prod.fst
def pairRhsComputed : List Q :=
  match pairRootValues with
  | r35 :: s35 :: r36 :: s36 :: r37 :: s37 :: r38 :: s38 :: r39 :: s39 :: [] =>
      [qadd r35 s35, qadd r36 s36, qadd r37 s37, qadd r38 s38, qadd r39 s39]
  | _ => []
def pairRhsValues : List Q := [pairRhs 35, pairRhs 36, pairRhs 37, pairRhs 38, pairRhs 39]
def pairRhsMatches : Bool := (List.zipWith qEq pairRhsValues pairRhsComputed).all id
theorem pair_rhs_matches_root_floors : pairRhsMatches = true := by decide
