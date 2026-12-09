import DualPolarReal97
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace DualPolarExtend97
open DualPolarReal97
local infixl:65 " +ₚ " => add
local infixl:65 " -ₚ " => fun p q => add p (neg q)
local infixl:70 " *ₚ " => mul
local infixr:80 " ^ₚ " => power
local infixr:75 " •ₚ " => scale

def aNum : Poly := const 261265 -ₚ 83122 •ₚ av +ₚ
  30257 •ₚ (av ^ₚ 2) -ₚ 10034 •ₚ (av ^ₚ 3)
def qNum : Poly := const 15 +ₚ 4 •ₚ av
def ad : Int := 100000
def qd : Int := 4

-- Negative cubic discriminant divided by (q-1)^3, evaluated at
-- A=aNum/ad, q=qNum/qd, multiplied by ad^6 qd^7.
def discSub : Poly :=
  dExpanded.foldl (fun acc t => acc +ₚ
    (-t.2.2 * ad^(6-t.1) * qd^(7-t.2.1)) •ₚ
    ((aNum ^ₚ t.1) *ₚ (qNum ^ₚ t.2.1))) []

-- P=6250000 q^8 N evaluated at the same A,q, cleared by ad^4 qd^12.
def pivotSub : Poly :=
  let a := aNum
  let q := qNum
  let e := a +ₚ const ad
  let q2 := q ^ₚ 2
  let q3 := q ^ₚ 3
  let v1 := 25 •ₚ q -ₚ const (28*qd)
  let v2 := 25 •ₚ q -ₚ const (22*qd)
  let v3 := 25 •ₚ q2 +ₚ (22*qd) •ₚ q -ₚ const (50*qd^2)
  let v4 := 25 •ₚ q3 +ₚ (22*qd) •ₚ q2 -ₚ const (50*qd^3)
  let m1 := (a ^ₚ 2) *ₚ v1 *ₚ v2 *ₚ (q ^ₚ 4) -ₚ
    (2500*ad*qd) •ₚ ((q3 -ₚ (qd^3) •ₚ zv) *ₚ
      (e *ₚ q2 +ₚ (ad*qd^2) •ₚ zv))
  let m2 := (a ^ₚ 2) *ₚ v3 *ₚ v4 *ₚ q +ₚ
    (2500*ad*qd^5) •ₚ ((q -ₚ qd •ₚ zv) *ₚ (e +ₚ ad •ₚ zv))
  let m3 := (2500*ad*qd^3) •ₚ (q2 *ₚ (a ^ₚ 2) *ₚ v2 *ₚ
    (q2 -ₚ (qd^2) •ₚ zv) *ₚ (e *ₚ q +ₚ (ad*qd) •ₚ zv) *ₚ v4)
  m1 *ₚ m2 +ₚ m3

-- Homogeneous interval transform x=3X/(20(1+X)), z=Y/(1+Y).
-- Out-of-range binomial indices are excluded before Nat subtraction.
def hCoeff (p : Poly) (m n k l : Nat) : Int :=
  p.foldl (fun s t =>
    if t.1 ≤ k && t.2.1 ≤ l then
      s + t.2.2 * (3:Int)^t.1 * (20:Int)^(m-t.1) *
        ico (m-t.1) (k-t.1) * ico (n-t.2.1) (l-t.2.1)
    else s) 0

def posCert (p : Poly) (m n : Nat) : Bool :=
  p.all (fun t => t.1 ≤ m && t.2.1 ≤ n) &&
  (List.range (m+1)).all (fun k => (List.range (n+1)).all (fun l =>
    0 < hCoeff p m n k l))

-- All partial derivative coefficients after A=12/5+x, q=15/4+y,
-- scaled by 5^6*4^7, as opposed to the old q=39/10 lower corner.
def dShiftNew (k l : Nat) : Int :=
  dExpanded.foldl (fun s t =>
    if k ≤ t.1 && l ≤ t.2.1 then
      s + t.2.2 * ico t.1 k * ico t.2.1 l *
      (12:Int)^(t.1-k) * (15:Int)^(t.2.1-l) *
      (5:Int)^(6-t.1+k) * (4:Int)^(7-t.2.1+l)
    else s) 0

theorem discriminant_monotone_A :
    (List.range 6).all (fun i => (List.range 8).all
      (fun j => 0 < dShiftNew (i+1) j)) = true := by decide
theorem discriminant_monotone_q :
    (List.range 7).all (fun j => 0 < dShiftNew 0 (j+1)) = true := by decide

theorem disc_lower_curve : posCert discSub 25 0 = true := by decide
theorem pivot_lower_curve : posCert pivotSub 24 4 = true := by decide

#print axioms discriminant_monotone_A
#print axioms discriminant_monotone_q
#print axioms disc_lower_curve
#print axioms pivot_lower_curve
end DualPolarExtend97
