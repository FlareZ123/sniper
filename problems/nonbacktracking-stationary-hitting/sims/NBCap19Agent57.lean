import Std

namespace NBCap19Agent57

/- Exact scalar certificates for the Agent57 cap manuscript.
   These declarations do not formalize graphs, USTs, completeness of the
   low-cut graph generator, or the electrical bridge. Those proofs are in
   the accompanying manuscript. All divisions below are rational. -/

def tau : Rat := 2/9
def leaf8 : Rat := (8/9)^7
def a : Rat := 1674427/8769900
def m1 : Rat := -4172173/26309700
def target3 (n k : Nat) : Rat := 3*((n:Rat)-1)*a + 3*(k:Rat)/2*m1
def edgeCount (n k : Nat) : Rat := 4*((n:Rat)-1)+(k:Rat)/2
def uBound (n k : Nat) : Rat := (edgeCount n k-1)/(edgeCount n k+48)
def vBound (n k : Nat) : Rat :=
  (edgeCount n k-1)/(edgeCount n k-1+((k:Rat)-1)^2)
def rootFloor (k : Nat) : Rat := ((k:Rat)+6)/(8*(k:Rat)-1)

def generalAt (n k : Nat) (beta correction mu : Rat) : Rat :=
  let nn : Rat := (n:Rat)-1
  let mm := edgeCount n k
  let uu := uBound n k
  let vv := vBound n k
  let ell := rootFloor k
  (tau+uu)*(nn-mu)-tau*uu*(mm-(k:Rat))
    +(ell+vv)*mu-ell*vv*(k:Rat)
    +(beta+(1/4-beta)*leaf8)*nn
    +(2/(k:Rat)-beta)*(((k:Rat)-mu)/((k:Rat)-1))^(k-1)
    +correction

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
    +(beta+(1/4-beta)*leaf8)*nn+2*(1-beta)*(1-w)+correction

def rootTwoBound (n : Nat) (beta correction : Rat) : Rat :=
  let mm := edgeCount n 2
  max (rootTwoAt n beta correction (5/9))
      (rootTwoAt n beta correction ((mm+47)/(mm+96)))

def highcutBound (n k : Nat) : Rat :=
  if k=2 then rootTwoBound n (1/5) (1/20)
  else if k=6 ∧ n≤21 then generalBound n k (1/6) (((n:Rat)-15)/30)
  else generalBound n k (1/5) 0

def profilePass (k n : Nat) : Bool := decide (highcutBound n k < target3 n k)

theorem finiteHighcutProfiles :
    (List.range' 19 23).all (profilePass 2) = true ∧
    (List.range' 19 11).all (profilePass 4) = true ∧
    (List.range' 19 26).all (profilePass 6) = true := by decide +kernel

def slope : Rat := 8/15+leaf8/20

theorem tailCoefficients :
    slope = 13278872/23914845 ∧
    3*a-slope = 245107130243/13982053277700 ∧
    0 < 3*a-slope ∧
    (13982053277700:Rat)*(131/540-3*m1)=10043733928284 ∧
    (13982053277700:Rat)*(-4/9-6*m1)=7089336846558 ∧
    (13982053277700:Rat)*(-2/3-9*m1)=10634005269837 := by decide +kernel

-- Universal tails after clearing the positive denominator. N is n-1.
theorem degreeTwoTail (N : Nat) (h : 41≤N) :
    10043733928284 < 245107130243*N := by omega

theorem degreeFourTail (N : Nat) (h : 29≤N) :
    7089336846558 < 245107130243*N := by omega

theorem degreeSixTail (N : Nat) (h : 44≤N) :
    10634005269837 < 245107130243*N := by omega

def packCorrection (k : Nat) : Rat :=
  if k=4 then 4/20+5/30+5/42 else 4/20+4/30+6/42

theorem orderNineteenHighcut :
    target3 19 2-generalBound 19 2 (1/7) (packCorrection 2)
      =53398014298499/438622189859700 ∧
    target3 19 4-generalBound 19 4 (1/7) (packCorrection 4)
      =120869576594/906244193925 ∧
    target3 19 6-generalBound 19 6 (1/7) (packCorrection 6)
      =52812187562009/1874112993036900 ∧
    generalBound 19 2 (1/7) (packCorrection 2)<target3 19 2 ∧
    generalBound 19 4 (1/7) (packCorrection 4)<target3 19 4 ∧
    generalBound 19 6 (1/7) (packCorrection 6)<target3 19 6 := by decide +kernel

theorem exactMinimalCapCurrents :
    (9/16:Rat)*(55/104)+7*(1/16)*(7/104)=17/52 ∧
    2*(1/6:Rat)*(5/31)+6*(1/9)*(7/62)=4/31 ∧
    2*(17/52:Rat)+7*(4/31)=1255/806 ∧
    2*(1255/806:Rat)=1255/403 := by decide +kernel

theorem sharpDegreeFourComparison :
    target3 19 4-3*(1255/403)=3*(463189/85506525) ∧
    (0:Rat)<463189/85506525 ∧
    generalBound 19 4 (1/7) (packCorrection 4)<3*(1255/403) := by decide +kernel

#print axioms finiteHighcutProfiles
#print axioms tailCoefficients
#print axioms degreeTwoTail
#print axioms degreeFourTail
#print axioms degreeSixTail
#print axioms orderNineteenHighcut
#print axioms exactMinimalCapCurrents
#print axioms sharpDegreeFourComparison

end NBCap19Agent57
