import Std

/-! Finite integer certificate for the equal-diagonal half-strip. D = 10^5.
The real root existence, secant monotonicity and tiling geometry are
proved in the accompanying manuscript, not asserted by this module. -/
namespace DiagonalStrip80
abbrev Bounds := Nat × Nat
abbrev Row := List Bounds
def D : Nat := 100000
def W0 : Nat := D-1
def W1 : Nat := D
def bs : Row := [(12500,12535),(1310,1350),(4230,4280),(3260,3320),(3550,3630),(3440,3560)]
def B (i : Nat) : Bounds := bs[min i 5]!
def js (i : Nat) : List Nat := if i=0 then [1] else [i-1,i+1]

def sqrtAux (n lo hi : Nat) : Nat → Nat
  | 0 => lo
  | k+1 =>
    let mid := (lo+hi)/2
    if mid*mid ≤ n then sqrtAux n mid hi k else sqrtAux n lo mid k
def hl (x : Nat) : Nat := sqrtAux (D*D-x*x) 0 D 18
def hu (x : Nat) : Nat := hl x+1
def hOK (x : Nat) : Bool := decide (0<x ∧ x<D ∧ 0<hl x ∧
  hl x*hl x ≤ D*D-x*x ∧ D*D-x*x < hu x*hu x)
def gl (x : Nat) : Nat := D*x/hu x
def gu (x : Nat) : Nat := (D*x+hl x-1)/hl x
def gOK (x : Nat) : Bool := hOK x && decide (gl x * hu x ≤ D*x ∧ D*x ≤ gu x*hl x)

def rootOK (i : Nat) : Bool :=
  let (l,u) := B i
  let lows := (js i).map (fun j => W0-l-(B j).2)
  let ups := (js i).map (fun j => W1-u-(B j).1)
  ([l,u,W0-l,W1-u]++lows++ups).all hOK &&
  decide (hu (W0-l)+(lows.map hu).sum < hl l ∧
    hu u < hl (W1-u)+(ups.map hl).sum)

theorem root_certificate : (List.range 7).all rootOK = true := by decide

def referenceOK : Bool :=
  [3500,3560,W0-3500,W0-7000,W1-3560,W1-7120].all hOK &&
  decide (hu (W0-3500)+2*hu (W0-7000) < hl 3500 ∧
    hu 3560 < hl (W1-3560)+2*hl (W1-7120))
theorem reference_certificate : referenceOK = true := by decide

def grange (l u : Nat) : Bounds := (gl l, gu u)

def aCoeff (i : Nat) : Bounds := grange (W0-(B i).2) (W1-(B i).1)
def bCoeff (i : Nat) : Bounds := grange (B i).1 (B i).2
def cCoeff (i j : Nat) : Bounds :=
  grange (W0-(B i).2-(B j).2) (W1-(B i).1-(B j).1)
def coefOK (i : Nat) : Bool :=
  let (l,u) := B i
  ([l,u,W0-u,W1-l]++(js i).map (fun j => W0-u-(B j).2)++
    (js i).map (fun j => W1-l-(B j).1)).all gOK &&
  decide (0<(aCoeff i).1 ∧ 0<(bCoeff i).1) &&
  (js i).all (fun j => decide (0<(cCoeff i j).1))
theorem coefficient_certificate : (List.range 7).all coefOK = true := by decide

def T (row : Row) (i : Nat) : Bounds := row[min i 6]!
def nb (row : Row) (i j : Nat) : Bounds :=
  if i=6 ∧ j=5 then (min (T row 5).1 (T row 6).1, max (T row 5).2 (T row 6).2) else T row j
def derive (row : Row) (i : Nat) : Bounds :=
  let (al,au) := aCoeff i
  let (bl,bu) := bCoeff i
  let neighbors := js i
  let botN := D*al + (neighbors.map (fun j => (cCoeff i j).1*(D-(nb row i j).2))).sum
  let topN := D*au + (neighbors.map (fun j => (cCoeff i j).2*(D-(nb row i j).1))).sum
  let botD := au+bu+(neighbors.map (fun j => (cCoeff i j).2)).sum
  let topD := al+bl+(neighbors.map (fun j => (cCoeff i j).1)).sum
  (max (T row i).1 (botN/botD), min (T row i).2 ((topN+topD-1)/topD))
def sweep (row : Row) : Row := (List.range 7).map (derive row)
def init : Row := List.replicate 7 (0,D)
def iterate (row : Row) : Nat → Row
  | 0 => row
  | n+1 => iterate (sweep row) n
def narrow : Row := iterate init 8

theorem secant_exact_result : narrow = [(60385,62457),(73173,76608),
  (54305,57753),(64024,68154),(59329,64309),(60381,66524),(59669,66424)] := by decide

theorem secant_strict : narrow.all (fun p => decide (D/2<p.1 ∧ p.1≤p.2 ∧ p.2<D)) = true := by decide

theorem no_swap_certificate : [12535,98690,86114].all hOK = true ∧
    98690 < hl 12535 ∧ 16000 < hl 98690 ∧ 12535 < 16000 ∧
    hu 86114 < 51000 ∧ 51000 < 86114 := by decide

theorem area_certificate : D*D/100 < 1310*98690 ∧ D*D/100 < 86114*16000 := by decide

/-- The formal algebra governing a secant between strip-width parameters. -/
theorem difference_equation (a b c d t u v : Rat)
    (h : -b*t+a*(1-t) = -c*(1-t-u)-d*(1-t-v)) :
    (a+b+c+d)*t = a+c*(1-u)+d*(1-v) := by grind

end DiagonalStrip80
#print axioms DiagonalStrip80.root_certificate
#print axioms DiagonalStrip80.reference_certificate
#print axioms DiagonalStrip80.coefficient_certificate
#print axioms DiagonalStrip80.secant_exact_result
#print axioms DiagonalStrip80.secant_strict
#print axioms DiagonalStrip80.no_swap_certificate
#print axioms DiagonalStrip80.area_certificate
#print axioms DiagonalStrip80.difference_equation
