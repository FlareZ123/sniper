import Lean

theorem mixedBandLoss (h ell Mx My x y I E miss J k : Int)
    (hK : E >= x+y+Mx+My-h) (hx : Mx >= ell) (hy : My >= ell)
    (hk : k <= 2*ell+2) (hm : miss >= h-k)
    (hJ : J = E-I+miss) : J >= x+y-I-2 := by omega

theorem twoPoolCap (b x y z L q d t m : Int)
    (hb : b = x+y+z) (hz : z<=t) (hxy : x+y<=L-q+2*t+2)
    (hL : L=m-q-d) (hq : q=d+t) : b+3*d<=m+t+2 := by omega

theorem smallPoolTwoClusters (b d q t s w : Int)
    (hq : q=d+t) (ht : t>=1) (hm : t<=d-2) (hb : b<=3*t+1)
    (hw : w>=min b d) (hs : s>=b+2*q-1+w) : s>2*b+2*d-1 := by omega

theorem smallPoolThreeClusters (b d q t s : Int)
    (hq : q=d+t) (hd : d>=2) (hb : b<=3*t+1) (hs : s>=b+3*q) :
    s>2*b+2*d-1 := by omega

theorem oneSideGap (b L q d t m : Int)
    (hL : L=m-q-d) (hq : q=d+t) (ht : t>=1)
    (hb : b<=L-q-1+t) : b+3*d<m+1 := by omega

theorem mixedClusterCardinality (s b q W1 W2 hl hr e : Int)
    (hS : s>=W1+W2+2*q+e)
    (hE : e>=b-1-max 0 (W2-hl)-max 0 (W1-hr)) :
    s>=b+2*q-1+min W1 hr+min W2 hl := by omega

def apcWitness (p : Nat) : Nat :=
  let m := (p+1)/2
  (List.range (m/3)).foldl (fun a i =>
    let e := i+1
    if e*(m-2*e)*(p-2*a)>a*(m-2*a)*(p-2*e) then e else a) 1

def apcCheckDT (p d t e : Nat) : Bool :=
  let m := (p+1)/2
  let q := d+t
  let L := m-q-d
  if L<q then true else
  let b := min (m-2*d) (L-q+3*t+2)
  if b<2 then true else
  let s2 := max (2*b+q) (b+2*q-1+min b d)
  let s3 := max (2*b+q) (b+3*q)
  decide (b*d*(p-2*e)<e*(m-2*e)*s2) &&
  decide (b*d*(p-2*e)<e*(m-2*e)*s3)

def apcCheckP (p : Nat) : Bool :=
  if p==33 then true else
  let m := (p+1)/2
  let e := apcWitness p
  (List.range (m/2-1)).all (fun i =>
    let d := i+2
    (List.range (d-2)).all (fun j => apcCheckDT p d (j+1) e))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem apcFinite29to59 : (List.range 16).all (fun i => apcCheckP (29+2*i)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem apcFinite61to85 : (List.range 13).all (fun i => apcCheckP (61+2*i)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem apcFinite87to111 : (List.range 13).all (fun i => apcCheckP (87+2*i)) = true := by decide

theorem largeProductSmallB (b d t : Int) (hb : b>=0) (hbd : b<=d) (ht : t>=0) (htd : t<=d) :
  25*b*d <= 2*(b+3*d-t)*(2*b+2*d+2*t) := by
  have h1 := Int.mul_nonneg (show 0<=d-b by omega) (show 0<=3*d-b by omega)
  have h2 := Int.mul_nonneg ht (show 0<=2*d-t by omega)
  have h3 := Int.mul_nonneg hb (show 0<=d by omega)
  grind

theorem largeProductMiddleB (b d t : Int) (hb : d<=b) (hbd : b<=2*d) (ht : t>=0) (htd : t<=d) :
  25*b*d <= 2*(b+3*d-t)*(b+3*d+2*t) := by
  have h1 := Int.mul_nonneg (show 0<=2*d-b by omega) (show 0<=9*d-2*b by omega)
  have h2 := Int.mul_nonneg ht (show 0<=b+3*d-2*t by omega)
  grind

theorem largeProductHighB (b d t : Int) (hd : d>=0) (hb : b>=3*d) (ht : t>=0) (htd : t<=d) :
  25*b*d <= 2*(b+3*d-t)*(2*b+d+t) := by
  have h1 := Int.mul_nonneg (show 0<=b-3*d by omega) (show 0<=4*b-d by omega)
  have h2 := Int.mul_nonneg (show 0<=d-t by omega) (show 0<=b-d+t by omega)
  have h3 := Int.mul_nonneg hd hd
  grind

theorem largeProductBoundaryBelow (b d t : Int) (hd : d>=0) (hb : b>=2*d) (ht : t>=0) (h : t<=b-2*d) :
  25*b*d <= 2*(b+3*d-t)*(2*b+d+t) := by
  have h1 := Int.mul_nonneg (show 0<=b-2*d-t by omega) (show 0<=2*(b-2*d)+t by omega)
  have h2 := Int.mul_nonneg hd (show 0<=b-2*d by omega)
  grind

theorem largeProductBoundaryAbove (b d t : Int) (hd : d>=0) (hb : b>=2*d) (ht : t<=d) (h : t>=b-2*d) :
  25*b*d <= 2*(b+3*d-t)*(b+3*d+2*t) := by
  have h1 := Int.mul_nonneg (show 0<=t-(b-2*d) by omega) (show 0<=7*d-b-2*t by omega)
  have h2 := Int.mul_nonneg hd (show 0<=b-2*d by omega)
  grind

#print axioms mixedBandLoss
#print axioms twoPoolCap
#print axioms smallPoolTwoClusters
#print axioms smallPoolThreeClusters
#print axioms oneSideGap
#print axioms mixedClusterCardinality
#print axioms apcFinite29to59
#print axioms apcFinite61to85
#print axioms apcFinite87to111
#print axioms largeProductSmallB
#print axioms largeProductMiddleB
#print axioms largeProductHighB
#print axioms largeProductBoundaryBelow
#print axioms largeProductBoundaryAbove
