import Std

namespace SunInterval107
abbrev Window := List Nat
abbrev Collision := Window × Window

def big (m i : Nat) : Bool := !m.testBit i

def edgeWins (m a b : Nat) : List Window :=
  (if big m a then [[a,a,b]] else []) ++
  (if big m b then [[a,b,b]] else [])

def adjacentWins (m : Nat) : List Nat → List Window
  | a :: b :: xs => edgeWins m a b ++ adjacentWins m (b :: xs)
  | _ => []

def centerWins (m : Nat) : List Nat → List Window
  | a :: b :: c :: xs => (if big m b then [] else [[a,b,c]]) ++ centerWins m (b :: c :: xs)
  | _ => []

def capWins (p : List Nat) (m : Nat) : List Window :=
  adjacentWins m p ++ centerWins m ([9] ++ p ++ [8])

def cycleWins (p : List Nat) (m : Nat) : List Window :=
  match p with
  | [] => []
  | a :: _ => adjacentWins m (p ++ [a]) ++ centerWins m ([p.getLast!] ++ p ++ [a])

def collisions : List Window → List Collision
  | [] => []
  | w :: ws => (ws.filterMap fun v => if w.sum == v.sum then some (w,v) else none) ++ collisions ws

def support (c : Collision) (i : Nat) : Bool := c.1.contains i || c.2.contains i

def witness (c : Collision) (i : Nat) : Bool :=
  (c.1.count i == 1 && c.2.count i == 0) || (c.1.count i == 0 && c.2.count i == 1)

def removable (n m : Nat) (cs : List Collision) (c : Collision) : Bool :=
  (List.range n).any fun i => big m i && witness c i && (cs.filter fun d => support d i).length == 1

def eliminate (n m : Nat) : Nat → List Collision → Bool
  | 0, cs => cs.isEmpty
  | fuel+1, cs => if cs.isEmpty then true else
      match cs.find? (removable n m cs) with
      | none => false
      | some c => eliminate n m fuel (cs.erase c)

def greedy (n m : Nat) (ws : List Window) : Bool :=
  let cs := collisions ws
  eliminate n m cs.length cs

def pureSafe (n m : Nat) (ws : List Window) : Bool :=
  ws.all fun w => (List.range n).all fun i => !(big m i && w.sum == 3*i)

def isPerm (n : Nat) (p : List Nat) : Bool :=
  p.length == n && (List.range n).all fun i => p.count i == 1

def capGood (p : List Nat) (m : Nat) : Bool :=
  let ws := capWins p m
  isPerm 8 p && p.head? == some 7 && p.getLast? == some 6 &&
  ws.all (fun w => w.sum <= 21 && !([20,22,23,25].contains w.sum)) &&
  pureSafe 8 m ws && greedy 8 m ws

def capTemplates : List (List Nat) := [
  [7,0,1,2,3,4,5,6], [7,5,3,2,1,0,4,6],
  [7,5,3,0,1,2,4,6], [7,5,3,1,0,2,4,6],
  [7,0,5,3,1,2,4,6], [7,5,3,4,2,1,0,6]]

def cycleGood (n : Nat) (p : List Nat) (m : Nat) : Bool :=
  let ws := cycleWins p m
  isPerm n p && pureSafe n m ws && greedy n m ws

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem cap_coverage : (List.range 256).all (fun m => capTemplates.any (fun p => capGood p m)) = true := by decide
#print axioms cap_coverage

end SunInterval107
