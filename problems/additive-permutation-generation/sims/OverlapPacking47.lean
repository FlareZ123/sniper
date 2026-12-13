import Std

namespace OverlapPacking47

-- The two rows on common variables 0,1 and private variables 2,3.
def pop4 (m : Nat) : Nat := ((List.range 4).filter (fun i => m.testBit i)).length
def fire (m row : Nat) : Nat :=
  if 2 <= pop4 (m &&& row) then m ||| row else m
def closePair (m : Nat) : Nat := fire (fire (fire (fire m 7) 11) 7) 11

-- Exact local forcing: with k old known variables, two seeds minus k/2 suffice.
theorem pairSeed : forall m : Fin 16, exists s : Fin 16,
    (m.val &&& s.val) = 0 /\ closePair (m.val ||| s.val) = 15 /\
    2 * pop4 s.val + pop4 m.val <= 4 := by decide

-- Two known variables force the rest unless they are precisely the private pair.
theorem pairContact : forall m : Fin 16,
    pop4 m.val = 2 -> m.val != 12 -> closePair m.val = 15 := by decide

def incomingMask (u v w x : Nat) : Nat :=
    (if u > 0 then 1 else 0) + (if v > 0 then 2 else 0) +
    (if w > 0 then 4 else 0) + (if x > 0 then 8 else 0)

-- Common vertices have at most one incoming extension, private at most two.
-- Gain 2 - seeds is at least 1/2 + (incoming count)/8.
theorem goodIncoming : forall (u v : Fin 2) (w x : Fin 3),
    0 < u.val+v.val+w.val+x.val -> exists s : Fin 16,
    (incomingMask u.val v.val w.val x.val &&& s.val) = 0 /\
    closePair (incomingMask u.val v.val w.val x.val ||| s.val) = 15 /\
    8 * pop4 s.val + 4 + u.val+v.val+w.val+x.val <= 16 := by decide

-- A size-k overlap component has k+2 vertices and takes two seeds.
theorem largeComponents (k : Nat) (hk : 3<=k) : k<=3*(k-2) := by omega

-- All good blocks and internal/good/exterior bad extensions, times 24.
theorem packingGain (b g i j k : Nat) (hs : i+j+k=b) (hj : j<=6*g) :
    4*(b+g) <= 12*g+6*i+3*j+4*k := by omega

-- Row-disjoint two-row components have conflict degree at most six.
theorem pairComponentBound (t r Bsmall : Nat) (ht : t<=7*r) (hb : Bsmall=2*t) :
    Bsmall<=14*r := by omega

-- X2=2G+1; Bsmall<=84 X, Blarge<=6 X, X=X2/2.
-- The uniquely restricted matching argument gives D+1<=6X+4B.
theorem urForcingGain (X2 D B Bsmall Blarge : Int)
    (hB : B=Bsmall+Blarge) (hs : Bsmall<=42*X2) (hl : Blarge<=3*X2)
    (hf : D+1<=3*X2+4*B) : D+1<=183*X2 := by omega

-- Signed forcing bound, including isolated variables and sparse components.
theorem urSigned (v g s : Int) (hg : 1<=g)
    (h : v-2*g+1<=183*(v-2*s+1)) : 366*s<=182*v+185*g := by omega

theorem isolatedSigned (v g s : Int) (hv : v=1) (hg : g=1) (hs : s=1) :
    366*s<=182*v+185*g := by omega

-- The exact exponent after pinning overlapping variables in a moment union.
theorem urOverlapExponent (a h r q g c c1 s : Int)
    (hl : r+q=a+h) (hs : 366*s<=182*r+185*g)
    (hc : c<=g) (hg : 0<=g) (hc1 : 0<=c1)
    (hq : 2*a+4*c+c1<=q+2*g) :
    366*(a-g+c)+183*s<=366*a+91*(h-a) := by omega

theorem urThreshold (a h : Int) (hh : 91*h<457*a) :
    366*a+91*(h-a)<732*a := by omega

theorem urTreeCorrection (a h : Int) (ha : a<=h+1) :
    366*a<=366*a+91*(h-a)+91 := by omega

end OverlapPacking47
#print axioms OverlapPacking47.pairSeed
#print axioms OverlapPacking47.pairContact
#print axioms OverlapPacking47.goodIncoming
#print axioms OverlapPacking47.largeComponents
#print axioms OverlapPacking47.packingGain
#print axioms OverlapPacking47.pairComponentBound
#print axioms OverlapPacking47.urForcingGain
#print axioms OverlapPacking47.urSigned
#print axioms OverlapPacking47.isolatedSigned
#print axioms OverlapPacking47.urOverlapExponent
#print axioms OverlapPacking47.urThreshold
#print axioms OverlapPacking47.urTreeCorrection
