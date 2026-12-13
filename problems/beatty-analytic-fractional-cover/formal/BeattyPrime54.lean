import Std

namespace BeattyPrime54
abbrev Vec := List Int
abbrev Mat := List Vec

def conv (a b : Vec) : Vec :=
  (List.range a.length).map fun i =>
    ((List.range a.length).map fun j => a[(i+a.length-j)%a.length]! * b[j]!).sum

def scale (s : Int) (a : Vec) : Vec := a.map (s * ·)
def words (a : Vec) : Nat → List Vec
  | 0 => [[]]
  | n+1 => a.flatMap fun i => (words a n).map (i::·)

def cyc (a : Vec) (m j : Nat) (s : Int) : Vec :=
  (List.range a.length).map fun i => s*a[(m*i+j)%a.length]!

def canonical (a : Vec) : Bool :=
  (List.range a.length).all fun j => [-1,1].all fun s => decide (a ≤ cyc a 1 j s)

def pats (p : Nat) : List Vec := (words [-1,0,1] p).filter fun a =>
  a.sum==0 && a.any (·!=0) && canonical a

def ac (a : Vec) : Vec := (List.range a.length).map fun j =>
  ((List.range a.length).map fun i => a[i]! * a[(i+j)%a.length]!).sum

def dot (a b : Vec) : Int := (a.zip b |>.map fun (x,y) => x*y).sum

-- Necessary modular vanishing of the cyclotomic trace, using a common
-- denominator product. If a denominator is zero the filter retains the pair.
def traceFilter (q : Int) (powers : Mat) (a b : Vec) : Bool :=
  let A := powers.map fun v => dot a v % q
  let B := powers.map fun v => dot b v % q
  let D : Vec := A.zip B |>.map fun (x,y) => (x+y)%q
  if D.any (·==0) then true else
    let N : Vec := A.zip B |>.map fun (x,y) => (x-y)%q
    let S := (List.range D.length).map fun i =>
      (N[i]! * ((D.take i ++ D.drop (i+1)).foldl (·*·) (1 : Int))) % q
    S.sum % q == 0

def powers51 : Mat := [[1,47062,92630,80483,80277],[1,92630,80277,47062,80483]]
def powers52 : Mat := [[1,17035,6951,90505,86050],[1,6951,86050,17035,90505]]
def powers71 : Mat := [[1,33669,67556,74732,76228,43540,4283],[1,67556,76228,4283,33669,74732,43540],[1,74732,4283,67556,43540,33669,76228]]
def powers72 : Mat := [[1,25525,86351,69727,88829,39149,90934],[1,86351,88829,90934,25525,69727,39149],[1,69727,90934,86351,39149,25525,88829]]

def filter5 (a b : Vec) : Bool := traceFilter 100151 powers51 (ac a) (ac b) && traceFilter 100271 powers52 (ac a) (ac b)
def filter7 (a b : Vec) : Bool := traceFilter 100003 powers71 (ac a) (ac b) && traceFilter 100129 powers72 (ac a) (ac b)

def cases5 : List (Int × Vec) := [(5,[-8,-3,7,7,-3]),(5,[-6,-1,4,4,-1]),(5,[-4,1,1,1,1]),(5,[-3,-3,2,2,2])]
def cases7 : List (Int × Vec) := [(7,[-6,1,1,1,1,1,1]),(14,[-9,-2,-2,5,-2,5,5]),(203,[-127,-50,97,27,41,-43,55])]

def orbit (c : Vec) : List Vec := (List.range (c.length-1)).flatMap fun m =>
  (List.range c.length).flatMap fun j => [-1,1].map (cyc c (m+1) j)

def fit (cs : List (Int×Vec)) (a b : Vec) : Bool := cs.any fun (d,c) =>
  (orbit c).any fun r => conv r a == scale d b || conv r b == scale d a

def classTable (p : Nat) (fil : Vec → Vec → Bool) (cs : List (Int×Vec)) : Bool :=
  let ps := pats p
  ps.all fun a => ps.all fun b => !fil a b || fit cs a b

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem patternCounts : (pats 5).length=5 ∧ (pats 7).length=28 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem classify5 : classTable 5 filter5 cases5 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem classify7 : classTable 7 filter7 cases7 = true := by decide

-- Each witness is an integer graph vector (x,y), with numerator c and
-- denominator d for the circulant T, and with at most two zero residues.
def witnessOK (t : Int × Vec × Vec × Vec) : Bool :=
  let (d,c,x,y):=t
  x.sum==0 && y.sum==0 && conv c x==scale d y &&
  ((x++y).filter fun v => v%3==0).length<=2

def smallWitnesses : List (Int × Vec × Vec × Vec) := [
  (5, [-8,-3,7,7,-3], [5,5,5,5,-20], [15,-35,-35,15,40]),
  (5, [-6,-1,4,4,-1], [5,5,5,5,-20], [5,-20,-20,5,30]),
  (5, [-4,1,1,1,1], [5,5,5,5,-20], [-5,-5,-5,-5,20]),
  (5, [-3,-3,2,2,2], [5,5,5,5,-20], [15,-10,-10,-10,15]),
  (7, [-6,1,1,1,1,1,1], [7,7,7,7,7,14,-49], [-7,-7,-7,-7,-7,-14,49]),
  (14, [-9,-2,-2,5,-2,5,5], [1,1,-1,2,-1,-2,0], [-1,-1,1,-2,0,1,2]),
  (203, [-127,-50,97,27,41,-43,55], [1,-1,0,-1,-1,1,1], [-1,1,1,0,1,-1,-1])]

theorem smallWitnessChecks : smallWitnesses.all witnessOK = true := by decide

-- The unique exceptional length-eleven class needs a four-zero correction.
def exC : Vec := [-25,-3,8,-3,-3,-3,8,8,8,-3,8]
def exX : Vec := [0,0,1,1,1,2,1,1,2,8,-17]
def exY : Vec := [4,-4,1,1,4,-3,-3,-5,2,-10,13]
def exH1 : Vec := [1,1,-3,1,0,0,0,0,0,0,0]
def exH2 : Vec := [1,1,0,-3,0,0,1,0,0,0,0]

def correction (s : Int) (h : Vec) : Bool :=
  h.sum==0 && ((exX++scale s exY).zip (scale 33 h ++ scale s (conv exC h))).all fun (v,w) =>
    v%3 != 0 || w>0

theorem exceptionalWitness : exX.sum=0 ∧ exY.sum=0 ∧ conv exC exX = scale 33 exY := by decide

theorem exceptionalBothCorrections : correction 1 exH1 = true ∧ correction (-1) exH2 = true := by decide

#print axioms patternCounts
#print axioms classify5
#print axioms classify7
#print axioms smallWitnessChecks
#print axioms exceptionalWitness
#print axioms exceptionalBothCorrections
end BeattyPrime54
