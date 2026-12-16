import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace NBCapSeventeenCutsAgent57

/- Exact scalar certificates for the Agent57 seventeen-essential-eight-cut
   manuscript. Graphs, true-twin classes, the KKW identity, the electrical
   contraction arguments, transfer-current probabilities, and the graph/packing
   justification of the supplied count table remain analytic. The finite
   declarations below kernel-check the arithmetic at all 74 supplied profiles;
   they are not an end-to-end formalization of the cap theorem. -/

def tau : Rat := 2/9
def nontrueFloor : Rat := 9/40
def delta : Rat := nontrueFloor-tau
def pStar : Rat := (559/630)^7
def pCut : Rat := (13/15)^7
def a : Rat := 1674427/8769900
def m1 : Rat := -4172173/26309700

def rootFloor (k : Nat) : Rat := ((k:Rat)+6)/(8*(k:Rat)-1)

theorem localProbabilityConstants :
    delta=1/360 ∧
    4*tau+4*nontrueFloor=161/90 ∧
    ((8-161/90)/7:Rat)^7=pStar ∧
    ((8-29/15)/7:Rat)^7=pCut ∧
    pStar=17056214739963978319/39389806391670000000 ∧
    pCut=62748517/170859375 ∧
    nontrueFloor≤rootFloor 2 ∧
    nontrueFloor≤rootFloor 4 ∧
    nontrueFloor≤rootFloor 6 := by decide +kernel

/- Grounded equations for the two five-vertex nontrue-edge networks.
   The ground is v; the other potentials are u=x, z, z', and W=w.
   Their interpretation as effective resistance is the analytic bridge. -/
def nontrueNetworkEquations (e : Nat) (x z zp w : Rat) : Prop :=
  8*x-z-6*w=1 ∧
  8*z-x-(e:Rat)*zp-(7-(e:Rat))*w=0 ∧
  8*zp-(e:Rat)*z-(7-(e:Rat))*w=0 ∧
  (26-2*(e:Rat))*w-6*x-(7-(e:Rat))*(z+zp)=0

theorem localNontrueNetworks :
    nontrueNetworkEquations 0 (16/71) (9/71) (7/71) (8/71) ∧
    nontrueNetworkEquations 1 (9/40) (1/8) (1/10) (9/80) ∧
    (9/40:Rat)<16/71 := by
  unfold nontrueNetworkEquations
  decide +kernel

def cutEdgeDenominator (d e : Nat) : Rat :=
  504-8*((d:Rat)^2+(e:Rat)^2)+2*(d:Rat)*(e:Rat)

def cutEdgeFloor (d e : Nat) : Rat :=
  (175-14*((d:Rat)+(e:Rat))-((d:Rat)-(e:Rat))^2)
    /cutEdgeDenominator d e

def cutPairPass (d e : Nat) : Bool :=
  decide (0<cutEdgeDenominator d e ∧
    13/54+(6-(d:Rat)-(e:Rat))/100≤cutEdgeFloor d e)

theorem fourNodeAffineTable :
    (List.range' 1 4).all (fun d =>
      (List.range' 1 4).all (cutPairPass d))=true ∧
    8*cutEdgeFloor 4 2=29/15 ∧
    (8*(13/54)+(48-46)/100:Rat)=2627/1350 ∧
    (2627/1350:Rat)-29/15=17/1350 ∧
    (29/15:Rat)<2627/1350 := by decide +kernel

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

/- Supplied laminar-count table, compressed into its three exact affine rows.
   These encode only n=19..45 for k=2, n=19..36 for k=4, and n=19..47 for k=6.
   The Python certificate recomputes these entries by its integer DP. Lean does
   not prove the DP's graph/packing validity or assert these counts outside
   those finite ranges. -/
def suppliedQ8 (n : Nat) : Nat := n-15
def suppliedQ10 (n k : Nat) : Nat := n-15+(if k=4 then 1 else 0)
def suppliedQ12 (n k : Nat) : Nat := n-15+(if k=4 then 1 else 2)

def expectedQ8 (n k : Nat) : Rat :=
  min (suppliedQ8 n:Rat) ((if k=2 then (1:Rat) else 0)+17*pCut)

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

theorem degreeTwoFiniteProfiles :
    (List.range' 19 27).all (profilePass 2)=true := by decide +kernel

theorem degreeFourFiniteProfiles :
    (List.range' 19 18).all (profilePass 4)=true := by decide +kernel

theorem degreeSixFiniteProfiles :
    (List.range' 19 29).all (profilePass 6)=true := by decide +kernel

theorem finiteProfileCount :
    (List.range' 19 27).length+(List.range' 19 18).length
      +(List.range' 19 29).length=74 := by decide +kernel

theorem displayedFiniteMargins :
    target3 22 2-profileBound 22 2
      =1213326259315230340012787/9723627553202708040000000 ∧
    target3 30 4-profileBound 30 4
      =90358647572734327755256003/4460074427692715819400000000 ∧
    target3 22 6-profileBound 22 6
      =24488962252973393684716439/4449839030268291916200000000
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
def tailConstantTwo : Rat := 157/648+17*pCut/20
def tailConstantFour : Rat := -9/20+17*pCut/20
def tailConstantSix : Rat := -109/162+17*pCut/20

theorem tailCoefficients :
    tailSlope=433202224859366478319/787796127833400000000 ∧
    3*a-tailSlope
      =527270430083104357300673/23029644204953782200000000 ∧
    0<3*a-tailSlope ∧
    (23029644204953782200000000:Rat)*(tailConstantTwo-3*m1)
      =23724824083999874746416576 ∧
    (23029644204953782200000000:Rat)*(tailConstantFour-6*m1)
      =18737843459320897675416576 ∧
    (23029644204953782200000000:Rat)*(tailConstantSix-9*m1)
      =24562001364189668359416576 := by decide +kernel

-- Universal tails after clearing the checked positive denominator. N is n-1.
theorem degreeTwoTail (N : Nat) (h : 45≤N) :
    23724824083999874746416576<527270430083104357300673*N := by omega

theorem degreeFourTail (N : Nat) (h : 36≤N) :
    18737843459320897675416576<527270430083104357300673*N := by omega

theorem degreeSixTail (N : Nat) (h : 47≤N) :
    24562001364189668359416576<527270430083104357300673*N := by omega

#print axioms localProbabilityConstants
#print axioms localNontrueNetworks
#print axioms fourNodeAffineTable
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

end NBCapSeventeenCutsAgent57
