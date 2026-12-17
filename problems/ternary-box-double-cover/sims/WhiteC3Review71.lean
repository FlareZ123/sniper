import Std

namespace WhiteC3Review71

-- A word is its base-three numeral, most significant coordinate first.
def digit (d w i : Nat) : Nat := w / 3^(d-1-i) % 3

def inside (d w x : Nat) : Bool :=
  (List.range d).all fun i => digit d w i != digit d x i

def V : List Nat := [0,4,15,14,25,20]

def color (b i : Nat) : Nat := if i=0 then 0 else b / 2^(i-1) % 2

def countAt (d : Nat) (ws : List Nat) (x : Nat) : Nat :=
  (ws.filter fun w => inside d w x).length

def cls (b c : Nat) : List Nat :=
  ((List.range 6).filter fun i => color b i == c).map fun i => V[i]!

def cross (b x : Nat) : Bool := countAt 3 (cls b 0) x == 1 && countAt 3 (cls b 1) x == 1

def forbidden (b x : Nat) : Bool := countAt 3 (cls b 0) x == 2 || countAt 3 (cls b 1) x == 2

def allowed (b z : Nat) : Bool :=
  (List.range 27).all fun x => !(inside 3 z x && forbidden b x)

def fiber (b : Nat) : List Nat := (List.range 27).filter fun z => allowed b z

def kraft (b : Nat) : Bool :=
  (List.range 27).all fun x => !cross b x || countAt 3 (fiber b) x == 1

def extend (b : Nat) : List Nat :=
  ((List.range 6).map fun i => 3*V[i]! + color b i) ++ (fiber b).map (fun z => 3*z+2)

def exact (d : Nat) (ws : List Nat) : Bool :=
  (List.range (3^d)).all fun x => let n := countAt d ws x; n == 0 || n == 2

-- Explicit standard caterpillar and ternary simplex, in lexicographic order.
def C4 : List Nat := [0,13,41,42,45,56,61,76]

def Q : List Nat := ((List.range 3).flatMap fun a => (List.range 3).map fun b =>
  27*a+9*b+3*((a+b)%3)+((a+2*b)%3))

-- Witness maps: output digit i is s_i(input digit pi_i).
abbrev Witness := Nat × List Nat × List (List Nat)

def witnesses : List Witness := [
 (7, [0,2,1,3], [[0,1,2],[1,0,2],[1,0,2],[1,0,2]]),
 (11,[0,1,3,2], [[1,2,0],[1,2,0],[1,0,2],[2,0,1]]),
 (13,[0,1,3,2], [[0,1,2],[0,1,2],[0,1,2],[0,1,2]]),
 (14,[0,2,1,3], [[1,2,0],[2,1,0],[0,2,1],[0,1,2]]),
 (19,[0,1,2,3], [[0,1,2],[0,1,2],[0,1,2],[0,2,1]]),
 (21,[0,1,3,2], [[1,0,2],[2,1,0],[0,1,2],[0,2,1]]),
 (22,[0,1,2,3], [[1,2,0],[1,2,0],[2,0,1],[0,1,2]]),
 (25,[0,1,2,3], [[0,1,2],[0,1,2],[0,1,2],[0,1,2]]),
 (26,[0,2,1,3], [[1,0,2],[1,2,0],[2,0,1],[0,1,2]]),
 (28,[0,1,2,3], [[1,0,2],[2,1,0],[0,2,1],[0,1,2]])]

def sameSet (xs ys : List Nat) : Bool := xs.length == ys.length && xs.all (fun x => ys.contains x) && ys.all (fun y => xs.contains y)

def permute (pi : List Nat) (ss : List (List Nat)) (w : Nat) : Nat :=
  (List.range 4).foldl (fun acc i => 3*acc + ss[i]![digit 4 w pi[i]!]!) 0

def witnessOK (w : Witness) : Bool :=
  let (b,pi,ss) := w
  sameSet pi (List.range 4) && ss.length == 4 && ss.all (fun s => sameSet s [0,1,2]) &&
  sameSet ((extend b).map (permute pi ss)) (if b==19 then Q else C4)

theorem c3_skeleton : exact 3 V = true := by decide

theorem empty_monochrome : fiber 0 = [] := by decide

theorem fiber_classification (b : Fin 32) :
  (fiber b.val).length = 0 ∨
  ((fiber b.val).length = 1 ∧ ((cls b.val 0).length=1 ∨ (cls b.val 1).length=1)) ∨
  (((cls b.val 0).length=3 ∧ (cls b.val 1).length=3) ∧
   ((fiber b.val).length=2 ∨ (fiber b.val).length=3)) := by
  decide +revert

theorem nonempty_fibers_kraft_and_skeleton (b : Fin 32) :
  (fiber b.val).length = 0 ∨ (kraft b.val=true ∧ exact 4 (extend b.val)=true) := by
  decide +revert

theorem nonempty_nonsingleton_list :
  ((List.range 32).filter fun b => (fiber b).length > 1) = witnesses.map Prod.fst := by decide

theorem c3_witnesses : witnesses.all witnessOK = true := by decide

theorem c3_fiber_counts :
  ((List.range 32).filter fun b => (fiber b).length == 1).length = 6 ∧
  ((List.range 32).filter fun b => (fiber b).length == 2).length = 9 ∧
  ((List.range 32).filter fun b => (fiber b).length == 3).length = 1 := by decide

theorem seeds_exact : exact 4 C4 = true ∧ exact 4 Q = true := by decide

#print axioms c3_skeleton
#print axioms empty_monochrome
#print axioms fiber_classification
#print axioms nonempty_fibers_kraft_and_skeleton
#print axioms nonempty_nonsingleton_list
#print axioms c3_witnesses
#print axioms c3_fiber_counts
#print axioms seeds_exact
end WhiteC3Review71
