import Std

namespace NBCapHighcut20to22Agent57

/- Exact scalar certificates for high-cut degree-eight caps at orders 20--22.
   Graph reductions, centroid/laminar count completeness, the six exceptional
   template classification, and the Green inverse calculations remain analytic
   or are checked by the accompanying exact Python script. No graph theorem is
   asserted by these declarations. All displayed divisions below are rational.
   `decide +kernel` is used so the decisions are kernel checked. -/

def tau : Rat := 2/9
def nontrueFloor : Rat := 9/40
def leafOld : Rat := (8/9)^7
def leafStar : Rat := (559/630)^7
def a : Rat := 1674427/8769900
def m1 : Rat := -4172173/26309700
def target3 (n k : Nat) : Rat := 3*((n:Rat)-1)*a + 3*(k:Rat)/2*m1
def edgeCount (n k : Nat) : Rat := 4*((n:Rat)-1)+(k:Rat)/2
def uBound (n k : Nat) : Rat := (edgeCount n k-1)/(edgeCount n k+48)
def vBound (n k : Nat) : Rat :=
  (edgeCount n k-1)/(edgeCount n k-1+((k:Rat)-1)^2)
def rootFloor (k : Nat) : Rat := ((k:Rat)+6)/(8*(k:Rat)-1)

def twinMax (n : Nat) : Rat :=
  let nn := n-1
  let rr := nn%5
  ((10*(nn/5)+rr*(rr-1)/2 : Nat) : Rat)

def reserve (n k : Nat) (mu : Rat) : Rat :=
  (nontrueFloor-tau)*
    ((edgeCount n k-(k:Rat))*uBound n k-((n:Rat)-1)+mu
      -twinMax n*(uBound n k-tau))

def boundAt (n k : Nat) (leaf correction : Rat) (useReserve : Bool)
    (mu : Rat) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n k
  let uu := uBound n k
  let vv := vBound n k
  let ell := rootFloor k
  (tau+uu)*(nn-mu)-tau*uu*(mm-(k:Rat))
    +(ell+vv)*mu-ell*vv*(k:Rat)
    +(1/7+(1/4-1/7)*leaf)*nn
    +(2/(k:Rat)-1/7)*(((k:Rat)-mu)/((k:Rat)-1))^(k-1)
    +correction-(if useReserve then reserve n k mu else 0)

def scalarBound (n k : Nat) (leaf correction : Rat) (useReserve : Bool) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n k
  let lo := (k:Rat)*rootFloor k
  let hi := min ((k:Rat)*vBound n k) (nn-tau*(mm-(k:Rat)))
  max (boundAt n k leaf correction useReserve lo)
      (boundAt n k leaf correction useReserve hi)

def correction20 (k : Nat) : Rat :=
  if k=4 then 5/20+6/30+6/42
  else if k=6 then 4/20+5/30+7/42
  else 5/20+5/30+7/42

def correction21 (k : Nat) : Rat :=
  if k=4 then 6/20+7/30+7/42
  else if k=6 then 5/20+6/30+8/42
  else 6/20+6/30+8/42

def correction22 (k : Nat) : Rat :=
  if k=4 then 7/20+8/30+8/42
  else if k=6 then 6/20+7/30+9/42
  else 7/20+7/30+9/42

def bound20 (k : Nat) : Rat := scalarBound 20 k leafOld (correction20 k) false
def bound21 (k : Nat) : Rat := scalarBound 21 k leafStar (correction21 k) false
def bound22 (k : Nat) : Rat := scalarBound 22 k leafStar (correction22 k) true

theorem nontrueEdgeAndStarConstants :
    (2:Rat)/(9-1/8)=16/71 ∧
    (2:Rat)/(9-1/9)=9/40 ∧
    (16/71:Rat)>nontrueFloor ∧
    nontrueFloor-tau=1/360 ∧
    4*tau+4*nontrueFloor=161/90 ∧
    ((8-161/90:Rat)/7)^7=leafStar ∧
    leafStar<leafOld := by decide +kernel

theorem chordReserveConstants :
    twinMax 22=40 ∧
    reserve 22 6 (72/47)=98597/2284200 ∧
    reserve 22 6 3=287/6075 ∧
    0<reserve 22 6 (72/47) ∧
    0<reserve 22 6 3 := by decide +kernel

theorem orderTwentyMargins :
    target3 20 2-bound20 2=75686704238029/815619774532500 ∧
    target3 20 4-bound20 4=56366971504679/701433006097950 ∧
    target3 20 6-bound20 6=181276347047509858/4935519160639790625 ∧
    bound20 2<target3 20 2 ∧
    bound20 4<target3 20 4 ∧
    bound20 6<target3 20 6 := by decide +kernel

theorem orderTwentyOneMargins :
    target3 21 2-bound21 2=
      1704377202447578362928939/23106409685636961474000000 ∧
    target3 21 4-bound21 4=
      19937025695535908680673/537358364782254918000000 ∧
    target3 21 6-bound21 6=
      14246104316325107855289797/2702375216489959982622000000 ∧
    bound21 2<target3 21 2 ∧
    bound21 4<target3 21 4 ∧
    bound21 6<target3 21 6 := by decide +kernel

theorem orderTwentyTwoMargins :
    target3 22 2-bound22 2=
      843786893044715838412787/9723627553202708040000000 ∧
    target3 22 4-bound22 4=
      46854957048641685971319277/1611563324475543558840000000 ∧
    target3 22 6-bound22 6=
      7520029469779518762352747/889967806053658383240000000 ∧
    bound22 2<target3 22 2 ∧
    bound22 4<target3 22 4 ∧
    bound22 6<target3 22 6 := by decide +kernel

/- The following list is the six exact Green values produced by the Python
   inversions. This theorem checks their comparisons only, not those inversions
   or their association with the six graphs. -/
def exceptionalValues : List Rat :=
  [570058421/193635468, 8746170013/2981464200,
   19725817223/6745993956, 14847221/5092308,
   306851681/105241032, 24593537027/8457009444]

theorem exceptionalTemplateScalarBounds :
    exceptionalValues.length=6 ∧
    exceptionalValues.all (fun value => decide (3*value<target3 22 6))=true
    := by decide +kernel

#print axioms nontrueEdgeAndStarConstants
#print axioms chordReserveConstants
#print axioms orderTwentyMargins
#print axioms orderTwentyOneMargins
#print axioms orderTwentyTwoMargins
#print axioms exceptionalTemplateScalarBounds

end NBCapHighcut20to22Agent57
