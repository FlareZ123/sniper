import Std

/- Exact finite certificate for the 41 interior orders with 2 <= floor sqrt r < 8, except 6.
   Coordinates (a,b) are (a+b*sqrt r)/r for phases; for relative Phi they are a+b*sqrt r.
   The prose bridge proves all right endpoints outside the orbit of 0 are singleton,
   and the sign test agrees with real order for nonsquare r. -/
namespace CloitreRawClassification59
abbrev Q := Int × Int

def ltQ (r : Nat) (x y : Q) : Bool := Id.run do
  let a := x.1-y.1
  let b := x.2-y.2
  if a == 0 then return b < 0
  if b == 0 then return a < 0
  if a > 0 && b > 0 then return false
  if a < 0 && b < 0 then return true
  if a > 0 then return a*a < (r : Int)*b*b
  return a*a > (r : Int)*b*b

def normOK (r : Nat) (x : Q) : Bool := !ltQ r x (0,0) && ltQ r x (Int.ofNat r,0)

def approx : Nat → Int
  | 7 => 26457
  | 11 => 33166
  | 12 => 34641
  | 13 => 36055
  | 14 => 37416
  | 18 => 42426
  | 19 => 43588
  | 20 => 44721
  | 21 => 45825
  | 22 => 46904
  | 23 => 47958
  | 27 => 51961
  | 28 => 52915
  | 29 => 53851
  | 30 => 54772
  | 31 => 55677
  | 32 => 56568
  | 33 => 57445
  | 34 => 58309
  | 38 => 61644
  | 39 => 62449
  | 40 => 63245
  | 41 => 64031
  | 42 => 64807
  | 43 => 65574
  | 44 => 66332
  | 45 => 67082
  | 46 => 67823
  | 47 => 68556
  | 51 => 71414
  | 52 => 72111
  | 53 => 72801
  | 54 => 73484
  | 55 => 74161
  | 56 => 74833
  | 57 => 75498
  | 58 => 76157
  | 59 => 76811
  | 60 => 77459
  | 61 => 78102
  | 62 => 78740
  | _ => 0

def modQ (r : Nat) (x : Q) : Q :=
  let q := (10000*x.1+approx r*x.2) / ((r : Int)*10000)
  (x.1-(r : Int)*q,x.2)

def breaks (r : Nat) : List Q := (List.range r).map fun j => modQ r (0,Int.ofNat j)
def rel (r : Nat) (br : List Q) (x : Q) : Q :=
  let n := (br.filter fun y => !ltQ r x y).length
  (x.1-Int.ofNat (n-1),x.2)

def minOK (r : Nat) (br : List Q) (K : Q) : Bool :=
  let lo : Q := (Int.ofNat r,-1)
  let pts := lo :: br.filter (fun x => !ltQ r x lo)
  pts.all (fun x => !ltQ r (rel r br x) K) && pts.any (fun x => rel r br x == K)

def endpointOK (r : Nat) (br : List Q) (K e : Q) : Bool :=
  !ltQ r e (0,0) && ltQ r e (Int.ofNat r,-1) &&
  !br.contains e && rel r br e == K && e.1 % (r : Int) != 0

def phaseCheck (r : Nat) (br : List Q) (K e : Q) (n : Int) (want : Bool) : Bool :=
  let x := modQ r (e.1,e.2+n)
  normOK r x && (ltQ r (rel r br x) K == want)

def splitOK (r : Nat) (br : List Q) (K e : Q) (a b : Nat) : Bool :=
  a > 0 && b > 0 &&
  (List.range (a-1)).all (fun n => phaseCheck r br K e (-Int.ofNat (n+1)) false) &&
  phaseCheck r br K e (-Int.ofNat a) true &&
  (List.range (b-1)).all (fun n => phaseCheck r br K e (Int.ofNat (n+1)) false) &&
  phaseCheck r br K e (Int.ofNat b) true

abbrev Witness := Nat × Q × Q × Q × Nat × Nat

def certOK : Witness → Bool
  | (r,K,e,f,a,b) =>
    let br := breaks r
    br.all (normOK r) && minOK r br K && endpointOK r br K e && endpointOK r br K f &&
    e.1 % (r : Int) != f.1 % (r : Int) &&
    splitOK r br K e a b && splitOK r br K f a b

def witnesses0 : List Witness := [
  (7, (-13, 5), (-13, 5), (-12, 5), 2, 1),
  (11, (-30, 9), (-25, 9), (-24, 9), 1, 2),
  (12, (-35, 10), (-29, 10), (-27, 10), 1, 2),
  (13, (-11, 3), (-10, 3), (-9, 3), 2, 1),
  (14, (-41, 11), (-41, 11), (-40, 11), 2, 1)
]

