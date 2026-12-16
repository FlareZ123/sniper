import Std
/-! Exact finite-field arithmetic for the degree-eleven mixed pair.
Base q=4 uses t^2+t+1, the other bases are prime. Encoded digits are
ascending polynomial coefficients; red is X^11 modulo the monic f.
All tests are ordinary kernel decide, not native_decide. -/
namespace MixedOdd53
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def addB (q a b : Nat) : Nat := if q=4 then Nat.xor a b else (a+b)%q
def negB (q a : Nat) : Nat := if q=4 then a else (q-a)%q
def mulB (q a b : Nat) : Nat := if q=4 then
  if a=0 || b=0 then 0 else if a=1 then b else if b=1 then a
  else if a=2 && b=2 then 3 else if a=3 && b=3 then 2 else 1
  else (a*b)%q
private def addAux (q : Nat) : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => addB q (a%q) (b%q)+q*addAux q n (a/q) (b/q)
private def smulAux (q c : Nat) : Nat → Nat → Nat
  | 0,_ => 0
  | n+1,a => mulB q c (a%q)+q*smulAux q c n (a/q)
def addK (q a b : Nat) : Nat := addAux q 11 a b
def smulK (q c a : Nat) : Nat := smulAux q c 11 a
def negK (q a : Nat) : Nat := smulK q (negB q 1) a
def shiftK (q red a : Nat) : Nat :=
  addK q ((q*a)%(q^11)) (smulK q (a/q^10) red)
