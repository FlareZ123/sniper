import SinglePentagon10

namespace PentagonBirth10
open SinglePentagon10
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def ctype (i : Nat) := zeroCount i == 2
def h3move (m : Move) :=
 if m.delta == -1 then gate m.dst else if m.delta == 0 then zeroCount m.dst != 3 && zeroCount m.dst != 5 else zeroCount m.dst != 3
def h3triples (i : Nat) := triples ((moves i).filter h3move)
def downGate (m : Move) := m.delta == -1 && gate m.dst
def lateralC (m : Move) := m.delta == 0 && ctype m.dst
def lateralD (m : Move) := m.delta == 0 && dtype m.dst

theorem c_birth : states.all (fun i => !ctype i || (h3triples i).all (fun (a,b,c) =>
 let ms := [a,b,c]
 (ms.filter downGate).length == 2 && (ms.filter lateralD).length == 1)) = true := by decide

theorem d_birth : states.all (fun i => !dtype i || (h3triples i).all (fun (a,b,c) =>
 let ms := [a,b,c]
 (ms.filter downGate).length == 1 &&
 ((ms.filter lateralC).length == 1 && !(ms.any (isSide i 2)) && !(ms.any (isSide i 3)) ||
  (ms.filter lateralC).isEmpty && ms.any (isSide i 2) && ms.any (isSide i 3)))) = true := by decide

theorem gate_lateral : states.all (fun i => !gate i || (moves i).all (fun m =>
 m.delta != 0 || (gate m.dst && port m.dst == port i))) = true := by decide

#print axioms c_birth
#print axioms d_birth
#print axioms gate_lateral
end PentagonBirth10
