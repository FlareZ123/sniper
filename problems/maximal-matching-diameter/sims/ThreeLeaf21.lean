import OddPath21
namespace ThreeLeaf21
open EvenOffpath21 OddPath21

def qp (g : Nat) : R := if g==0 then 0 else if g==4 then 4/3 else delta (g+2)
def rp (g : Nat) : R := if g==0 then 0 else if g==3 then 4/3 else delta (g+3)
def h3 (g : Nat) : R := 1+delta (g-2)

def statsV (g T S k ex : Nat) : OddPath21.Stat :=
  let (p,_,f,_) := (List.range g).foldl (fun st i => OddPath21.step T S (k+if i==ex then 1 else 0) i st) ((1,0),(0,0),(1,0),(1,0))
  OddPath21.mulS p f

def coeff (g T k ex S : Nat) (target : R) : Bool :=
  let (c,w) := statsV g T S k ex
  let rest := ((bits g S).map (fun i => (statsV g T (S-2^i) k ex).1)).foldl (· + ·) 0
  let total := k*(bits g T).length + (if T.testBit ex then 1 else 0)
  let v := Int.ofNat (g+total)*target.d*Int.ofNat c-target.n*Int.ofNat c
           -2*target.d*Int.ofNat w+target.d*Int.ofNat rest
  target.d>0 && v>=0

def checkB (g T k ex : Nat) (target : R) : Bool :=
  (subs g T).all (fun S => coeff g T k ex S target)
def checkSupport3 (g T : Nat) (target : R) : Bool :=
  let B := bits g T
  if B.length==1 then checkB g T 3 g target
  else if B.length==2 then B.all (fun ex => checkB g T 1 ex target)
  else checkB g T 1 g target

def check3 (g : Nat) (target : R) (internal : Bool) : Bool :=
  (List.range (2^g)).all (fun T => T==0 || (internal && (T.testBit 0 || T.testBit (g-1))) || checkSupport3 g T target)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem twoLeaf4 : OddPath21.check 4 2 (qp 4) false = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem threeLeaf3 : check3 3 (rp 3) false = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem internal6 : check3 6 (h3 6) true = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem internal7 : check3 7 (h3 7) true = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem internal8 : check3 8 (h3 8) true = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem internal9 : check3 9 (h3 9) true = true := by decide

#print axioms twoLeaf4
#print axioms threeLeaf3
#print axioms internal6
#print axioms internal7
#print axioms internal8
#print axioms internal9
end ThreeLeaf21
