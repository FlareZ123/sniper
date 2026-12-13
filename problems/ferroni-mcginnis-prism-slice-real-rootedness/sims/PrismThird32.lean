import Std.Tactic

namespace PrismThird32

-- Unreduced rational arithmetic, positive denominators by construction.
structure F where
  n : Int
  d : Nat

def rat (n : Int) (d : Nat := 1) : F := ⟨n,d⟩
instance : OfNat F n := ⟨rat n⟩
instance : Add F := ⟨fun a b => ⟨a.n*b.d+b.n*a.d,a.d*b.d⟩⟩
instance : Neg F := ⟨fun a => ⟨-a.n,a.d⟩⟩
instance : Sub F := ⟨fun a b => a + (-b)⟩
instance : Mul F := ⟨fun a b => ⟨a.n*b.n,a.d*b.d⟩⟩
-- All divisions in the checker are by strictly positive quantities.
instance : Div F := ⟨fun a b => ⟨a.n*b.d,a.d*b.n.toNat⟩⟩
def lt (a b : F) : Bool := a.n*b.d < b.n*a.d
def minF (a b : F) : F := if lt a b then a else b
def maxF (a b : F) : F := if lt a b then b else a
def sq (a : F) : F := a*a

def scale : Nat := 1000000000
-- Integer bisection, fixed fuel. Explicit square checks validate every witness.
def bisect (n : Nat) : Nat → Nat → Nat → Nat
  | 0,l,_ => l
  | fuel+1,l,h =>
    let m := (l+h)/2
    if m*m<=n then bisect n fuel m h else bisect n fuel l m

def sqrtWitness (x : F) : Nat :=
  bisect ((x.n.toNat*scale*scale)/x.d) 40 0 (10^11)
def sqrtlo (x : F) : F := rat (sqrtWitness x) scale
def sqrthi (x : F) : F := rat (sqrtWitness x+1) scale
def sqrtOK (x : F) : Bool :=
  let a := sqrtWitness x
  x.n>=0 && x.d>0 && a*a*x.d<=x.n.toNat*scale*scale &&
    x.n.toNat*scale*scale<(a+1)*(a+1)*x.d

def pi0 : F := rat 157 50
def b0 : F := rat 201 200
def eta : F := rat 2 3
def grid : Nat := 100

def factors (w l h : F) : F × F × Bool :=
  let z := sq (2*w/pi0)
  let d1 := 1-z*sq h
  let d2 := 1-z*maxF (sq h) (1-sq l)
  (1+eta*(1/d1-1),1+eta*(1/(d1*d2)-1),lt 0 d1 && lt 0 d2)

def fcap (u c0 c1 a : F) : F × Bool :=
  let rad := sq a-4*a*c0*u+4*sq u
  ((sqrthi rad+2*c1*u-a)/2,sqrtOK rad)

-- kind 0=unit ellipse, 1=unit gamma=1 circle, 2=no-unit circle, 3=small r.
def positive (t : F) (n : Nat) (s rho : F) (kind i : Nat) : Bool :=
  let l := rat i grid
  let h := rat (i+1) grid
  let d := 1-rat 1 n
  let rad := sq l+d
  let u := if kind==0 then 2*(s-l)
    else if kind==1 then (if i==0 then 2*h else minF (2*h) ((1+rat 4 n)/(2*l)))
    else if kind==2 then 2/(l+sqrtlo rad)
    else 2*(rat 10 7-l)
  let den := 1-b0*h*t*u
  let w := t*u/den
  let (e1,e2,ok) := factors w l h
  let (cap,okc) := if kind==3 then (rho*sq u,true) else fcap u l h (if kind==2 then 2 else 1)
  (kind != 2 || sqrtOK rad) && lt 0 den && ok && okc &&
    lt (b0*sq h*sq w*e1+t*cap/sq den*e2) (rat 3 4)

-- kind 0=unit ellipse, 1=no-unit circle, 2=small r.
def negative (t : F) (n : Nat) (s rho : F) (kind i : Nat) : Bool :=
  let l := rat i grid
  let h := rat (i+1) grid
  let d := 1-rat 1 n
  let rad := sq h+d
  let u := if kind==0 then 2*(s+h)
    else if kind==1 then 2*(sqrthi rad+h)/d
    else 2*(rat 10 7+h)
  let w := t*u/(1+l*t*u)
  let (e1,e2,ok) := factors w l h
  let wstar := if i==0 then w else minF w (1/(2*l))
  let (f,okc) := if kind==2 then (rho*u,true) else
    let (a,oa) := fcap u (-h) (-l) (if kind==1 then 2 else 1)
    (a/u,oa)
  let cap := f*wstar*(1-l*wstar)
  (kind != 1 || sqrtOK rad) && ok && okc &&
    lt (b0*sq h*sq w*e1+cap*e2) (rat 3 4)

def posA := positive (rat 1 3) 30 (rat 61 60) (rat 28 1000)
def negA := negative (rat 1 3) 30 (rat 61 60) (rat 28 1000)
def posB := positive (rat 7 20) 100 (rat 201 200) (rat 98 10000)
def negB := negative (rat 7 20) 100 (rat 201 200) (rat 98 10000)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posA0 : (List.range 100).all (posA 0) = true := by decide
#print axioms posA0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posA1 : (List.range 100).all (posA 1) = true := by decide
#print axioms posA1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posA2 : (List.range 100).all (posA 2) = true := by decide
#print axioms posA2

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posA3 : (List.range 100).all (posA 3) = true := by decide
#print axioms posA3

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negA0 : (List.range 100).all (negA 0) = true := by decide
#print axioms negA0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negA1 : (List.range 100).all (negA 1) = true := by decide
#print axioms negA1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negA2 : (List.range 100).all (negA 2) = true := by decide
#print axioms negA2

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posB0 : (List.range 100).all (posB 0) = true := by decide
#print axioms posB0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posB1 : (List.range 100).all (posB 1) = true := by decide
#print axioms posB1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posB2 : (List.range 100).all (posB 2) = true := by decide
#print axioms posB2

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem posB3 : (List.range 100).all (posB 3) = true := by decide
#print axioms posB3

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negB0 : (List.range 100).all (negB 0) = true := by decide
#print axioms negB0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negB1 : (List.range 100).all (negB 1) = true := by decide
#print axioms negB1

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem negB2 : (List.range 100).all (negB 2) = true := by decide
#print axioms negB2

end PrismThird32
