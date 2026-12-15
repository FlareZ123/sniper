import Std

namespace ElevenSupport
set_option maxHeartbeats 0

def G1 : List Nat := [4,5,6,8,9,10,12,16,17,18,19]
def G2 : List Nat := [1,6,7,8,9,12,13,16,17,18,19]
def row (G : List Nat) (a : Nat) : Nat :=
  ((List.range 11).filter (fun i => ((List.range 5).filter (fun j => a.testBit j && G[i]!.testBit j)).length % 2 == 1)).foldl (fun x i => x ||| (1 <<< i)) 0

def canon (G : List Nat) (b : Nat) : Nat :=
  (List.range 32).foldl (fun c a => min c (b ^^^ row G a)) b

def pairs : List (Nat × Nat) := (List.range 11).flatMap fun i => ((List.range 11).filter (fun j => i < j)).map (fun j => (i,j))
def pairclass (G : List Nat) (i j : Nat) : List (Nat × Nat) :=
  pairs.filter fun p => canon G ((1 <<< p.1) ||| (1 <<< p.2)) == canon G ((1 <<< i) ||| (1 <<< j))

theorem first_unique : ([(0,4),(0,5),(1,3),(1,5),(2,3),(2,4)] : List (Nat × Nat)).all (fun p => pairclass G1 p.1 p.2 == [p]) = true := by decide

theorem first_two_classes : pairclass G1 0 1 = [(0,1),(2,6)] ∧ pairclass G1 3 4 = [(3,4),(5,6)] := by decide

theorem second_unique : ((List.range 10).map (fun i => i+1)).all (fun i => pairclass G2 0 i == [(0,i)]) = true := by decide

def dot (m : Nat) : Nat := ((List.range 11).filter (fun i => m.testBit i)).foldl (fun s i => s + (if i=0 then 1 else 2)) 0 % 3

def syndrome (m : Nat) : Nat := ((List.range 11).filter (fun i => m.testBit i)).foldl (fun s i => s ^^^ G2[i]!) 0

def certs : List (List (Nat × Nat)) := [
 [(5,2),(507,2),(28,1),(100,1),(388,1),(849,1),(689,1),(1193,1),(694,2)],
 [(27,2),(99,2),(387,1),(847,1),(2045,2),(122,2),(1539,1),(1207,1)],
 [(2,1),(485,2),(1565,2),(840,2),(1200,2)]]

def valid (t : Nat) (c : List (Nat × Nat)) : Bool :=
  c.all (fun p => syndrome p.1 == 6 && dot p.1 == t) &&
  (c.foldl (fun s p => s+p.2) 0 % 3 == 0) &&
  (List.range 11).all (fun i => c.foldl (fun s p => s + if p.1.testBit i then p.2 else 0) 0 % 3 == 1)

theorem fiber_certificates : (List.range 3).all (fun t => valid t certs[t]!) = true := by decide

theorem scalar_first_impossible (a b c d e f z : Fin 3) :
  a*e=2 → a*f=2 → b*d=2 → b*f=2 → c*d=2 → c*e=2 →
  a*b+c*z=2 → d*e+f*z=2 → False := by
  revert a b c d e f z
  decide

theorem scalar_second (a b : Fin 3) : a*b=2 → a ≠ 0 ∧ b = -a := by
  revert a b
  decide

#print axioms first_unique
#print axioms first_two_classes
#print axioms second_unique
#print axioms fiber_certificates
#print axioms scalar_first_impossible
#print axioms scalar_second
end ElevenSupport
