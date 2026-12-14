import Std

namespace CheegerSharpCritic

def ids (m : Nat) := List.range m

def pairs (m : Nat) := (ids m).flatMap fun i => (ids m).filterMap fun j =>
  if i < j then some (i,j) else none

def triples (m : Nat) := (ids m).flatMap fun i => (pairs m).filterMap fun (j,k) =>
  if i < j then some (i,j,k) else none

def orders (m : Nat) := (ids m).flatMap fun i => (pairs m).filterMap fun (j,k) =>
  if i != j && i != k then some (i,j,k) else none

def pop (m a : Nat) := (ids m).countP (fun i => a.testBit i)
def dist (m a b : Nat) := (ids m).countP (fun i => a.testBit i != b.testBit i)
def D (a : Nat) (p : Nat × Nat) := !(a.testBit p.1 || a.testBit p.2)
def E (a : Nat) (p : Nat × Nat × Nat) := a.testBit p.1 || (a.testBit p.2.1 && a.testBit p.2.2)
def J (a : Nat) (p : Nat × Nat × Nat) := a.testBit p.1 && a.testBit p.2.1 && a.testBit p.2.2

def dc (m a : Nat) := (pairs m).countP (D a)
def ec (m a : Nat) := (orders m).countP (E a)
def jc (m a : Nat) := (triples m).countP (J a)
def dd (m a b : Nat) := (pairs m).countP (fun p => D a p != D b p)
def ed (m a b : Nat) := (orders m).countP (fun p => E a p != E b p)
def jd (m a b : Nat) := (triples m).countP (fun p => J a p != J b p)
def layer (m a l : Nat) := decide (l ≤ pop m a)
def ind (b : Bool) : Nat := if b then 1 else 0

def fourEdge (a b : Nat) : Bool :=
  decide (5 * dd 4 a b + 2 * ed 4 a b + ind (layer 4 a 3 != layer 4 b 3) +
    2 * ind (layer 4 a 4 != layer 4 b 4) + 6 * jd 4 a b ≤ 20 * dist 4 a b)

def fiveEdge (a b : Nat) : Bool :=
  decide (3 * dd 5 a b + ed 5 a b + 3 * jd 5 a b ≤ 18 * dist 5 a b)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_edges : (List.range 15).all (fun a => (List.range 15).all (fun b => fourEdge (a+1) (b+1))) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem five_edges : (List.range 32).all (fun a => (List.range 32).all (fun b => fiveEdge a b)) = true := by decide

def fourVertex (a : Nat) : Bool :=
  decide (21 ≤ 5 * dc 4 a + 2 * ec 4 a) &&
  decide (20 * pop 4 a ≤ 53 + ind (layer 4 a 3) + 2 * ind (layer 4 a 4) + 6 * jc 4 a)

def fiveVertex (a : Nat) : Bool :=
  decide (24 ≤ 3 * dc 5 a + ec 5 a) &&
  decide (18 * pop 5 a ≤ 60 + 3 * jc 5 a)

theorem four_vertices : (List.range 15).all (fun a => fourVertex (a+1)) = true := by decide
theorem five_vertices : (List.range 32).all fiveVertex = true := by decide

theorem combine_four (N M A B T : Int) (h1 : 21*N ≤ A) (h2 : A+B ≤ 20*T) (h3 : 20*T ≤ 53*M+B) : 21*N ≤ 53*M := by omega
theorem combine_five (N M A B T : Int) (h1 : 24*N ≤ A) (h2 : A+B ≤ 18*T) (h3 : 18*T ≤ 60*M+B) : 2*N ≤ 5*M := by omega

theorem compare_bounds (N M : Int) (hn : 0 ≤ N) (h : 2*N ≤ 5*M ∨ 21*N ≤ 53*M) : 21*N ≤ 53*M := by omega

theorem relative (N K M : Int) (hk : 2*K ≤ N) (h : M ≥ K ∨ 21*N ≤ 53*M) (hk0 : 0 ≤ K) : 42*K ≤ 53*M := by omega

#print axioms four_edges
#print axioms five_edges
#print axioms four_vertices
#print axioms five_vertices
#print axioms combine_four
#print axioms combine_five
#print axioms compare_bounds
#print axioms relative
end CheegerSharpCritic
