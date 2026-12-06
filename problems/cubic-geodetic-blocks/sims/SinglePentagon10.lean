import Std

/- Finite profile certificate for a convex pentagon in a cubic geodetic graph.
   2 denotes an inactive portal, not a distance. Graph bridge is analytic. -/
namespace SinglePentagon10
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def ix := List.range 5
def cd (p v : Nat) : Nat := min ((p+5-v)%5) ((v+5-p)%5)
def vectors : Nat → List (List Nat)
 | 0 => [[]]
 | n+1 => (List.range 3).flatMap (fun x => (vectors n).map (fun xs => x::xs))
def cost (w : List Nat) (p v : Nat) : Nat :=
 if w[p]! == 2 then 100 else w[p]! + cd p v
def low (w : List Nat) (v : Nat) := ix.foldl (fun m p => min m (cost w p v)) 100
def win (w : List Nat) (v : Nat) := ix.filter (fun p => cost w p v == low w v)
def legal (w : List Nat) := w.contains 0 && ix.all (fun v => (win w v).length == 1) &&
 ix.all (fun p => w[p]! == 2 || win w p == [p])
def table := (vectors 5).filter legal
def states := List.range table.length

def gate (i : Nat) := (table[i]!.filter (· != 2)).length == 1
def zeroCount (i : Nat) := (table[i]!.filter (· == 0)).length
def port (i : Nat) := (table[i]!.idxOf 0)
def dtype (i : Nat) := zeroCount i == 1 && !gate i

theorem table_complete : table = [
 [0,0,0,0,0], [0,0,0,2,2], [0,0,2,1,2], [0,0,2,2,0], [0,2,1,1,2],
 [0,2,1,2,0], [0,2,2,0,0], [0,2,2,2,2], [1,1,2,0,2], [1,2,0,0,2],
 [1,2,0,2,1], [2,0,0,0,2], [2,0,0,2,1], [2,0,2,1,1], [2,0,2,2,2],
 [2,1,1,2,0], [2,1,2,0,0], [2,2,0,0,0], [2,2,0,2,2], [2,2,2,0,2], [2,2,2,2,0]] := by decide

def nearZeros (i : Nat) := ix.any (fun p => table[i]![p]! == 0 && table[i]![(p+1)%5]! == 0)
theorem adjacent_zeros : states.all (fun i => zeroCount i <= 1 || nearZeros i) = true := by decide

def data (i : Nat) : List Nat × List Nat :=
 (ix.map (low table[i]!), ix.map (fun v => (win table[i]! v).head!))
structure Move where
 dst : Nat
 delta : Int
 down : Nat
 deriving Repr, DecidableEq, Inhabited

def move (i j : Nat) (delta : Int) : Option Move :=
 let a := data i
 let b := data j
 let diff := ix.map (fun v => Int.ofNat b.1[v]! + delta - Int.ofNat a.1[v]!)
 if ix.all (fun v => -1 <= diff[v]! && diff[v]! <= 1 &&
     (diff[v]! == 0 || a.2[v]! == b.2[v]!)) then
  some ⟨j, delta, ix.foldl (fun m v => if diff[v]! == -1 then m + 2^v else m) 0⟩
 else none

def moves (i : Nat) := states.flatMap (fun j => ([-1,0,1] : List Int).filterMap (move i j))
def partition (a b c : Nat) :=
 (a &&& b) == 0 && (a &&& c) == 0 && (b &&& c) == 0 && (a ||| b ||| c) == 31

def triples (ms : List Move) : List (Move × Move × Move) :=
 ms.flatMap (fun a => ms.flatMap (fun b => (ms.filter (fun c => partition a.down b.down c.down)).map (fun c => (a,b,c))))

theorem no_birth_three_zeros : states.all (fun i => zeroCount i != 3 ||
 (triples ((moves i).filter (fun m => !(m.dst == i && m.delta == -1)))).isEmpty) = true := by decide

def allowedHeightTwo (m : Move) :=
 if m.delta == -1 then gate m.dst else if m.delta == 0 then zeroCount m.dst == 1 else zeroCount m.dst != 3

def isDownGate (i : Nat) (m : Move) := m.delta == -1 && gate m.dst && port m.dst == port i
def isSide (i : Nat) (s : Nat) (m : Move) := m.delta == 0 && dtype m.dst && port m.dst == (port i+s)%5

theorem h2_neighborhood : states.all (fun i => !dtype i ||
 (triples ((moves i).filter allowedHeightTwo)).all (fun (a,b,c) =>
  let ms := [a,b,c]
  ms.any (isDownGate i) && ms.any (isSide i 2) && ms.any (isSide i 3))) = true := by decide

theorem rise_from_gate : states.all (fun i => !gate i || (moves i).all (fun m =>
 m.delta != 1 || zeroCount m.dst != 1 || port m.dst == port i)) = true := by decide

theorem three_side_steps : ([2,3] : List Nat).all (fun a => [2,3].all (fun b => [2,3].all (fun c => (a+b+c)%5 != 0))) = true := by decide

def rowCase (i : Nat) := (data i).1 == [0,1,1,1,1] || (data i).1 == [0,1,2,2,1]

theorem corner_row : states.all (fun i => zeroCount i == 3 ||
 (List.range 4).all (fun h =>
  let f := (data i).1.map (·+h)
  !(f[0]! == 3 && f[1]! == 4 && f[4]! == 4) ||
   (h == 3 && port i == 0 && rowCase i))) = true := by decide

#print axioms table_complete
#print axioms adjacent_zeros
#print axioms no_birth_three_zeros
#print axioms h2_neighborhood
#print axioms rise_from_gate
#print axioms three_side_steps
#print axioms corner_row
end SinglePentagon10