private def mulAux (q red : Nat) : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => addK q (smulK q (b%q) a) (mulAux q red n (shiftK q red a) (b/q))
def mulK (q red a b : Nat) : Nat := mulAux q red 11 a b
private def powAux (q red : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0,_,_,acc => acc
  | n+1,a,e,acc => powAux q red n (mulK q red a a) (e/2)
      (if e%2=1 then mulK q red acc a else acc)
def powK (q red a e : Nat) : Nat := powAux q red 28 a e 1

def red (q : Nat) : Nat := if q=3 then 593 else if q=4 then 836589 else 23585617
def f (q : Nat) : List Nat := if q=3 then [1,1,1,0,2,1,0,0,0,0,0,1]
  else if q=4 then [1,3,2,3,3,0,0,3,0,3,0,1]
  else [3,2,1,1,4,3,1,4,0,3,3,1]
def evalB (q : Nat) (f : List Nat) (x : Nat) : Nat :=
  f.foldr (fun a z => addB q a (mulB q x z)) 0

def digit (q x p : Nat) : Nat := x/q^p%q

def invB (q a : Nat) : Nat := if q=4 then (if a=2 then 3 else if a=3 then 2 else a)
  else if q=3 then a else (if a=2 then 3 else if a=3 then 2 else a)

def reduceK (q : Nat) (E : List (Nat×Nat)) (x : Nat) : Nat :=
  E.foldl (fun u (p,w) => addK q u (smulK q (negB q (digit q u p)) w)) x

def insertPivot (a : Nat×Nat) : List (Nat×Nat) → List (Nat×Nat)
  | [] => [a]
  | b::bs => if a.1>b.1 then a::b::bs else b::insertPivot a bs

def insertK (q : Nat) (E : List (Nat×Nat)) (x : Nat) : List (Nat×Nat) :=
  let u := reduceK q E x
  if u=0 then E else
    let p := ((List.range 11).filter (fun j => digit q u j != 0)).getLast!
    insertPivot (p,smulK q (invB q (digit q u p)) u) E

def rankK (q : Nat) (xs : List Nat) : Nat := (xs.foldl (insertK q) []).length

def mat (q : Nat) : List (Nat×Nat) :=
  if q=3 then [(1,0),(0,1),(164075,93001),(55486,96440),(63803,62139)]
  else if q=4 then [(1,0),(0,1),(725894,4129670),(3659547,3509287),(3047649,219228)]
  else [(1,0),(0,1),(33903159,22419280),(48332440,48061684),(23571424,22908857)]

def detV (q : Nat) (x y : Nat×Nat) : Nat :=
  addK q (mulK q (red q) x.1 y.2) (negK q (mulK q (red q) x.2 y.1))
def dets (q : Nat) : List (List Nat) := if q=3 then
  [[0,1,93001,96440,62139],[2,0,91924,32240,120961],[166076,164075,0,107742,92963],
   [166363,55486,155706,0,13231],[124035,63803,166159,6779,0]]
  else if q=4 then
  [[0,1,4129670,3509287,219228],[1,0,725894,3659547,3047649],[4129670,725894,0,3875576,3233684],
   [3509287,3659547,3875576,0,1800192],[219228,3047649,3233684,1800192,0]]
  else
  [[0,1,22419280,48061684,22908857],[4,0,27128246,12702710,35510606],
   [38612745,33903159,0,2700595,33257345],[12504721,48332440,9503305,0,25995124],
   [38110048,23571424,25434055,35039406,0]]

def checkModulus (q : Nat) : Bool :=
  (powK q (red q) q (q^11) == q) &&
  (List.range q).all (fun a => evalB q (f q) a != 0) &&
  (List.range 11).all (fun i => digit q (red q) i == negB q ((f q)[i]!))

def projective5 (q : Nat) : List Nat :=
  (List.range (q^5)).filter (fun x =>
    match ((List.range 5).map (digit q x)).find? (· != 0) with
    | some a => a==1
    | none => false)

def support (q x : Nat) : List Nat := (List.range 5).map (fun j =>
    (List.range 5).foldl (fun z i => addK q z (smulK q (digit q x i) ((dets q)[i]![j]!))) 0)
def check (q x : Nat) : Bool :=
  let D := support q x
  rankK q (D++D.map (shiftK q (red q))) == 8

theorem modulus3 : checkModulus 3 = true := by decide +kernel
theorem modulus4 : checkModulus 4 = true := by decide +kernel
theorem modulus5 : checkModulus 5 = true := by decide +kernel
theorem table3 : (mat 3).map (fun v => (mat 3).map (detV 3 v)) = dets 3 := by decide +kernel
theorem table4 : (mat 4).map (fun v => (mat 4).map (detV 4 v)) = dets 4 := by decide +kernel
theorem table5 : (mat 5).map (fun v => (mat 5).map (detV 5 v)) = dets 5 := by decide +kernel
theorem counts : (projective5 3).length=121 ∧ (projective5 4).length=341 ∧ (projective5 5).length=781 := by decide +kernel
-- The exact all-projective statements, rather than a sampled rank test.
theorem support3_0 : ((projective5 3).drop 0 |>.take 20).all (check 3)=true := by decide +kernel
theorem support3_20 : ((projective5 3).drop 20 |>.take 20).all (check 3)=true := by decide +kernel
theorem support3_40 : ((projective5 3).drop 40 |>.take 20).all (check 3)=true := by decide +kernel
theorem support3_60 : ((projective5 3).drop 60 |>.take 20).all (check 3)=true := by decide +kernel
theorem support3_80 : ((projective5 3).drop 80 |>.take 20).all (check 3)=true := by decide +kernel
theorem support3_100 : ((projective5 3).drop 100 |>.take 20).all (check 3)=true := by decide +kernel
theorem support3_120 : ((projective5 3).drop 120 |>.take 20).all (check 3)=true := by decide +kernel
theorem support4_0 : ((projective5 4).drop 0 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_20 : ((projective5 4).drop 20 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_40 : ((projective5 4).drop 40 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_60 : ((projective5 4).drop 60 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_80 : ((projective5 4).drop 80 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_100 : ((projective5 4).drop 100 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_120 : ((projective5 4).drop 120 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_140 : ((projective5 4).drop 140 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_160 : ((projective5 4).drop 160 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_180 : ((projective5 4).drop 180 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_200 : ((projective5 4).drop 200 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_220 : ((projective5 4).drop 220 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_240 : ((projective5 4).drop 240 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_260 : ((projective5 4).drop 260 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_280 : ((projective5 4).drop 280 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_300 : ((projective5 4).drop 300 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_320 : ((projective5 4).drop 320 |>.take 20).all (check 4)=true := by decide +kernel
theorem support4_340 : ((projective5 4).drop 340 |>.take 20).all (check 4)=true := by decide +kernel
theorem support5_0 : ((projective5 5).drop 0 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_20 : ((projective5 5).drop 20 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_40 : ((projective5 5).drop 40 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_60 : ((projective5 5).drop 60 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_80 : ((projective5 5).drop 80 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_100 : ((projective5 5).drop 100 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_120 : ((projective5 5).drop 120 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_140 : ((projective5 5).drop 140 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_160 : ((projective5 5).drop 160 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_180 : ((projective5 5).drop 180 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_200 : ((projective5 5).drop 200 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_220 : ((projective5 5).drop 220 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_240 : ((projective5 5).drop 240 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_260 : ((projective5 5).drop 260 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_280 : ((projective5 5).drop 280 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_300 : ((projective5 5).drop 300 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_320 : ((projective5 5).drop 320 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_340 : ((projective5 5).drop 340 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_360 : ((projective5 5).drop 360 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_380 : ((projective5 5).drop 380 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_400 : ((projective5 5).drop 400 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_420 : ((projective5 5).drop 420 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_440 : ((projective5 5).drop 440 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_460 : ((projective5 5).drop 460 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_480 : ((projective5 5).drop 480 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_500 : ((projective5 5).drop 500 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_520 : ((projective5 5).drop 520 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_540 : ((projective5 5).drop 540 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_560 : ((projective5 5).drop 560 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_580 : ((projective5 5).drop 580 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_600 : ((projective5 5).drop 600 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_620 : ((projective5 5).drop 620 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_640 : ((projective5 5).drop 640 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_660 : ((projective5 5).drop 660 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_680 : ((projective5 5).drop 680 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_700 : ((projective5 5).drop 700 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_720 : ((projective5 5).drop 720 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_740 : ((projective5 5).drop 740 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_760 : ((projective5 5).drop 760 |>.take 20).all (check 5)=true := by decide +kernel
theorem support5_780 : ((projective5 5).drop 780 |>.take 20).all (check 5)=true := by decide +kernel
#print axioms modulus3
#print axioms modulus4
#print axioms modulus5
#print axioms table3
#print axioms table4
#print axioms table5
#print axioms counts
#print axioms support3_0
#print axioms support3_20
#print axioms support3_40
#print axioms support3_60
#print axioms support3_80
#print axioms support3_100
#print axioms support3_120
#print axioms support4_0
#print axioms support4_20
#print axioms support4_40
#print axioms support4_60
#print axioms support4_80
#print axioms support4_100
#print axioms support4_120
#print axioms support4_140
#print axioms support4_160
#print axioms support4_180
#print axioms support4_200
#print axioms support4_220
#print axioms support4_240
#print axioms support4_260
#print axioms support4_280
#print axioms support4_300
#print axioms support4_320
#print axioms support4_340
#print axioms support5_0
#print axioms support5_20
#print axioms support5_40
#print axioms support5_60
#print axioms support5_80
#print axioms support5_100
#print axioms support5_120
#print axioms support5_140
#print axioms support5_160
#print axioms support5_180
#print axioms support5_200
#print axioms support5_220
#print axioms support5_240
#print axioms support5_260
#print axioms support5_280
#print axioms support5_300
#print axioms support5_320
#print axioms support5_340
#print axioms support5_360
#print axioms support5_380
#print axioms support5_400
#print axioms support5_420
#print axioms support5_440
#print axioms support5_460
#print axioms support5_480
#print axioms support5_500
#print axioms support5_520
#print axioms support5_540
#print axioms support5_560
#print axioms support5_580
#print axioms support5_600
#print axioms support5_620
#print axioms support5_640
#print axioms support5_660
#print axioms support5_680
#print axioms support5_700
#print axioms support5_720
#print axioms support5_740
#print axioms support5_760
#print axioms support5_780
end MixedOdd53
