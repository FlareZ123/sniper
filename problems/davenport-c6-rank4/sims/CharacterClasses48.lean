import Std
namespace DavenportChars48

def pop (n : Nat) (k : Nat) : Nat := (List.range k).countP (fun i => n.testBit i)
def parity (n : Nat) : Nat := pop n 4 % 2
def support (xs : List Nat) : Nat := xs.foldl (fun r i => r ||| (1 <<< i)) 0
-- The actual binary column at position i is i+4, not an arbitrary abstract code.
def dual (a : Nat) : Nat := support ((List.range 12).filter (fun i => parity (a &&& (i+4)) == 1))
def duals : List Nat := (List.range 16).map dual
def valid (m : Nat) : Bool := duals.all (fun r => pop (m &&& r) 12 % 2 == 0)
def triples : List (Nat × Nat × Nat) := (List.range 12).flatMap (fun i => (List.range 12).flatMap (fun j => ((List.range 12).filter (fun k => i < j && j < k)).map (fun k => (i,j,k))))
def tm (t : Nat × Nat × Nat) : Nat := support [t.1,t.2.1,t.2.2]
def minClass (m : Nat) (k : Nat) : List Nat := (duals.map (fun r => m ^^^ r)).filter (fun x => pop x 12 <= k)
def sameSet (a b : List Nat) : Bool := a.all b.contains && b.all a.contains
def min3 (m : Nat) : Nat := (minClass m 3).foldl min 4096

def row (i : Nat) := i / 4
def low (i : Nat) := i % 4
def shift (i h : Nat) := 4 * row i + (low i ^^^ h)
def ell (d k : Nat) : Nat := if k == 0 || k == d then 0 else 1

def twoRow (i j k : Nat) : List Nat :=
  let d := low i ^^^ low j
  let r := 3 - (row i + row k)
  let s := 1 ^^^ ell d (low i) ^^^ ell d (low k)
  let mate := support [shift k d] ||| support (((List.range 4).filter (fun t => ell d t == s)).map (fun t => 4*r+t))
  [support [i,j,k],mate]

def expected (t : Nat × Nat × Nat) : List Nat :=
  let (i,j,k) := t
  if row i == row k then [tm t]
  else if row i == row j then twoRow i j k
  else if row j == row k then twoRow j k i
  else
    let a := low i ^^^ low j ^^^ low k
    if a == 0 then [tm t]
    else ((List.range 4).filter (fun h => h != a)).map (fun h => support [shift i h,shift j h,shift k h])

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem dualWeights : duals.Nodup ∧ (duals.filter (fun x => pop x 12 == 6)).length = 12 ∧ (duals.filter (fun x => pop x 12 == 8)).length = 3 := by decide

theorem tripleCount : triples.length = 220 := by decide

theorem exactTripleClass : triples.all (fun t => sameSet (minClass (tm t) 3) (expected t)) = true := by decide

theorem everyTripleMinimum : triples.all (fun t => (minClass (tm t) 3).all (fun x => pop x 12 == 3)) = true := by decide

def reps : List Nat := ((triples.map (fun t => min3 (tm t))).eraseDups)
def avoiding (g : Nat) : List Nat := reps.filter (fun m => (minClass m 3).all (fun x => !x.testBit g))

theorem classCounts : reps.length = 116 ∧ (reps.filter (fun x => (minClass x 3).length == 1)).length = 28 ∧ (reps.filter (fun x => (minClass x 3).length == 2)).length = 72 ∧ (reps.filter (fun x => (minClass x 3).length == 3)).length = 16 := by decide

def duplicate (w g : Nat) := if w.testBit g then w ||| 4096 else w

def augClass (m g : Nat) : List Nat := (duals.map (fun w => m ^^^ duplicate w g)).filter (fun x => pop x 13 <= 4)

def checkAvoid (g : Nat) : Bool :=
  (avoiding g).length == 61 && (avoiding g).all (fun m => sameSet (augClass (m ||| 4096) g) ((minClass m 3).map (fun x => x ||| 4096)))

theorem avoid0 : checkAvoid 0 = true := by decide
theorem avoid1 : checkAvoid 1 = true := by decide
theorem avoid2 : checkAvoid 2 = true := by decide
theorem avoid3 : checkAvoid 3 = true := by decide
theorem avoid4 : checkAvoid 4 = true := by decide
theorem avoid5 : checkAvoid 5 = true := by decide
theorem avoid6 : checkAvoid 6 = true := by decide
theorem avoid7 : checkAvoid 7 = true := by decide
theorem avoid8 : checkAvoid 8 = true := by decide
theorem avoid9 : checkAvoid 9 = true := by decide
theorem avoid10 : checkAvoid 10 = true := by decide
theorem avoid11 : checkAvoid 11 = true := by decide

theorem allAvoid : (List.range 12).all checkAvoid = true := by
  simp only [List.range_succ,List.range_zero,List.all_append,List.all_cons,List.all_nil,Bool.and_true,avoid0,avoid1,avoid2,avoid3,avoid4,avoid5,avoid6,avoid7,avoid8,avoid9,avoid10,avoid11]

-- A literal enumeration of the zero words via the original column labels.
def xorSum (m : Nat) : Nat := ((List.range 12).filter (fun i => m.testBit i)).foldl (fun r i => r ^^^ (i+4)) 0

def zeroCheck (start : Nat) : Bool := (List.range 256).all (fun i => valid (start+i) == (xorSum (start+i) == 0))
theorem zero0 : zeroCheck 0 = true := by decide
theorem zero1 : zeroCheck 256 = true := by decide
theorem zero2 : zeroCheck 512 = true := by decide
theorem zero3 : zeroCheck 768 = true := by decide
theorem zero4 : zeroCheck 1024 = true := by decide
theorem zero5 : zeroCheck 1280 = true := by decide
theorem zero6 : zeroCheck 1536 = true := by decide
theorem zero7 : zeroCheck 1792 = true := by decide
theorem zero8 : zeroCheck 2048 = true := by decide
theorem zero9 : zeroCheck 2304 = true := by decide
theorem zero10 : zeroCheck 2560 = true := by decide
theorem zero11 : zeroCheck 2816 = true := by decide
theorem zero12 : zeroCheck 3072 = true := by decide
theorem zero13 : zeroCheck 3328 = true := by decide
theorem zero14 : zeroCheck 3584 = true := by decide
theorem zero15 : zeroCheck 3840 = true := by decide

theorem allZero : (List.range 16).all (fun i => zeroCheck (256*i)) = true := by
  simp only [List.range_succ,List.range_zero,List.all_append,List.all_cons,List.all_nil,Bool.and_true,Nat.reduceMul,zero0,zero1,zero2,zero3,zero4,zero5,zero6,zero7,zero8,zero9,zero10,zero11,zero12,zero13,zero14,zero15]

-- Check the Fourier normalizations using F_5 represented by residues.
theorem coeff5 : (6 * 256) % 5 = (2 * 8) % 5 := by decide
theorem quarticDiff5 : (3 * 512) % 5 = 16 % 5 := by decide
theorem quarticSym5 : (2 * 24 * 512) % 5 = (16 : Nat) % 5 := by decide

#print axioms dualWeights
#print axioms exactTripleClass
#print axioms everyTripleMinimum
#print axioms classCounts
#print axioms allAvoid
#print axioms allZero
#print axioms coeff5
#print axioms quarticDiff5
#print axioms quarticSym5
end DavenportChars48
