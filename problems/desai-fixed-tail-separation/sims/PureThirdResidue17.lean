import Std
namespace PureThirdResidue17

-- The denominator-cleared third affine-count coefficient.
def p3 (d u w v : Int) : Int :=
  -6*d^3*u+4*d^3*w+4*d^3-30*d^2*u-d^2*v+24*d^2*w+18*d^2
    -30*d*u+44*d*w+38*d+24*w+24

theorem thirdNumerator (d u w v : Int) :
  p3 d u w v =
    (d+2)*(8*d*(d+1)-6*u*(d+1)^2+4*w*(d+1)*(d+3)-3*u*(d-1)*(d+3))
      -d*(v*d-12-6*u)-(d-1)*(d+2)*(4*d-3*u*(d+1))-2*(d+3)*(d-4) := by
  unfold p3
  grind

theorem p3AtZero (u w v : Int) : p3 0 u w v = 24*(w+1) := by unfold p3; grind
theorem p3AtMinusOne (u w v : Int) : p3 (-1) u w v = 6*u-v := by unfold p3; grind
theorem p3AtMinusTwo (u w v : Int) : p3 (-2) u w v = -4*(3*u+v+3) := by unfold p3; grind

-- CRT reconstruction and its exact quotient identities.
def a (v : Int) : Int := 12*(8*v-511)
def x (k v : Int) : Int := 19-k+2*v
def b (k v : Int) : Int := -2*(x k v)^2-120*(x k v)-2304
def t (k v : Int) : Int := -3456-96*(k+19-2*v)-(2*a v-b k v)

theorem quotientD (d u w v k j n U : Int)
    (hu : 12*u=k*(d+1)+19-2*v)
    (hU : 48*U=a v+(a v-b k v)*(d+1)+j*(d+1)*(d+2))
    (hn : n*d=1152*w+2*j-t k v) :
    48*(U+72+24*(u+w))=d*(j*d+a v-b k v+3*j+96*k+n) := by
  unfold t at hn
  grind

theorem quotientD1 (d u v k j U : Int)
    (hu : 12*u=k*(d+1)+19-2*v)
    (hU : 48*U=a v+(a v-b k v)*(d+1)+j*(d+1)*(d+2)) :
    24*(2*U+9*v+132+78*u)=(d+1)*(a v-b k v+j*(d+2)+156*k) := by
  unfold a at *
  grind

theorem quotientD2 (d u v k j U : Int)
    (hu : 12*u=k*(d+1)+19-2*v)
    (hU : 48*U=a v+(a v-b k v)*(d+1)+j*(d+1)*(d+2)) :
    16*(3*U+2*(3*u+v)^2+30*(3*u+v)+144)=
      (d+2)*(a v-b k v+j*(d+1)+4*k*x k v+120*k+2*k^2*(d+2)) := by
  have hx : 4*(3*u+v)=k*(d+2)+x k v := by unfold x; grind
  have hx2 := congrArg (fun z : Int => z*z) hx
  unfold b at *
  grind

-- Finite reduction: modulo 1152, u changes by multiples of 96.
def kvs : List (Int × Int) := [(1,1),(1,2),(1,3),(1,4),(1,5),(3,2),(3,3),(3,4),(3,5),(3,6)]
def secondOK (d k v : Int) : Bool :=
  let num := k*(d+1)+19-2*v
  let u := num/12
  num%12==0 && (v+3*u-3)%2==0 && (d%6!=4 || (v+3*u-3)%3==0)

def j0 (d k v : Int) : Int :=
  (-(a v-b k v+4*k*x k v+120*k+2*k*k*(d+2))*(d+1)^3)%16

def jmax (k v : Int) : Int := 48*(5-v)+24*k

def n0 (d k v j : Int) : Int := (-(j*(d+3)+a v-b k v))%48

def passN (d k v j n : Int) : Bool :=
  n≤288-72*k && (n*d+t k v-2*j)%1152==0

def survivors (d k v : Int) : List (Int × Int) :=
  if !secondOK d k v then [] else
  (List.range 14).flatMap fun i =>
    let j := j0 d k v+16*Int.ofNat i
    if j>jmax k v || (a v-b k v+j*(d+2)+156*k)%24!=0 then [] else
      (List.range 5).filterMap fun l =>
        let n := n0 d k v j+48*Int.ofNat l
        if passN d k v j n then some (j,n) else none

def residueOK (d : Int) : Bool := kvs.any fun (k,v) => !(survivors d k v).isEmpty

def allNpositive (d : Int) : Bool := kvs.all fun (k,v) => (survivors d k v).all fun (_,n) => n>=4

def blockCount (i : Nat) : Nat := ((List.range 24).filter fun j => residueOK (Int.ofNat (48*i+2*j))).length

def blockPositive (i : Nat) : Bool := (List.range 24).all fun j => allNpositive (Int.ofNat (48*i+2*j))

-- To keep kernel reduction shallow, split into 24 blocks of 24 even residues.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem residueCount : (List.range 24).map blockCount = [8,7,8,7,6,10,8,7,8,7,6,10,8,7,8,7,6,10,8,7,8,7,6,10] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem residuePositive : (List.range 24).all blockPositive = true := by decide

end PureThirdResidue17
#print axioms PureThirdResidue17.thirdNumerator
#print axioms PureThirdResidue17.quotientD
#print axioms PureThirdResidue17.quotientD1
#print axioms PureThirdResidue17.quotientD2
#print axioms PureThirdResidue17.residueCount
#print axioms PureThirdResidue17.residuePositive
#print axioms PureThirdResidue17.p3AtZero
#print axioms PureThirdResidue17.p3AtMinusOne
#print axioms PureThirdResidue17.p3AtMinusTwo
