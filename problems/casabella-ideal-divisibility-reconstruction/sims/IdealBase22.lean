import Lean

namespace IdealBase22
set_option maxHeartbeats 0
set_option maxRecDepth 100000
-- Finite masks encode missing elements in [0,7]; all elements above 7 are present.
def masks : List Nat := List.range 256
def points : List Nat := List.range 8
def present (h n : Nat) : Bool := !h.testBit n
def closed (g : Nat) : Bool := present g 0 && points.all fun a =>
  points.all fun b => !(present g a && present g b && (a+b<8)) || present g (a+b)
def genus (g : Nat) : Nat := (points.filter fun n => g.testBit n).length
def ideal (g h : Nat) : Bool :=
  (points.all fun n => !h.testBit n || g.testBit n) &&
  points.all fun a => points.all fun b =>
    !(present h a && present g b && (a+b<8)) || present h (a+b)
def ideals (g : Nat) : List Nat := masks.filter (ideal g)
def sumHas (i k n : Nat) : Bool := (List.range (n+1)).any fun a => present i a && present k (n-a)
def isSum (i k j : Nat) : Bool := points.all fun n => sumHas i k n == present j n
def le (js : List Nat) (i j : Nat) : Bool := js.any fun k => isSum i k j
def pred (js : List Nat) (i : Nat) : List Nat := js.filter fun j => j != i && le js j i
def succ (js : List Nat) (i : Nat) : List Nat := js.filter fun j => j != i && le js i j
def deg (js : List Nat) (i : Nat) : Nat × Nat := ((pred js i).length, (succ js i).length)
-- Degree pair plus the count of predecessors and successors in every degree class.
def sig (js : List Nat) (i : Nat) : List Nat :=
  let ds := js.map (deg js)
  let ps := (pred js i).map (deg js)
  let ss := (succ js i).map (deg js)
  [(deg js i).1,(deg js i).2] ++ ds.flatMap fun d =>
    [(ps.filter fun p => p==d).length, (ss.filter fun s => s==d).length]
def uniqueSigs (g : Nat) : Bool :=
  let js := ideals g
  let ds := js.map (fun i => (i,sig js i))
  ds.all fun a => ds.all fun b => (a.1==b.1) || (a.2!=b.2)

def smallSemigroups : List Nat := masks.filter fun g => closed g && genus g<=4

-- All possible gap masks, genus <= 4, using F <= 2g-1.
theorem base_census : smallSemigroups =
    [0,2,6,10,14,22,30,38,42,46,54,78,142,150,170] := by decide
-- Genus-four gap masks: {1,2,3,4}, {1,2,3,5}, {1,2,3,6},
-- {1,2,3,7}, {1,2,4,5}, {1,2,4,7}, {1,3,5,7}.
theorem genus4_census : (smallSemigroups.filter fun g => genus g==4) =
    [30,46,54,78,142,150,170] := by decide

theorem base_genus4_rigidity : ([30,46,54,78,142,150,170] : List Nat).all uniqueSigs = true := by decide

theorem other_small_rigidity :
    ([0,2,10,14,22,42] : List Nat).all uniqueSigs = true := by decide

def incl (i j : Nat) : Bool := points.all fun n => !j.testBit n || i.testBit n
def coincides (g : Nat) : Bool :=
  let js := ideals g
  js.all fun i => js.all fun j => le js i j == incl i j

def twinOnly (g : Nat) : Bool :=
  let js := ideals g
  js.all fun i => js.all fun j =>
    (sig js i == sig js j) == ((i==j) || (i==2 && j==4) || (i==4 && j==2))

theorem exceptional_ideal_lists : ideals 6 = [0,2,4,6] ∧
    ideals 38 = [0,2,4,6,38] := by decide

theorem exception_signature_classes : twinOnly 6 = true ∧ twinOnly 38 = true := by decide

theorem exceptional_inclusion_and_divisibility :
    coincides 6 = true ∧ coincides 38 = true := by decide

theorem exceptional_twins :
    pred (ideals 6) 2 = pred (ideals 6) 4 ∧
    succ (ideals 6) 2 = succ (ideals 6) 4 ∧
    pred (ideals 38) 2 = pred (ideals 38) 4 ∧
    succ (ideals 38) 2 = succ (ideals 38) 4 := by decide

-- The first exchanged vertex is idempotent; the second is not.
theorem exceptional_square_distinction : isSum 2 2 2 = true ∧
    isSum 4 4 4 = false := by decide

#print axioms other_small_rigidity
#print axioms exceptional_ideal_lists
#print axioms exception_signature_classes
#print axioms exceptional_inclusion_and_divisibility
#print axioms exceptional_twins
#print axioms exceptional_square_distinction

#print axioms base_census
#print axioms genus4_census
#print axioms base_genus4_rigidity
end IdealBase22
