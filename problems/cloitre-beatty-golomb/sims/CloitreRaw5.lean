import Std

/- Exact endpoints (a+b*sqrt 5)/5. All tests are kernel-reduced.
   The correspondence with the real ordered quadratic field is proved in
   the accompanying manuscript, not assumed as an axiom here. -/
abbrev P := Int × Int
def add (x y : P) : P := (x.1+y.1,x.2+y.2)
def sub (x y : P) : P := (x.1-y.1,x.2-y.2)
def pos (x : P) : Bool :=
  if x.1 >= 0 then
    if x.2 >= 0 then x.1 > 0 || x.2 > 0
    else x.1*x.1 > 5*x.2*x.2
  else if x.2 <= 0 then false else 5*x.2*x.2 > x.1*x.1
def le (x y : P) : Bool := !(pos (sub x y))
def lt (x y : P) : Bool := pos (sub y x)
def shift (x : P) (k m : Nat) : P := add x (-5*(m : Int),k)
def scale (x : P) : P := (9*x.1-20*x.2,9*x.2-4*x.1)
def psi (x : P) : P := add (161,-72) (scale x)
abbrev Iv := P × P
structure Atom where
  a : P
  b : P
  gap : Nat
  wraps : Nat
  deriving DecidableEq, Repr

def J : List Iv := [((0,0),(-4,2)),((0,1),(-2,2))]
def atoms : List Atom := [⟨(0,0),(-2,1),1,0⟩,
  ⟨(-2,1),(16,-7),9,4⟩,⟨(16,-7),(25,-11),20,9⟩,
  ⟨(25,-11),(-4,2),11,5⟩,⟨(0,1),(-2,2),8,4⟩]
def inside (a b : P) (i : Iv) : Bool := le i.1 a && le b i.2
def disjoint (a b : P) (i : Iv) : Bool := le b i.1 || le i.2 a
def checkAtom (a : Atom) : Bool :=
  lt a.a a.b && J.any (inside a.a a.b) &&
  (List.range (a.gap-1)).all (fun k =>
    (List.range (k+3)).all (fun m =>
      J.all (disjoint (shift a.a (k+1) m) (shift a.b (k+1) m)))) &&
  J.any (inside (shift a.a a.gap a.wraps) (shift a.b a.gap a.wraps))

theorem valid_first_returns : atoms.all checkAtom = true := by decide
-- Consecutive atom boundaries cover the two J components exactly.
theorem cover : (atoms.map (fun a => (a.a,a.b))) =
  [((0,0),(-2,1)),((-2,1),(16,-7)),((16,-7),(25,-11)),
   ((25,-11),(-4,2)),((0,1),(-2,2))] := by decide

def word : Nat → List Nat
| 1 => [1,8]
| 8 => [1,8,9,20,1,8,1,8,20,1,8,1,8,9,11,1,8,1,8,9,11]
| 9 => [1,8,1,8,9,20,1,8,9,20,1,8,1,8,9,11,1,8,1,8,9,11]
| 11 => [1,8,1,8,9,20,1,8,9,20,1,8,1,8,9,11,1,8,1,8,9,11,1,8,1,8,9,11]
| 20 => [1,8,1,8,9,20,1,8,9,20,1,8,1,8,9,11,1,8,1,8,9,11,1,8,1,8,9,11,1,8,1,8,9,20,1,8,1,8,9,11,1,8,1,8,9,11,1,8,1,8,9,11]
| _ => []

def walk (a b : P) : List Nat → Option (P × P)
| [] => some (a,b)
| g::gs => match atoms.find? (fun x => x.gap == g && inside a b (x.a,x.b)) with
  | none => none
  | some x => walk (shift a g x.wraps) (shift b g x.wraps) gs

def checkWord (a : Atom) : Bool :=
  (J.any (inside (psi a.a) (psi a.b))) &&
  (word a.gap).foldl (·+·) 0 == 9*a.gap+20*a.wraps &&
  walk (psi a.a) (psi a.b) (word a.gap) ==
    some (psi (shift a.a a.gap a.wraps),psi (shift a.b a.gap a.wraps))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem full_interval_words : atoms.all checkWord = true := by decide

def letters : List Nat := [1,8,9,11,20]
theorem primitive : letters.all (fun a => letters.all (fun b => ((word a).flatMap word).contains b)) = true := by decide

-- Verify literal window data from all five sawtooth breakpoints.
-- At t=(a+b*sqrt5)/5 the slope is 5, downward jumps are 1.
def breaks : List P := [(0,0),(-5,3),(0,1),(-5,4),(0,2)]
def values : List P := [(30,-10),(0,5),(20,-5),(-10,10),(10,0)]
def fval (t : P) (ms : List Int) : P :=
  (List.zipIdx ms).foldl (fun x (m,j) => add x (add t (-5*m,-(j : Int)))) (0,0)
def floors : List (List Int) := [[0,-1,-1,-2,-2],[0,-1,-1,-1,-2],
  [0,0,-1,-1,-2],[0,0,-1,-1,-1],[0,0,0,-1,-1]]
def checkFloor (t : P) (ms : List Int) : Bool :=
  (List.zipIdx ms).all (fun (m,j) => let z := add t (-5*m,-(j : Int)); le (0,0) z && lt z (5,0))
theorem sawtooth_data : (List.zip breaks floors).all (fun (t,ms) => checkFloor t ms) = true ∧
  (List.zip breaks floors).map (fun (t,ms) => fval t ms) = values := by decide

-- All exact breakpoint order, upper-strip minimum and crossings.
theorem window_data :
  lt (0,0) (-5,3) = true ∧ lt (-5,3) (0,1) = true ∧
  lt (0,1) (5,-1) = true ∧ lt (5,-1) (-5,4) = true ∧
  lt (-5,4) (0,2) = true ∧ lt (0,2) (5,0) = true ∧
  checkFloor (5,-1) [0,0,-1,-1,-2] = true ∧
  fval (5,-1) [0,0,-1,-1,-2] = (45,-15) ∧
  le (10,0) (45,-15) = true ∧ le (10,0) (-10,10) = true ∧
  lt (10,0) (0,5) = true ∧
  lt (0,0) (-4,2) = true ∧ lt (-4,2) (-5,3) = true ∧
  lt (0,1) (-2,2) = true ∧ lt (-2,2) (-5,4) = true ∧
  add (30,-10) (-20,10) = (10,0) ∧
  add (20,-5) (-10,5) = (10,0) := by decide

-- Algebraic displacement under multiplication by p-q*sqrt(r).
-- (a,b) represents a+b*sqrt(r); use scaled rotation displacement (-r*m,l).
theorem pell_time (r p q l m : Int) :
  (p*(-r*m)-q*r*l, p*l-q*(-r*m)) =
    (-r*(q*l+p*m), p*l+r*q*m) := by
  apply Prod.ext <;> grind [Int.mul_comm, Int.mul_assoc, Int.mul_add, Int.add_mul]

#print axioms valid_first_returns
#print axioms cover
#print axioms full_interval_words
#print axioms primitive
#print axioms sawtooth_data
#print axioms window_data
#print axioms pell_time
