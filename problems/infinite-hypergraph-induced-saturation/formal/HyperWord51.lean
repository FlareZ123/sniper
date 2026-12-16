import Std

/- Finite certificate for the three exceptional ordered-word hosts.
   Vertex indices are 0,...,4. A mask uses lexicographic triples. -/
namespace HyperWord51
abbrev Word := List Nat
abbrev Triple := Nat × Nat × Nat

def triples : List Triple := [(0,1,2),(0,1,3),(0,1,4),(0,2,3),(0,2,4),
  (0,3,4),(1,2,3),(1,2,4),(1,3,4),(2,3,4)]

def words (m : Nat) : Nat → List Word
  | 0 => [[]]
  | n+1 => (List.range m).flatMap fun a => (words m n).map (a :: ·)

def select (w : Word) (t : Triple) : Word := [w.getD t.1 0,w.getD t.2.1 0,w.getD t.2.2 0]

def mask (p : Triple → Bool) : Nat := ((List.range 10).map fun i =>
  if p (triples.getD i (0,0,0)) then 2^i else 0).foldl (· + ·) 0

def vmask (w : Word) : Nat := (w.map fun v => 2^v).foldl (· + ·) 0

def distinct (w : Word) : Bool := w.eraseDups.length == w.length

def isoMasks (e : List Nat) : List Nat :=
  ((words 5 5).filter distinct).map (fun p => mask (fun t => e.contains (vmask (select p t)))) |>.eraseDups

def h0 : List Nat := [7,11,19]
def h1 : List Nat := [7,11,19,21]
def h2 : List Nat := [7,11,19,21,22]
def r0 : List Word := [[0,0,0],[0,2,0],[1,0,0],[1,1,0],[1,1,2],[1,2,2],[2,0,2],[2,2,2]]
def r1 : List Word := [[0,1,0],[1,0,0],[1,0,1]]
def r2 : List Word := [[0,0,1],[0,1,1]]

def colMask (r : List Word) (u : Word) : Nat := mask fun t => r.contains (select u t)

def avoids (m : Nat) (r : List Word) (e : List Nat) : Bool :=
  let bad := isoMasks e
  (words m 5).all fun u => !(bad.contains (colMask r u))

def witnesses (m : Nat) (r : List Word) (e : List Nat) : Bool :=
  let bad := isoMasks e
  let marked := (words m 5).flatMap fun u =>
    let mu := colMask r u
    ((List.range 10).filter fun i => bad.contains (Nat.xor mu (2^i))).map fun i =>
      select u (triples.getD i (0,0,0))
  (words m 3).all fun w => marked.contains w

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert0 : avoids 3 r0 h0 = true ∧ witnesses 3 r0 h0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert1 : avoids 2 r1 h1 = true ∧ witnesses 2 r1 h1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert2 : avoids 2 r2 h2 = true ∧ witnesses 2 r2 h2 = true := by decide

#print axioms cert0
#print axioms cert1
#print axioms cert2
end HyperWord51
