import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace NBCapRootNeighborCutsAgent57

/- Root-neighbor leaf refinement: exact arithmetic for essential-eight-cut
   allowances29,19,18 at root degrees2,4,6. Orders19..22 use the separate high-cut
   theorems. Graphs, the local leverage and probability lemmas, electrical
   identities, endpoint convexity, and the graph/packing justification of the
   supplied count table remain analytic. This is not a formalization of the
   entire graph theorem. -/

def tau : Rat := 2/9
def nontrueFloor : Rat := 9/40
def delta : Rat := nontrueFloor-tau
def pStar : Rat := (559/630)^7
def pCut : Rat := (13/15)^7
def a : Rat := 1674427/8769900
def m1 : Rat := -4172173/26309700

def rootFloor (k : Nat) : Rat := ((k:Rat)+6)/(8*(k:Rat)-1)
def neighborBase (k : Nat) : Rat := 559/630-(rootFloor k-nontrueFloor)/7
def neighborGain (k : Nat) : Rat := (k:Rat)*(pStar-(neighborBase k)^7)

def target3 (n k : Nat) : Rat :=
  3*((n:Rat)-1)*a+3*(k:Rat)/2*m1

def edgeCount (n k : Nat) : Rat := 4*((n:Rat)-1)+(k:Rat)/2
def uBound (n k : Nat) : Rat := (edgeCount n k-1)/(edgeCount n k+48)
def vBound (n k : Nat) : Rat :=
  (edgeCount n k-1)/(edgeCount n k-1+((k:Rat)-1)^2)

def trueMaxNat (n k : Nat) : Nat := 3*(n-1)/2+(if k=6 then 1 else 0)
def trueMax (n k : Nat) : Rat := (trueMaxNat n k:Rat)

def reserve (n k : Nat) (mu : Rat) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n k
  let uu := uBound n k
  delta*((mm-(k:Rat))*uu-nn+mu-trueMax n k*(uu-tau))

def generalAt (n k : Nat) (beta correction mu : Rat) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n k
  let uu := uBound n k
  let vv := vBound n k
  let ell := rootFloor k
  (tau+uu)*(nn-mu)-tau*uu*(mm-(k:Rat))
    +(ell+vv)*mu-ell*vv*(k:Rat)
    +(beta+(1/4-beta)*pStar)*nn-(1/4-beta)*neighborGain k
    +(2/(k:Rat)-beta)*(((k:Rat)-mu)/((k:Rat)-1))^(k-1)
    +correction-reserve n k mu

def generalBound (n k : Nat) (beta correction : Rat) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n k
  let lo := (k:Rat)*rootFloor k
  let hi := min ((k:Rat)*vBound n k) (nn-tau*(mm-(k:Rat)))
  max (generalAt n k beta correction lo) (generalAt n k beta correction hi)

def rootTwoAt (n : Nat) (beta correction w : Rat) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n 2
  let uu := uBound n 2
  (tau+uu)*(nn-2*w)-tau*uu*(mm-2)+2*w^2
    +(beta+(1/4-beta)*pStar)*nn-(1/4-beta)*neighborGain 2+2*(1-beta)*(1-w)+correction
    -reserve n 2 (2*w)

def rootTwoBound (n : Nat) (beta correction : Rat) : Rat :=
  let mm := edgeCount n 2
  max (rootTwoAt n beta correction (5/9))
      (rootTwoAt n beta correction ((mm+47)/(mm+96)))

/- Supplied count table only for n=23..55,k=2; n=23..37,k=4; n=23..48,k=6.
   Python recomputes these entries using the inherited DP. Lean does not prove
   the DP graph/packing reduction or counts outside these ranges. -/
def suppliedQ8 (n : Nat) : Nat := n-15
def suppliedQ10 (n k : Nat) : Nat := n-15+(if k=4 then 1 else 0)
def suppliedQ12 (n k : Nat) : Nat := n-15+(if k=4 then 1 else 2)
def essentialLimit (k : Nat) : Rat := if k=2 then 29 else if k=4 then 19 else 18

def expectedQ8 (n k : Nat) : Rat :=
  min (suppliedQ8 n:Rat) ((if k=2 then (1:Rat) else 0)+essentialLimit k*pCut)

def correction (n k B : Nat) : Rat :=
  expectedQ8 n k/20
    +(if 12≤B then (suppliedQ10 n k:Rat)/30 else 0)
    +(if 14≤B then (suppliedQ12 n k:Rat)/42 else 0)

def boundAtCutoff (n k B : Nat) : Rat :=
  if k=2 then rootTwoBound n (2/(B:Rat)) (correction n k B)
  else generalBound n k (2/(B:Rat)) (correction n k B)

def profileBound (n k : Nat) : Rat :=
  min (boundAtCutoff n k 10)
    (min (boundAtCutoff n k 12) (boundAtCutoff n k 14))

