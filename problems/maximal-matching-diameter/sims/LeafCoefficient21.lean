import Std

namespace Engbers21

-- (number of matchings, sum of their sizes), exact integers.
abbrev Stat := Nat × Nat

def zero : Stat := (0,0)
def one : Stat := (1,0)
def add (a b : Stat) : Stat := (a.1+b.1,a.2+b.2)
def shift (a : Stat) : Stat := (a.1,a.2+a.1)
def mul (a b : Stat) : Stat := (a.1*b.1,a.2*b.1+a.1*b.2)
def scale (k : Nat) (a : Stat) : Stat := (k*a.1,k*a.2)
def det (a b : Stat) : Int := Int.ofNat (a.2*b.1) - Int.ofNat (b.2*a.1)

-- A prefix DP state: (whole forest, F_(i-2), F_(i-1), A_(i-1)).
abbrev State := Stat × Stat × Stat × Stat

def step (T S i : Nat) (st : State) : State :=
  let (p,g,f,a) := st
  if S.testBit i then (mul p (shift f),zero,one,one)
  else
    let ac := shift (add (if T.testBit i then f else zero) g)
    let bc := if T.testBit i then zero else a
    (p,f,add ac bc,ac)

def stats (m T S : Nat) : Stat :=
  let (p,_,f,_) := (List.range m).foldl (fun st i => step T S i st) (one,zero,one,one)
  mul p f

def bits (m S : Nat) : List Nat := (List.range m).filter (fun i => S.testBit i)

def submasks (m T : Nat) : List Nat := (bits m T).foldl (fun xs i => xs ++ xs.map (fun x => x+2^i)) [0]

def coeff (d T S : Nat) : Int × Int :=
  let m := d-1
  let E1 := shift (stats (d-1) 0 0)
  let E0 := add (stats (d+1) 0 0) (scale ((bits m T).length-2) E1)
  let C := stats m T S
  let squarefree := det C E0 + ((bits m S).map (fun i => det (stats m T (S-2^i)) E1)).foldl (· + ·) 0
  (squarefree,det C E1)

def checkSupport (d I : Nat) : Bool :=
  let m := d-1
  let endpoints := 1+2^(m-1)
  let T := endpoints+2*I
  (submasks m T).all (fun S => let (c,b) := coeff d T S; c>=0 && (S==0 || b>=0)) &&
  (I==0 || (coeff d T 0).1>0) &&
  (I != 0 || (coeff d T endpoints).1>0)

def checkDiameter (d : Nat) : Bool := (List.range (2^(d-3))).all (checkSupport d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check3 : checkDiameter 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check5 : checkDiameter 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check6 : checkDiameter 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check7 : checkDiameter 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem check8 : checkDiameter 8 = true := by decide

#print axioms check3
#print axioms check5
#print axioms check6
#print axioms check7
#print axioms check8
end Engbers21
