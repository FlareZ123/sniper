import Std
set_option autoImplicit false
namespace Q1ShortCycles90

theorem neighbor_formula (p q r x y z : Rat)
    (hp : x+y=4*p+q+r-2) (hq : x+z=p+4*q+r-2)
    (hr : y+z=p+q+4*r-2) : x=2*p+2*q-r-1 := by
  grind

theorem triangle_label (x y z a b : Int)
    (_hx : 1 <= x) (_hx' : x <= 2) (_hy : 1 <= y) (_hy' : y <= 2)
    (ha : 1 <= a) (ha' : a <= 2) (hb : 1 <= b) (hb' : b <= 2)
    (h : 2*(z+x)-a-y=2*(z+y)-b-x) : x=y ∧ a=b := by omega

theorem square_parity (x y z w a b c d : Int)
    (ha : 1 <= a) (ha' : a <= 2) (hb : 1 <= b) (hb' : b <= 2)
    (hc : 1 <= c) (hc' : c <= 2) (hd : 1 <= d) (hd' : d <= 2)
    (h1 : 2*(x+y)-b=2*(w+z)-d)
    (h2 : 2*(x+w)-a=2*(y+z)-c) : x=z ∧ y=w ∧ a=c ∧ b=d := by omega

theorem bound_polynomial (m : Rat) (hm : 40 <= m) :
    3*(m-7)*(m-7)-3 > (2*m+18)*(m-7) := by
  have h : 0 <= (m-40)*(m-7) := Rat.mul_nonneg (by grind) (by grind)
  grind

abbrev Mat := Array (Array Rat)
def getM (M : Mat) (i j : Nat) : Rat := (M[i]!)[j]!
def matrix (n : Nat) (f : Nat → Nat → Rat) : Mat :=
  (List.range n).toArray.map fun i => (List.range n).toArray.map fun j => f i j

def minor (M : Mat) (i j : Nat) : Mat :=
  ((List.range M.size).filter (· != i)).toArray.map fun r =>
    ((List.range M.size).filter (· != j)).toArray.map fun c => getM M r c

def det : Nat → Mat → Rat
  | 0, _ => 1
  | n+1, M => ((List.range (n+1)).map fun j =>
      (if j%2=0 then 1 else -1)*getM M 0 j*det n (minor M 0 j)).sum

def inv (M : Mat) : Option Mat :=
  let d := det M.size M
  if d=0 then none else some (matrix M.size fun i j =>
    (if (i+j)%2=0 then 1 else -1)*det (M.size-1) (minor M j i)/d)

def f : Array Rat := #[1,0,-1,0]
def q : Array Rat := #[0,1,0,-1]
def gvec : Array Rat := #[1,-1,1,-1]

def gate (x y a b m : Nat) : Option (Array Nat × Mat) := Id.run do
  let X : Rat := x; let Y : Rat := y; let aa : Rat := a; let bb : Rat := b; let M : Rat := m
  let A := (1-(2*(X+Y)-bb)/M)/2
  let B := (1-(2*(X+Y)-aa)/M)/2
  let C := (X-Y)/(2*M)
  let gg := 1/6+(2*(X+Y)-aa-bb)/(4*M)
  let D := A*B-C*C
  if A<=0 || B<=0 || D<=0 || gg<=0 then return none
  let U := B/D; let V := A/D; let Z := -C/D; let G := 1/gg
  if !(4<=G && G<=5 && 2<=U && U<=3 && 2<=V && V<=3 &&
      (U-2)*(V-2)>=Z*Z && (3-U)*(3-V)>=Z*Z) then return none
  let absZ := if Z<0 then -Z else Z
  if G>2*min U V || G/4-absZ/2<1 then return none
  let K := matrix 4 fun i j => 1/4+(3-U)*f[i]!*f[j]!/2+(3-V)*q[i]!*q[j]!/2-
    Z*(f[i]!*q[j]!+q[i]!*f[j]!)/2+(5-G)*gvec[i]!*gvec[j]!/4
  if !(K.all fun row => row.all (· >= 0)) then return none
  for i in [0:4] do
    if K[i]! ==K[(i+1)%4]! then return none
  let mut reps : Array Nat := #[]
  for i in [0:4] do
    if !(reps.any fun j => K[i]! ==K[j]!) then reps := reps.push i
  let Kr := matrix reps.size fun i j => getM K reps[i]! reps[j]!
  let some L := inv Kr | return none
  for i in [0:L.size] do
    if getM L i i >3 then return none
    for j in [0:L.size] do
      if i != j && getM L i j >0 then return none
  return some (reps,L)

def pairs : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def directOK (L : Mat) : Bool :=
  (List.range 64).any fun mask => Id.run do
    let mut deg : Array Nat := #[0,0,0,0]
    for k in [0:6] do
      if mask.testBit k then
        let (i,j) := pairs[k]!
        if getM L i j > -1 then return false
        deg := deg.set! i (deg[i]!+1); deg := deg.set! j (deg[j]!+1)
    for i in [0:4] do
      if deg[i]! >2 then return false
      if 3-getM L i i < (2-(deg[i]! : Rat))/3 then return false
      if (deg[i]! ==2) != (getM L i i ==3) then return false
    return true

def survivors : List (Nat × Nat × Nat × Nat × Nat) :=
  [1,2].flatMap fun x => [1,2].flatMap fun y => [1,2].flatMap fun a => [1,2].flatMap fun b =>
    (List.range 40).filterMap fun m =>
      if x>y || a>b || m<6 then none else
      match gate x y a b m with
      | none => none
      | some (reps,L) => if reps.size<4 || directOK L then some (x,y,a,b,m) else none

-- Independent executable rational check; not a kernel theorem.
#guard survivors ==
  [(1,1,1,1,9),(1,1,1,1,12),(1,2,1,1,22),
   (2,2,1,1,21),(2,2,1,1,26),(2,2,1,1,28),(2,2,1,1,29),
   (2,2,1,1,30),(2,2,1,1,31),(2,2,1,1,32),
   (2,2,2,2,18),(2,2,2,2,24)]

#print axioms neighbor_formula
#print axioms triangle_label
#print axioms square_parity
#print axioms bound_polynomial
end Q1ShortCycles90
