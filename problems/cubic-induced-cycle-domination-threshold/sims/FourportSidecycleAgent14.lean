import Std

namespace FourportSidecycleAgent14

def bit (s i : Nat) : Bool := s.testBit i
def count (s n : Nat) : Nat := (List.range n).countP (bit s)
def ports (j : Nat) : List Nat := [0,9,j,11]
def tileEdges (j : Nat) : List (Nat × Nat) :=
  ((List.range 6).map (fun i => (i,i+3)) ++
   (List.range 3).flatMap (fun i => [(i,9),(i,13),(i+3,10),(i+6,11),(i+6,12)]))
  |>.filter (fun e => e != (0,9) && e != (j,11))
def nCount (j s e u : Nat) : Nat :=
  ((tileEdges j).countP (fun (a,b) => (a == u && bit s b) || (b == u && bit s a))) +
  ((List.range 4).countP (fun i => (ports j)[i]! == u && bit e i))
def portOK (j s p : Nat) : Bool :=
  (List.range 4).all (fun i => bit s (ports j)[i]! == bit p i)
def valid (j : Nat) (dom : Bool) (p e w s : Nat) : Bool :=
  s < 2^14 && count s 14 == w && portOK j s p &&
  (List.range 14).all (fun u =>
    let d := nCount j s e u
    if dom then d >= 1 + (if bit s u then 1 else 0)
    else !bit s u || d == 2)
def good (j q : Nat) : Bool :=
  count q 4 % 2 == 1 && (if j == 6 then count (q &&& 5) 4 <= 1 else (q &&& 10) != 0)

def dCases (j : Nat) : List (Nat × Nat × Nat × Nat) :=
  if j == 6 then [
    (0,0,9,13750),(9,1,8,14739),(6,2,8,5850),(7,3,9,5851),
    (6,4,8,13014),(5,5,9,13531),(6,6,8,5850),(7,7,9,5851),
    (9,8,8,11419),(9,9,8,11419),(11,10,9,11931),(11,11,8,3739),
    (13,12,9,11483),(13,13,9,11483),(14,14,8,3802),(15,15,9,3803)]
  else [
    (1,0,9,13677),(1,1,9,13677),(2,2,8,5996),(3,3,9,5997),
    (4,4,9,13750),(5,5,7,12709),(6,6,8,5850),(7,7,8,13005),
    (8,8,8,11574),(9,9,8,11355),(10,10,7,3674),(11,11,8,3675),
    (12,12,9,11702),(13,13,8,14739),(14,14,8,3802),(15,15,9,3803)]

def cCases (j : Nat) : List (Nat × Nat × Nat × Nat) :=
  if j == 6 then [
    (5,0,8,12507),(10,0,8,2998),(15,15,8,2779),(6,6,8,5876),
    (9,9,8,11445),(7,3,8,4827),(11,3,8,15235),(13,12,8,10459),
    (14,12,8,15046),(5,5,9,13557),(15,5,11,3071),(10,10,7,3764),
    (15,10,9,15051)]
  else [
    (5,0,8,12507),(10,0,8,15174),(15,15,8,2779),(6,6,8,5868),
    (9,9,8,11571),(7,3,8,4827),(11,3,8,2925),(13,12,8,10459),
    (14,12,8,2998),(5,5,7,5545),(15,5,11,3071),(10,10,7,3674),
    (15,10,11,16285)]

theorem dominationWitnesses : ([6,7] : List Nat).all (fun j =>
    (List.range 16).all (fun q => (dCases j).any (fun (p,e,w,s) =>
      e == q && (p &&& q) == q && w <= (if good j q then 8 else 9) && valid j true p e w s))) = true := by decide +kernel

def cWeight (j p e : Nat) : Nat :=
  ((cCases j).find? (fun (x,y,_,_) => x == p && y == e)).map (fun (_,_,w,_) => w) |>.getD 0

theorem cycleWitnesses : ([6,7] : List Nat).all (fun j =>
    (cCases j).all (fun (p,e,w,s) => valid j false p e w s) &&
    cWeight j 5 0 >= 8 && cWeight j 10 0 >= 8 && cWeight j 15 15 >= 8 &&
    cWeight j 6 6 >= 8 && cWeight j 9 9 >= 8 &&
    cWeight j 7 3 >= 8 && cWeight j 11 3 >= 8 && cWeight j 13 12 >= 8 && cWeight j 14 12 >= 8 &&
    cWeight j 5 5 + cWeight j 15 5 + cWeight j 10 10 + cWeight j 15 10 >= 36) = true := by decide +kernel

#print axioms dominationWitnesses
#print axioms cycleWitnesses
end FourportSidecycleAgent14