def profilePass (k n : Nat) : Bool := decide (profileBound n k<target3 n k)

theorem neighborLeafConstants :
    delta=1/360 ∧
    neighborBase 2=425/504 ∧ neighborBase 4=68227/78120 ∧
    neighborBase 6=104579/118440 ∧
    0<neighborGain 2 ∧ 0<neighborGain 4 ∧ 0<neighborGain 6 ∧
    essentialLimit 2=29 ∧ essentialLimit 4=19 ∧ essentialLimit 6=18
      := by decide +kernel

theorem degreeTwoFiniteProfiles :
    (List.range' 23 33).all (profilePass 2)=true := by decide +kernel

theorem degreeFourFiniteProfiles :
    (List.range' 23 15).all (profilePass 4)=true := by decide +kernel

theorem degreeSixFiniteProfiles :
    (List.range' 23 26).all (profilePass 6)=true := by decide +kernel

theorem finiteProfileCount :
    (List.range' 23 33).length+(List.range' 23 15).length
      +(List.range' 23 26).length=74 := by decide +kernel

theorem displayedFiniteMargins :
    target3 27 2-profileBound 27 2
      =107790952836771375921129231623/7483467531303594890035200000000 ∧
    target3 30 4-profileBound 30 4
      =6961911340132960837884116685268840243/2316189972252527836367392891699200000000 ∧
    target3 23 6-profileBound 23 6
      =151310808978383910228761351380070200759321/30999433911198075438735079831737139200000000
      := by decide +kernel

def rootTailTwoAt (w : Rat) : Rat :=
  2/9-(22/9)*w+2*w^2+(8/5)*(1-w)-delta*(2*w-1)+1/20

def rootTailGeneralAt (k : Nat) (mu : Rat) : Rat :=
  let ell := rootFloor k
  let eta : Rat := if k=6 then 1 else 0
  (k:Rat)/9-(k:Rat)*ell+(ell-tau)*mu
    +(2/(k:Rat)-1/5)*(((k:Rat)-mu)/((k:Rat)-1))^(k-1)
    -delta*(mu-(k:Rat)/2-7*eta/9)

theorem rootTailConstants :
    max (rootTailTwoAt (5/9)) (rootTailTwoAt 1)=157/648 ∧
    max (rootTailGeneralAt 4 (4*rootFloor 4)) (rootTailGeneralAt 4 4) = -9/20 ∧
    max (rootTailGeneralAt 6 (6*rootFloor 6)) (rootTailGeneralAt 6 6) = -109/162
      := by decide +kernel

def tailSlope : Rat := 8/15+pStar/20-11/2160
def tailConstantTwo : Rat := 157/648+29*pCut/20-neighborGain 2/20
def tailConstantFour : Rat := -9/20+19*pCut/20-neighborGain 4/20
def tailConstantSix : Rat := -109/162+18*pCut/20-neighborGain 6/20

theorem tailCoefficients :
    3*a-tailSlope
      =527270430083104357300673/23029644204953782200000000 ∧
    0<3*a-tailSlope ∧
    (188658845326981383782400000000:Rat)*(3*a-tailSlope)
      =4319399363240790895007113216 ∧
    (188658845326981383782400000000:Rat)*(tailConstantTwo-3*m1)
      =233475741793456231837000995861 ∧
    (83717709840452813362676851507200000000:Rat)*(3*a-tailSlope)
      =1916741417292629004335048750191874048 ∧
    (83717709840452813362676851507200000000:Rat)*(tailConstantFour-6*m1)
      =70429924351214728236912573160426795653 ∧
    (95578932922501774220149269779251200000000:Rat)*(3*a-tailSlope)
      =2188307583930944699676582304071447339008 ∧
    (95578932922501774220149269779251200000000:Rat)*(tailConstantSix-9*m1)
      =103275594646739813572977859149027981422673 := by decide +kernel

-- N=n-1; the checked positive denominators clear the rational tail bounds.
theorem degreeTwoTail (N : Nat) (h : 55≤N) :
    233475741793456231837000995861<4319399363240790895007113216*N := by omega

theorem degreeFourTail (N : Nat) (h : 37≤N) :
    70429924351214728236912573160426795653<1916741417292629004335048750191874048*N := by omega

theorem degreeSixTail (N : Nat) (h : 48≤N) :
    103275594646739813572977859149027981422673<2188307583930944699676582304071447339008*N := by omega

#print axioms neighborLeafConstants
#print axioms degreeTwoFiniteProfiles
#print axioms degreeFourFiniteProfiles
#print axioms degreeSixFiniteProfiles
#print axioms finiteProfileCount
#print axioms displayedFiniteMargins
#print axioms rootTailConstants
#print axioms tailCoefficients
#print axioms degreeTwoTail
#print axioms degreeFourTail
#print axioms degreeSixTail

end NBCapRootNeighborCutsAgent57
