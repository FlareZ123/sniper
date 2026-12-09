import Std

namespace Transversal31
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All operations below are in F_11, represented by residues 0,...,10.
abbrev Q := Nat × Nat × Nat

def sub (x y : Nat) : Nat := (x + 11 - y) % 11

def f (q : Q) (t : Nat) : Nat := (q.1*t*t + q.2.1*t + q.2.2) % 11

def offsets (q : Q) (t w : Nat) : Nat := (11 - q.1*t%11 + w*f q t) % 11

def relative (q r : Q) (t w : Nat) : Nat := sub (offsets q t w) (offsets r t w)

def Qs : List Q := [(0,0,0),(4,9,9),(6,0,5),(6,5,1),(1,5,6),(7,5,0),(7,10,7),(9,1,3),(2,10,1)]
def external : List Nat := [0,2,3,4,6]
def field : List Nat := List.range 11

def eligible (i j k : Nat) : Bool :=
  let a := Qs[i]!; let b := Qs[j]!; let c := Qs[k]!
  -- Three cosets of weight four cannot agree on a single K-parallel slice line.
  !(field.any (fun t => f a t == f b t && f b t == f c t)) &&
  field.any (fun w0 =>
    let u := relative b a 0 w0; let v := relative c a 0 w0
    external.all (fun t => field.any (fun w => relative b a t w == u && relative c a t w == v)))

def goodTriples : List (Nat × Nat × Nat) :=
  (List.range 9).flatMap (fun i => (List.range 9).flatMap (fun j =>
    (List.range 9).filterMap (fun k => if i < j && j < k && eligible i j k then some (i,j,k) else none)))

theorem fullTripleUnique : goodTriples = [(1,4,7)] := by decide

-- Full cosets 1 and 4 have unequal quadratic evaluations at every finite time.
theorem fullPairDistinct : field.all (fun t => f Qs[1]! t != f Qs[4]! t) = true := by decide

def possibleW (t u : Nat) : List Nat := field.filter (fun w => relative Qs[1]! Qs[4]! t w == u)
def shifts (u : Nat) : List Nat := external.flatMap (fun t => (possibleW t u).map (fun w => relative Qs[0]! Qs[4]! t w))

theorem fullPairUniqueW : field.all (fun u => external.all (fun t => (possibleW t u).length == 1)) = true := by decide

theorem partialCosetShifts : field.all (fun u => (shifts u).eraseDups.length >= 3) = true := by decide

theorem threeFull (m f : Nat) (hm : m ≤ 9) (hf : f ≤ 3) (h : 30 ≤ 3*m+f) : m=9 ∧ f=3 := by omega

-- Direct small-field sumset certificate, reduced by translations and scale:
-- if both sets have size three, translate the first to contain zero;
-- normalize two elements of the second to 0 and 1.
def sumset (a b : List Nat) : List Nat := (a.flatMap (fun x => b.map (fun y => (x+y)%11))).eraseDups

def triplesZero : List (List Nat) := field.flatMap (fun i => field.filterMap (fun j => if 0<i && i<j then some [0,i,j] else none))

theorem threeThreeSumset : triplesZero.all (fun a => (field.filter (fun z => z>1)).all (fun z => (sumset a [0,1,z]).length >= 5)) = true := by decide

-- Six occupied cosets: all double-collision pair capacities except 1-2,3-4.
theorem sixWeights (a b c d e f : Nat) (hs : a+b+c+d+e+f=30)
    (h01 : a+b≤10) (h02 : a+c≤10) (h03 : a+d≤10) (h04 : a+e≤10) (h05 : a+f≤10)
    (h13 : b+d≤10) (h14 : b+e≤10) (h15 : b+f≤10) (h23 : c+d≤10) (h24 : c+e≤10) (h25 : c+f≤10)
    (h35 : d+f≤10) (h45 : e+f≤10) : a=5 ∧ b=5 ∧ c=5 ∧ d=5 ∧ e=5 ∧ f=5 := by omega

-- After translation, a five-set contains zero. The first coset would need
-- intersection >=4 with each of its translates by 1 and 5.
def fiveZero : List (List Nat) := field.flatMap (fun a => field.flatMap (fun b => field.flatMap (fun c => field.filterMap (fun d =>
  if 0<a && a<b && b<c && c<d then some [0,a,b,c,d] else none))))

def overlap (a : List Nat) (d : Nat) : Nat := (a.filter (fun x => a.contains ((x+d)%11))).length

theorem incompatibleFiveIntervals : fiveZero.all (fun a => !(overlap a 1 >= 4 && overlap a 5 >= 4)) = true := by decide

#print axioms fullTripleUnique
#print axioms fullPairDistinct
#print axioms fullPairUniqueW
#print axioms partialCosetShifts
#print axioms threeFull
#print axioms threeThreeSumset
#print axioms sixWeights
#print axioms incompatibleFiveIntervals
end Transversal31
