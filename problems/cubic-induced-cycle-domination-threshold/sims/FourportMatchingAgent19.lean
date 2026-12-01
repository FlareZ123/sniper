import Std

namespace FourportMatchingAgent19

def bit (s i : Nat) : Bool := s.testBit i
def count (s : Nat) : Nat := (List.range 14).countP (bit s)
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
  s < 2^14 && count s == w && portOK j s p &&
  (List.range 14).all (fun u =>
    let d := nCount j s e u
    if dom then d >= 1 + (if bit s u then 1 else 0)
    else !bit s u || d == 2)

def cases (j : Nat) : List (Bool × Nat × Nat × Nat × Nat) :=
  if j == 6 then [
    (true,0,0,9,13750), (true,9,1,8,14739), (true,6,2,8,5850),
    (true,6,4,8,13014), (true,9,8,8,11419),
    (false,6,6,8,5876), (false,9,9,8,11445),
    (false,7,3,8,4827), (false,11,3,8,15235),
    (false,13,12,8,10459), (false,14,12,8,15046),
    (false,5,5,9,13557), (false,15,5,11,3071),
    (false,10,10,7,3764), (false,15,10,9,15051)]
  else [
    (true,1,0,9,13677), (true,1,1,9,13677), (true,6,2,8,5850),
    (true,4,4,9,13750), (true,9,8,8,11355),
    (false,6,6,8,5868), (false,9,9,8,11571),
    (false,7,3,8,4827), (false,11,3,8,2925),
    (false,13,12,8,10459), (false,14,12,8,2998),
    (false,5,5,7,5545), (false,15,5,11,3071),
    (false,10,10,7,3674), (false,15,10,11,16285)]

theorem localWitnesses : ([6,7] : List Nat).all (fun j =>
    (cases j).all (fun (dom,p,e,w,s) => valid j dom p e w s)) = true := by decide +kernel

#print axioms localWitnesses
end FourportMatchingAgent19
