import Std

namespace BeattyDefect3

-- Exact arithmetic in Z[sqrt 3], using pairs (p,q) for p+q*sqrt 3.
abbrev Q3 := Int × Int

def pos (x : Q3) : Bool :=
  let (p,q) := x
  if p == 0 then q > 0 else
  if q == 0 then p > 0 else
  if p > 0 then if q > 0 then true else p*p > 3*q*q
  else if q < 0 then false else 3*q*q > p*p

def add (x y : Q3) : Q3 := (x.1+y.1,x.2+y.2)
def neg (x : Q3) : Q3 := (-x.1,-x.2)
def sub (x y : Q3) : Q3 := add x (neg y)
def mul (x y : Q3) : Q3 := (x.1*y.1+3*x.2*y.2,x.1*y.2+x.2*y.1)
def lt (x y : Q3) : Bool := pos (sub y x)
def le (x y : Q3) : Bool := !lt y x
def absQ (x : Q3) : Q3 := if pos x then x else neg x

def eta : Q3 := (2,-1)
def near : List (Int × Int) := [(1,1),(2,1),(3,2),(4,2),(5,3),(6,3),
    (7,4),(8,5),(9,5),(10,6),(11,6),(12,7),(13,8),(14,8),(15,9),
    (16,9),(17,10),(18,10),(19,11)]
def delta (km : Int × Int) : Q3 := (-3*km.2,km.1)

-- All listed m are nearest integers to k/sqrt(3), since 2|3(kc-m)|<3.
theorem nearest_checked : near.all (fun km => lt (mul (2,0) (absQ (delta km))) (3,0)) = true := by decide

theorem overlap_times : (near.filter (fun km => lt (absQ (delta km)) eta)).map Prod.fst = [7,12,14,19] := by decide

theorem eta_identity : mul eta eta = sub (mul (4,0) eta) (1,0) := by decide

-- In normalized coordinates the three atom endpoints are 0,2eta,3eta,1.
def atom (g : Nat) : Q3 × Q3 :=
  if g == 7 then ((0,0),mul (2,0) eta)
  else if g == 19 then (mul (2,0) eta,mul (3,0) eta)
  else (mul (3,0) eta,(1,0))
def tr (g : Nat) : Q3 :=
  if g == 7 then sub (1,0) (mul (2,0) eta)
  else if g == 19 then sub (1,0) (mul (5,0) eta)
  else neg (mul (3,0) eta)
def psi (x : Q3) : Q3 := add (mul (2,0) eta) (mul eta x)
def subword (g : Nat) : List Nat :=
  if g == 7 then [19,7]
  else if g == 19 then [19,7,12,7,7,12,7]
  else [19,7,12,7]
def inAtom (x y : Q3) (g : Nat) : Bool :=
  le (atom g).1 x && lt x y && le y (atom g).2
def inBase (x y : Q3) : Bool := inAtom x y 19
def disjointBase (x y : Q3) : Bool := le y (atom 19).1 || le (atom 19).2 x

def checkWalk (x y : Q3) (w : List Nat) (first : Bool) : Bool × Q3 × Q3 :=
  match w with
  | [] => (true,x,y)
  | g::gs =>
    let (ok,u,v) := checkWalk (add x (tr g)) (add y (tr g)) gs false
    (inAtom x y g && (first || disjointBase x y) && ok,u,v)

def checkSub (g : Nat) : Bool :=
  let (x,y) := atom g
  let (ok,u,v) := checkWalk (psi x) (psi y) (subword g) true
  ok && inBase u v && (u == psi (add x (tr g))) && (v == psi (add y (tr g)))

theorem substitution_7 : checkSub 7 = true := by decide
theorem substitution_19 : checkSub 19 = true := by decide
theorem substitution_12 : checkSub 12 = true := by decide

theorem substitution_primitive : ([7,19,12] : List Nat).all
    (fun g => ([7,19,12] : List Nat).all (fun h => ((subword g).flatMap subword).contains h)) = true := by decide

#print axioms nearest_checked
#print axioms overlap_times
#print axioms eta_identity
#print axioms substitution_7
#print axioms substitution_19
#print axioms substitution_12
#print axioms substitution_primitive
end BeattyDefect3
