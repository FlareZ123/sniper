import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace NBCapDegreeSpecificCutsAgent57

/- Exact arithmetic supplement for the degree-specific essential-eight-cut
   corollary. Root degree2 permits24 cuts; root degree4 permits18. Orders19..22
   are supplied by the separate analytic high-cut theorems. Graphs, electrical
   identities, probability and reserve bounds, endpoint convexity, and the
   graph/packing justification of the supplied count table remain analytic.
   These44 finite profiles and two integer tails are not an end-to-end
   formalization of the cap theorem. -/

def tau : Rat := 2/9
def nontrueFloor : Rat := 9/40
def delta : Rat := nontrueFloor-tau
def pStar : Rat := (559/630)^7
def pCut : Rat := (13/15)^7
def a : Rat := 1674427/8769900
def m1 : Rat := -4172173/26309700

def rootFloor (k : Nat) : Rat := ((k:Rat)+6)/(8*(k:Rat)-1)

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
    +(beta+(1/4-beta)*pStar)*nn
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
    +(beta+(1/4-beta)*pStar)*nn+2*(1-beta)*(1-w)+correction
    -reserve n 2 (2*w)

def rootTwoBound (n : Nat) (beta correction : Rat) : Rat :=
  let mm := edgeCount n 2
  max (rootTwoAt n beta correction (5/9))
      (rootTwoAt n beta correction ((mm+47)/(mm+96)))

/- Supplied count table only for n=23..51,k=2 and n=23..37,k=4.
   The Python supplement recomputes each entry using the inherited integer DP.
   No count or graph/packing theorem outside these ranges is asserted here. -/
def suppliedQ8 (n : Nat) : Nat := n-15
def suppliedQ10 (n k : Nat) : Nat := n-15+(if k=4 then 1 else 0)
def suppliedQ12 (n k : Nat) : Nat := n-15+(if k=4 then 1 else 2)
def essentialLimit (k : Nat) : Rat := if k=2 then 24 else 18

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

theorem localConstants :
    delta=1/360 ∧
    pStar=17056214739963978319/39389806391670000000 ∧
    pCut=62748517/170859375 ∧
    essentialLimit 2=24 ∧ essentialLimit 4=18 := by decide +kernel

theorem degreeTwoFiniteProfiles :
    (List.range' 23 29).all (profilePass 2)=true := by decide +kernel

theorem degreeFourFiniteProfiles :
    (List.range' 23 15).all (profilePass 4)=true := by decide +kernel

theorem finiteProfileCount :
    (List.range' 23 29).length+(List.range' 23 15).length=44 := by decide +kernel

theorem displayedFiniteMargins :
    target3 25 2-profileBound 25 2
      =2849768189324830276709057/64930802411189135925000000 ∧
    target3 30 4-profileBound 30 4
      =8459993768299642983118147/4460074427692715819400000000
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
    max (rootTailGeneralAt 4 (4*rootFloor 4)) (rootTailGeneralAt 4 4) = -9/20
      := by decide +kernel

def tailSlope : Rat := 8/15+pStar/20-11/2160
def tailConstantTwo : Rat := 157/648+24*pCut/20
def tailConstantFour : Rat := -9/20+18*pCut/20

theorem tailCoefficients :
    tailSlope=433202224859366478319/787796127833400000000 ∧
    3*a-tailSlope
      =527270430083104357300673/23029644204953782200000000 ∧
    0<3*a-tailSlope ∧
    (23029644204953782200000000:Rat)*(tailConstantTwo-3*m1)
      =26685016390184260942999872 ∧
    (23029644204953782200000000:Rat)*(tailConstantFour-6*m1)
      =19160728074490095703499904 := by decide +kernel

theorem firstTailMargins :
    target3 52 2-tailSlope*51-tailConstantTwo
      =68591848018020426444817/7676548068317927400000000 ∧
    target3 38 4-tailSlope*37-tailConstantFour
      =348277838584765516624997/23029644204953782200000000 ∧
    0<target3 52 2-tailSlope*51-tailConstantTwo ∧
    0<target3 38 4-tailSlope*37-tailConstantFour := by decide +kernel

-- Universal tails after clearing the checked positive denominator; N=n-1.
theorem degreeTwoTail (N : Nat) (h : 51≤N) :
    26685016390184260942999872<527270430083104357300673*N := by omega

theorem degreeFourTail (N : Nat) (h : 37≤N) :
    19160728074490095703499904<527270430083104357300673*N := by omega

#print axioms localConstants
#print axioms degreeTwoFiniteProfiles
#print axioms degreeFourFiniteProfiles
#print axioms finiteProfileCount
#print axioms displayedFiniteMargins
#print axioms rootTailConstants
#print axioms tailCoefficients
#print axioms firstTailMargins
#print axioms degreeTwoTail
#print axioms degreeFourTail

end NBCapDegreeSpecificCutsAgent57
