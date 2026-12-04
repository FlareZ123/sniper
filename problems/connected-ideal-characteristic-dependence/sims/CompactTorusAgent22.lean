import Std

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace CompactTorus

-- Labels: B 0..4, T 5..14, U 15..19, V 20..24, W 25..29.
def ring (x : Nat) : Nat := if x < 5 then 0 else if x < 15 then 1 else if x < 20 then 2 else if x < 25 then 3 else 4
def idx (x : Nat) : Nat := if x < 5 then x else if x < 15 then x-5 else if x < 20 then x-15 else if x < 25 then x-20 else x-25
def ringLen (r : Nat) : Nat := if r == 1 then 10 else 5

def consec (n x y : Nat) : Bool := ((x+1)%n == y) || ((y+1)%n == x)
def cross (r s i j : Nat) : Bool :=
  if r == 0 && s == 1 then (j%5 == i) || (j%5 == (i+1)%5)
  else if r == 1 && s == 2 then (i == 2*j) || (i == 2*j+1) || (i == (2*j+2)%10)
  else if r == 2 && s == 3 then (i == j) || (i == (j+1)%5)
  else if r == 3 && s == 4 then (i == j) || (i == (j+1)%5)
  else if r == 0 && s == 4 then (j == i) || (j == (i+1)%5)
  else false

def adj (x y : Nat) : Bool :=
  let r := ring x; let s := ring y
  let i := idx x; let j := idx y
  if r == s then consec (ringLen r) i j
  else if r < s then cross r s i j else cross s r j i

def vertices : List Nat := List.range 30

def noSquare : Bool := vertices.all fun a => vertices.all fun b =>
  if a < b && !(adj a b) then
    let cs := vertices.filter fun v => adj a v && adj b v
    cs.all fun c => cs.all fun d => c == d || adj c d
  else true

def noTetra : Bool := vertices.all fun a =>
  let ns := vertices.filter fun b => a < b && adj a b
  ns.all fun b =>
    let cs := ns.filter fun c => b < c && adj b c
    cs.all fun c => cs.all fun d => !(c < d && adj c d)

def edgeCount : Nat := (vertices.map fun a => (vertices.filter fun b => a < b && adj a b).length).foldl (· + ·) 0

def triCount : Nat := (vertices.map fun a => ((vertices.filter fun b => a < b && adj a b).map fun b => (vertices.filter fun c => b < c && adj a c && adj b c).length).foldl (· + ·) 0).foldl (· + ·) 0

def simpleCheck : Bool := vertices.all fun a => !(adj a a) && (vertices.all fun b => adj a b == adj b a)

theorem square_free : noSquare = true := by decide
theorem tetra_free : noTetra = true := by decide
theorem graph_simple : simpleCheck = true := by decide
theorem edges_exact : edgeCount = 95 := by decide
theorem triangles_exact : triCount = 65 := by decide

#print axioms square_free
#print axioms tetra_free
#print axioms graph_simple
#print axioms edges_exact
#print axioms triangles_exact
end CompactTorus
