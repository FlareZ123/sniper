import Std

namespace ExactInterval85
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

abbrev Rule := Nat × Nat
abbrev Step := Nat × Nat × Nat
abbrev DP := Std.TreeMap Nat Nat

-- A rule is (vertex membership bit, closed-neighborhood membership bits).
def good (rules : List Rule) (w : Nat) : Bool :=
  rules.all fun (v,nb) => (w &&& v) != 0 ||
    ((List.range 9).filter fun j => (w &&& nb).testBit j).length != 1

def valid (rules : List Rule) (f : Nat) : Nat :=
  (List.range 256).foldl (fun a s => if good rules (s + 256*f) then a + 2^s else a) 0

def mkStep (rules : List Rule) (d : Nat) : Step := (valid rules 0, valid rules 1, d)

def pref : List Step :=
  [mkStep [] 2, mkStep [] 3, mkStep [(64,448)] 4, mkStep [] 4,
   mkStep [(32,496)] 5, mkStep [] 5, mkStep [(16,508)] 4,
   mkStep [(16,508)] 4, mkStep [] 4, mkStep [(8,511)] 3,
   mkStep [(8,511),(16,511)] 3, mkStep [(16,511)] 2,
   mkStep [(16,511),(32,511)] 2, mkStep [(32,511),(64,508)] 3,
   mkStep [(64,508)] 4, mkStep [] 4, mkStep [(32,508)] 5]

def block : List Step :=
  [mkStep [] 5, mkStep [(16,508)] 4, mkStep [(16,508)] 4,
   mkStep [] 4, mkStep [(8,511)] 3, mkStep [(8,511),(16,511)] 3,
   mkStep [(16,511)] 2, mkStep [(16,511),(32,511)] 2,
   mkStep [(32,511),(64,508)] 3, mkStep [(64,508)] 4,
   mkStep [] 4, mkStep [(32,508)] 5]

def suffix : List Step :=
  [mkStep [] 5, mkStep [(16,508)] 4, mkStep [(16,508)] 4,
   mkStep [] 4, mkStep [(8,511)] 3, mkStep [(8,511),(16,511)] 3,
   mkStep [(16,511)] 2, mkStep [(16,511),(32,511)] 2,
   mkStep [(32,511),(64,508)] 1, mkStep [(64,508),(128,496),(256,448)] 0]

def single : List Step := pref.take 13 ++ suffix.drop 8

-- Compact the OR of each adjacent pair into one bit, using fixed masks.
def full : Nat := 2^256-1

def compact (x : Nat) : Nat :=
  let x := (x ||| (x >>> 1)) &&& (full / 3)
  ([1,2,4,8,16,32,64] : List Nat).foldl
    (fun a s => (a ||| (a >>> s)) &&& (full / (2^(2*s)+1))) x

def extend (f : Nat) (v0 v1 : Nat) (seed : Bool) : Nat :=
  let a := f &&& v0
  if a.testBit 1 then 0 else
    let b := compact a
    if seed then b else b ||| (compact (f &&& v1) <<< 128)

-- Reach code: 0 no seed yet, 1 finished, r+2 last seed has remaining reach r.
-- Key = 16*fort-mask + reach code.
def add (dp : DP) (f reach cost : Nat) : DP :=
  if f == 0 then dp else
    let k := 16*f+reach
    dp.insert k (min cost (dp.getD k cost))

def advance (dp : DP) (step : Step) : DP :=
  let (v0,v1,d) := step
  dp.foldl (fun out k c =>
    let f := k/16; let reach := k%16
    let out := add out (extend f v0 v1 false) (if reach == 0 then 0 else max 1 (reach-1)) c
    if reach == 0 || reach > 2 then add out (extend f v0 v1 true) (d+2) (c+1) else out) Std.TreeMap.empty

def transfer (dp : DP) (steps : List Step) : DP := steps.foldl advance dp

def init : DP := Std.TreeMap.empty.insert 16 0

def minimum (dp : DP) : Nat := dp.foldl (fun a _ c => min a c) 1000000

def answer (dp : DP) : Nat := dp.foldl (fun a k c => if k/16 == 1 && k%16 != 0 then min a c else a) 1000000

def norm (dp : DP) : List (Nat × Nat) :=
  let m := minimum dp
  dp.toList.map fun (k,c) => (k,c-m)

def d0 : DP := transfer init pref
def d1 : DP := transfer d0 block
def d2 : DP := transfer d1 block

#eval (answer (transfer init single), d0.size, minimum d0, answer (transfer d0 suffix), d1.size, minimum d1, answer (transfer d1 suffix), d2.size, minimum d2, norm d1 == norm d2)

theorem compact_basis : (List.range 256).all (fun i => compact (2^i) == 2^(i/2)) = true := by decide

#print axioms compact_basis

theorem singleton_cost : answer (transfer init single) = 5 := by native_decide

theorem base_costs : answer (transfer d0 suffix) = 10 ∧ answer (transfer d1 suffix) = 15 := by native_decide

theorem periodic_shift : minimum d1 = 6 ∧ minimum d2 = 11 ∧ norm d1 = norm d2 := by native_decide

#print axioms singleton_cost
#print axioms base_costs
#print axioms periodic_shift

end ExactInterval85
