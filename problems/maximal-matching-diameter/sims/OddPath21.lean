import EvenOffpath21
namespace OddPath21
open EvenOffpath21

def delta (g : Nat) : R := (⟨Int.ofNat g,1⟩ : R)-2*alpha g
def ep (g : Nat) : R := if g==1 then 0 else if g==6 then 7/5 else delta g
def pp (g : Nat) : R := if g==0 then 0 else if g==5 then 4/3 else ep (g+1)
def dinf (g : Nat) : R := 1+delta (g-3)

abbrev Stat := Nat × Nat

def addS (a b : Stat) : Stat := (a.1+b.1,a.2+b.2)
def mulS (a b : Stat) : Stat := (a.1*b.1,a.2*b.1+a.1*b.2)
def scaleS (k : Nat) (a : Stat) : Stat := (k*a.1,k*a.2)
def shiftS (a : Stat) : Stat := (a.1,a.2+a.1)
abbrev State := Stat × Stat × Stat × Stat

def step (T S k i : Nat) (st : State) : State :=
  let (p,g,f,a) := st
  if S.testBit i then (mulS p (shiftS f),(0,0),(1,0),(1,0))
  else
    let ac := shiftS (addS (if T.testBit i then scaleS k f else (0,0)) g)
    let bc := if T.testBit i then (0,0) else a
    (p,f,addS ac bc,ac)
def stats (g T S k : Nat) : Stat :=
  let (p,_,f,_) := (List.range g).foldl (fun st i => step T S k i st) ((1,0),(0,0),(1,0),(1,0))
  mulS p f

def bits (g S : Nat) : List Nat := (List.range g).filter (fun i => S.testBit i)
def subs (g T : Nat) : List Nat := (bits g T).foldl (fun xs i => xs ++ xs.map (fun x => x+2^i)) [0]
def checkCoeff (g T k S : Nat) (target : R) : Bool :=
  let (c,w) := stats g T S k
  let rest := ((bits g S).map (fun i => (stats g T (S-2^i) k).1)).foldl (· + ·) 0
  let v := Int.ofNat (g+k*(bits g T).length)*target.d*Int.ofNat c-target.n*Int.ofNat c
           -2*target.d*Int.ofNat w+target.d*Int.ofNat rest
  target.d>0 && v>=0

def checkSupport (g T need : Nat) (target : R) : Bool :=
  let k := if (bits g T).length == 1 && need==2 then 2 else 1
  (subs g T).all (fun S => checkCoeff g T k S target)
def check (g need : Nat) (target : R) (internal : Bool) : Bool :=
  (List.range (2^g)).all (fun T => T==0 || (internal && (T.testBit 0 || T.testBit (g-1))) || checkSupport g T need target)
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem e6 : check 6 1 (ep 6) false = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem p5 : check 5 1 (pp 5) false = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem twoLeaf6 : check 6 2 (delta 6) false = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem twoLeafDiameter8 : check 9 2 (dinf 9) true = true := by decide

#print axioms e6
#print axioms p5
#print axioms twoLeaf6
#print axioms twoLeafDiameter8
end OddPath21