def witnesses1 : List Witness := [
  (18, (-68, 16), (-62, 16), (-61, 16), 1, 3),
  (19, (-17, 4), (-17, 4), (-16, 4), 3, 1),
  (20, (-77, 17), (-75, 17), (-73, 17), 3, 1),
  (21, (-41, 9), (-41, 9), (-40, 9), 2, 1),
  (22, (-19, 4), (-14, 4), (-12, 4), 3, 1)
]

def witnesses2 : List Witness := [
  (23, (-91, 19), (-91, 19), (-90, 19), 2, 1),
  (27, (-130, 25), (-123, 25), (-122, 25), 1, 4),
  (28, (-111, 21), (-111, 21), (-110, 21), 4, 1),
  (29, (-54, 10), (-53, 10), (-52, 10), 3, 1),
  (30, (-149, 27), (-147, 27), (-144, 27), 3, 1)
]

def witnesses3 : List Witness := [
  (31, (-28, 5), (-26, 5), (-25, 5), 2, 1),
  (32, (-159, 28), (-158, 28), (-156, 28), 2, 1),
  (33, (-162, 28), (-153, 28), (-152, 28), 3, 1),
  (34, (-169, 29), (-169, 29), (-168, 29), 2, 1),
  (38, (-222, 36), (-214, 36), (-213, 36), 1, 5)
]

def witnesses4 : List Witness := [
  (39, (-194, 31), (-182, 31), (-181, 31), 1, 12),
  (40, (-235, 37), (-233, 37), (-231, 37), 4, 1),
  (41, (-38, 6), (-38, 6), (-37, 6), 3, 1),
  (42, (-248, 38), (-245, 38), (-242, 38), 3, 1),
  (43, (-85, 13), (-85, 13), (-83, 13), 2, 1)
]

def witnesses5 : List Witness := [
  (44, (-173, 26), (-171, 26), (-170, 26), 2, 1),
  (45, (-134, 20), (-134, 20), (-133, 20), 2, 1),
  (46, (-89, 13), (-86, 13), (-85, 13), 2, 1),
  (47, (-281, 41), (-281, 41), (-280, 41), 2, 1),
  (51, (-350, 49), (-341, 49), (-340, 49), 1, 6)
]

def witnesses6 : List Witness := [
  (52, (-50, 7), (-50, 7), (-49, 7), 5, 1),
  (53, (-153, 21), (-152, 21), (-151, 21), 4, 1),
  (54, (-51, 7), (-51, 7), (-49, 7), 3, 1),
  (55, (-104, 14), (-103, 14), (-102, 14), 3, 1),
  (56, (-391, 52), (-388, 52), (-384, 52), 3, 1)
]

def witnesses7 : List Witness := [
  (57, (-53, 7), (-50, 7), (-49, 7), 2, 1),
  (58, (-114, 15), (-114, 15), (-113, 15), 2, 1),
  (59, (-54, 7), (-46, 7), (-43, 7), 3, 1),
  (60, (-419, 54), (-418, 54), (-416, 54), 2, 1),
  (61, (-118, 15), (-100, 15), (-98, 15), 4, 1)
]

def witnesses8 : List Witness := [
  (62, (-433, 55), (-433, 55), (-432, 55), 2, 1)
]

def witnesses : List Witness := witnesses0 ++ witnesses1 ++ witnesses2 ++ witnesses3 ++ witnesses4 ++ witnesses5 ++ witnesses6 ++ witnesses7 ++ witnesses8

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert0 : witnesses0.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert1 : witnesses1.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert2 : witnesses2.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert3 : witnesses3.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert4 : witnesses4.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert5 : witnesses5.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert6 : witnesses6.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert7 : witnesses7.all certOK = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert8 : witnesses8.all certOK = true := by decide

theorem smallCertificates : witnesses.all certOK = true := by
  simp [witnesses, List.all_append, cert0, cert1, cert2, cert3, cert4, cert5, cert6, cert7, cert8]

set_option maxRecDepth 100000 in
theorem exactCoverage : witnesses.map (fun x => x.1) =
  (((List.range 8).drop 2).flatMap fun s =>
    ((List.range (2*s)).drop 2).map fun t => s*s+t).filter (· != 6) := by decide

#print axioms smallCertificates
#print axioms exactCoverage
end CloitreRawClassification59
