import Std

set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ThreePrimeGrade100

-- Shape codes: 0 zero, 1 first sheet, 2 second sheet, 3 full, 4 mixed line.
abbrev Shapes := List Nat
abbrev Grades := List (List Nat)
def masks : List Nat := List.range 8
def axes : List Nat := [1,2,4]
def pairMasks : List Nat := [3,5,6]
def axisShapes : List Nat := [0,1,2,4]
def pairShapes : List Nat := [0,1,2,3,4]
def get (s : Shapes) (m : Nat) : Nat := s.getD m 0
def has (m b : Nat) : Bool := (m &&& b) != 0
def proj (x : Nat) : Nat := if x == 4 then 3 else x
def rank (x : Nat) : Nat := if x == 3 then 2 else if x == 0 then 0 else 1

def join (x y : Nat) : Nat :=
  if x == 0 then y else if y == 0 then x else if x == y then x else 3

def mul (x y : Nat) : Nat :=
  if x == 0 || y == 0 then 0 else if x == 4 then y else if y == 4 then x else x &&& y

-- Every mask between symmetric difference and union occurs as a sum over odd primes.
def target (a b t : Nat) : Bool :=
  let x := a ^^^ b
  (x &&& t) == x && (t &&& (a ||| b)) == t

def advance (s first : Shapes) : Shapes :=
  masks.foldl (fun out a =>
    if get s a == 0 then out else
    masks.foldl (fun out' b =>
      let z := mul (get s a) (get first b)
      if z == 0 then out' else
      masks.foldl (fun o t =>
        if target a b t then o.set t (join (get o t) z) else o) out') out) s

def covered (s : Shapes) : Bool :=
  axes.all (fun b => [1,2].all (fun sh =>
    masks.any (fun m => has m b && has (proj (get s m)) sh)))

def validFirst (s : Shapes) : Bool := covered s &&
  pairMasks.all (fun m =>
    if get s m == 0 || !(axes.any (fun b => has m b && get s b == 0)) then true
    else get s m == 4 && !(axes.any (fun b => has m b && (get s b == 1 || get s b == 2))))

-- None means no forced degree-two shape. All absent axes are deficient;
-- all present axes and first pairs touching an absent axis fill at degree two.
def forced (first : Shapes) (m : Nat) : Option Nat :=
  if m == 0 then some 3
  else if axes.contains m then some (if get first m == 0 then 4 else 3)
  else if pairMasks.contains m && get first m != 0 &&
      axes.any (fun b => has m b && get first b == 0) then some 3
  else none

def choices (first : Shapes) (j m x : Nat) : List Nat :=
  match if j == 2 then forced first m else none with
  | some t => if (t == 4 && x != 0 && x != 4) || proj t != proj x then [] else [t]
  | none => if x == 4 then [4,3] else [x]

def cartesian : List (List Nat) → List (List Nat)
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (cartesian xss).map (fun r => x :: r))

def next (s first : Shapes) (j : Nat) : List Shapes :=
  let low := advance s first
  cartesian (masks.map (fun m => choices first j m (get low m)))

def updateGrades (g : Grades) (s t : Shapes) (j : Nat) : Grades :=
  masks.map (fun m => g.getD m [] ++ List.replicate (rank (get t m) - rank (get s m)) j)

def gradePair (g : Grades) (m : Nat) : Nat × Nat :=
  let z := g.getD m []
  (z.getD 0 0, z.getD 1 0)

def unite (r : List Nat) (a b : Nat) : List Nat :=
  let u := get r a; let v := get r b
  if u == v then r else r.map (fun x => if x == v then u else x)

-- A matching of the two eigenvalues on each of the four cube edges.
def residueClasses (g : Grades) (d b matching : Nat) : List Nat :=
  let es := masks.filter (fun m => !has m b)
  (es.zipIdx).foldl (fun r (m,i) =>
    let (a,c) := gradePair g m
    let (x,y) := gradePair g (m ||| b)
    let swap := has matching (2^i)
    unite (unite r a (if swap then y else x)) c (if swap then x else y)) (List.range (d+1))

def reduced (g : Grades) (r : List Nat) (m : Nat) : Nat × Nat :=
  let (a,b) := gradePair g m
  let x := get r a; let y := get r b
  if x <= y then (x,y) else (y,x)

def traceConflict (g : Grades) (slab : List Nat) : Bool :=
  slab.any (fun m => slab.any (fun n =>
    let (a,b) := gradePair g m; let (c,e) := gradePair g n
    (a,b) != (c,e) && (a == c || a == e || b == c || b == e)))

def primeBad (g : Grades) (d b : Nat) : Bool :=
  let slab := masks.filter (fun m => has m b)
  traceConflict g slab && (List.range 16).all (fun matching =>
    let r := residueClasses g d b matching
    slab.all (fun m => reduced g r m == reduced g r b))

def terminalBad (g : Grades) (d : Nat) : Bool := d < 3 || axes.any (primeBad g d)

-- Fuel exhaustion is failure, not a successful exclusion. A stationary grade
-- cannot be a step of a full polynomial filtration before saturation.
def check (first : Shapes) : Nat → Nat → Shapes → Grades → Bool
  | 0, _, _, _ => false
  | fuel+1, j, s, g =>
    if s.all (· == 3) then terminalBad g (j-1)
    else (next s first j).all (fun t =>
      t == s || check first fuel (j+1) t (updateGrades g s t j))

def initial (a b c x y z sigma : Nat) : Shapes :=
  [if sigma == 1 then 3 else 4,a,b,x,c,y,z,0]
def initialGrades (s : Shapes) (sigma : Nat) : Grades :=
  (if sigma == 1 then [0,1] else [0]) ::
    (List.range 7).map (fun i => List.replicate (rank (get s (i+1))) 1)
def checkFirst (a b c x y z sigma : Nat) : Bool :=
  let s := initial a b c x y z sigma
  !validFirst s || check s 16 2 s (initialGrades s sigma)
def checkAxes (a b c : Nat) : Bool :=
  pairShapes.all (fun x => pairShapes.all (fun y => pairShapes.all (fun z =>
    [1,2].all (fun sigma => checkFirst a b c x y z sigma))))
def checkFirstAxis (a : Nat) : Bool :=
  axisShapes.all (fun b => axisShapes.all (fun c => checkAxes a b c))

-- Each concrete axis triple is a separate kernel reduction.
theorem axes_0_0_0 : checkAxes 0 0 0 = true := by decide
theorem axes_0_0_1 : checkAxes 0 0 1 = true := by decide
theorem axes_0_0_2 : checkAxes 0 0 2 = true := by decide
theorem axes_0_0_4 : checkAxes 0 0 4 = true := by decide
theorem axes_0_1_0 : checkAxes 0 1 0 = true := by decide
theorem axes_0_1_1 : checkAxes 0 1 1 = true := by decide
theorem axes_0_1_2 : checkAxes 0 1 2 = true := by decide
theorem axes_0_1_4 : checkAxes 0 1 4 = true := by decide
theorem axes_0_2_0 : checkAxes 0 2 0 = true := by decide
theorem axes_0_2_1 : checkAxes 0 2 1 = true := by decide
theorem axes_0_2_2 : checkAxes 0 2 2 = true := by decide
theorem axes_0_2_4 : checkAxes 0 2 4 = true := by decide
theorem axes_0_4_0 : checkAxes 0 4 0 = true := by decide
theorem axes_0_4_1 : checkAxes 0 4 1 = true := by decide
theorem axes_0_4_2 : checkAxes 0 4 2 = true := by decide
theorem axes_0_4_4 : checkAxes 0 4 4 = true := by decide
theorem axes_1_0_0 : checkAxes 1 0 0 = true := by decide
theorem axes_1_0_1 : checkAxes 1 0 1 = true := by decide
theorem axes_1_0_2 : checkAxes 1 0 2 = true := by decide
theorem axes_1_0_4 : checkAxes 1 0 4 = true := by decide
theorem axes_1_1_0 : checkAxes 1 1 0 = true := by decide
theorem axes_1_1_1 : checkAxes 1 1 1 = true := by decide
theorem axes_1_1_2 : checkAxes 1 1 2 = true := by decide
theorem axes_1_1_4 : checkAxes 1 1 4 = true := by decide
theorem axes_1_2_0 : checkAxes 1 2 0 = true := by decide
theorem axes_1_2_1 : checkAxes 1 2 1 = true := by decide
theorem axes_1_2_2 : checkAxes 1 2 2 = true := by decide
theorem axes_1_2_4 : checkAxes 1 2 4 = true := by decide
theorem axes_1_4_0 : checkAxes 1 4 0 = true := by decide
theorem axes_1_4_1 : checkAxes 1 4 1 = true := by decide
theorem axes_1_4_2 : checkAxes 1 4 2 = true := by decide
theorem axes_1_4_4 : checkAxes 1 4 4 = true := by decide
theorem axes_2_0_0 : checkAxes 2 0 0 = true := by decide
theorem axes_2_0_1 : checkAxes 2 0 1 = true := by decide
theorem axes_2_0_2 : checkAxes 2 0 2 = true := by decide
theorem axes_2_0_4 : checkAxes 2 0 4 = true := by decide
theorem axes_2_1_0 : checkAxes 2 1 0 = true := by decide
theorem axes_2_1_1 : checkAxes 2 1 1 = true := by decide
theorem axes_2_1_2 : checkAxes 2 1 2 = true := by decide
theorem axes_2_1_4 : checkAxes 2 1 4 = true := by decide
theorem axes_2_2_0 : checkAxes 2 2 0 = true := by decide
theorem axes_2_2_1 : checkAxes 2 2 1 = true := by decide
theorem axes_2_2_2 : checkAxes 2 2 2 = true := by decide
theorem axes_2_2_4 : checkAxes 2 2 4 = true := by decide
theorem axes_2_4_0 : checkAxes 2 4 0 = true := by decide
theorem axes_2_4_1 : checkAxes 2 4 1 = true := by decide
theorem axes_2_4_2 : checkAxes 2 4 2 = true := by decide
theorem axes_2_4_4 : checkAxes 2 4 4 = true := by decide
theorem axes_4_0_0 : checkAxes 4 0 0 = true := by decide
theorem axes_4_0_1 : checkAxes 4 0 1 = true := by decide
theorem axes_4_0_2 : checkAxes 4 0 2 = true := by decide
theorem axes_4_0_4 : checkAxes 4 0 4 = true := by decide
theorem axes_4_1_0 : checkAxes 4 1 0 = true := by decide
theorem axes_4_1_1 : checkAxes 4 1 1 = true := by decide
theorem axes_4_1_2 : checkAxes 4 1 2 = true := by decide
theorem axes_4_1_4 : checkAxes 4 1 4 = true := by decide
theorem axes_4_2_0 : checkAxes 4 2 0 = true := by decide
theorem axes_4_2_1 : checkAxes 4 2 1 = true := by decide
theorem axes_4_2_2 : checkAxes 4 2 2 = true := by decide
theorem axes_4_2_4 : checkAxes 4 2 4 = true := by decide
theorem axes_4_4_0 : checkAxes 4 4 0 = true := by decide
theorem axes_4_4_1 : checkAxes 4 4 1 = true := by decide
theorem axes_4_4_2 : checkAxes 4 4 2 = true := by decide
theorem axes_4_4_4 : checkAxes 4 4 4 = true := by decide
theorem first_0 : checkFirstAxis 0 = true := by
  simp [checkFirstAxis, axisShapes, axes_0_0_0, axes_0_0_1, axes_0_0_2, axes_0_0_4, axes_0_1_0, axes_0_1_1, axes_0_1_2, axes_0_1_4, axes_0_2_0, axes_0_2_1, axes_0_2_2, axes_0_2_4, axes_0_4_0, axes_0_4_1, axes_0_4_2, axes_0_4_4]
theorem first_1 : checkFirstAxis 1 = true := by
  simp [checkFirstAxis, axisShapes, axes_1_0_0, axes_1_0_1, axes_1_0_2, axes_1_0_4, axes_1_1_0, axes_1_1_1, axes_1_1_2, axes_1_1_4, axes_1_2_0, axes_1_2_1, axes_1_2_2, axes_1_2_4, axes_1_4_0, axes_1_4_1, axes_1_4_2, axes_1_4_4]
theorem first_2 : checkFirstAxis 2 = true := by
  simp [checkFirstAxis, axisShapes, axes_2_0_0, axes_2_0_1, axes_2_0_2, axes_2_0_4, axes_2_1_0, axes_2_1_1, axes_2_1_2, axes_2_1_4, axes_2_2_0, axes_2_2_1, axes_2_2_2, axes_2_2_4, axes_2_4_0, axes_2_4_1, axes_2_4_2, axes_2_4_4]
theorem first_4 : checkFirstAxis 4 = true := by
  simp [checkFirstAxis, axisShapes, axes_4_0_0, axes_4_0_1, axes_4_0_2, axes_4_0_4, axes_4_1_0, axes_4_1_1, axes_4_1_2, axes_4_1_4, axes_4_2_0, axes_4_2_1, axes_4_2_2, axes_4_2_4, axes_4_4_0, axes_4_4_1, axes_4_4_2, axes_4_4_4]
theorem all_initial_axes : axisShapes.all checkFirstAxis = true := by
  simp [axisShapes, first_0, first_1, first_2, first_4]


-- Exact arithmetic cancellation: a constant trace for overlapping distinct
-- unordered pairs contradicts distinct eigenvalue labels.
theorem shared_label_trace (a b c : Int) (h : a+b=a+c) : b=c := by omega

#print axioms first_0
#print axioms first_1
#print axioms first_2
#print axioms first_4
#print axioms all_initial_axes
#print axioms shared_label_trace

end ThreePrimeGrade100
