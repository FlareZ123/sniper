import Std

namespace CoreDegree75

def selected (m v : Nat) : Bool := m.testBit v

def size (n m : Nat) : Nat := ((List.range n).filter (selected m)).length

def independent (es : List (Nat × Nat)) (m : Nat) : Bool :=
  es.all fun e => !(selected m e.1 && selected m e.2)

def neighbors (n : Nat) (es : List (Nat × Nat)) (m : Nat) : Nat :=
  ((List.range n).filter fun v => es.any fun e =>
    (e.1 == v && selected m e.2) || (e.2 == v && selected m e.1)).length

def masks (n : Nat) : List Nat := List.range (2^n)

def path3 : List (Nat × Nat) := [(0,1),(1,2)]
-- Endpoints 0,2; unique independent maximum has both.
def path3Rule (m : Nat) : Bool :=
  !independent path3 m || (size 3 m <= 2 && (size 3 m != 2 || m == 5))

theorem path3_split : (masks 3).all path3Rule = true := by decide

-- A,B,C,u,w,s at indices 0..5.
def split4 : List (Nat × Nat) := [(0,3),(0,4),(1,3),(1,4),(3,4),(1,5),(2,5)]
def split4Rule (m : Nat) : Bool :=
  !independent split4 m ||
    (size 6 m <= 3 && (size 6 m != 3 || m == 7) &&
      (neighbors 6 split4 m >= size 6 m) &&
      (neighbors 6 split4 m != size 6 m || m == 0 || m == 4 || m == 7))

theorem six_vertex_split : (masks 6).all split4Rule = true := by decide

-- Ap,Aq,Ar,Bp,Bq,Br,C,u,w,s at indices 0..9.
def block3 : List (Nat × Nat) := [(0,1),(1,2),(3,4),(4,5),(0,7),(2,8),
  (3,7),(5,8),(7,8),(3,9),(6,9)]
def block3Rule (m : Nat) : Bool :=
  !independent block3 m ||
    (neighbors 10 block3 m >= size 10 m &&
      (neighbors 10 block3 m != size 10 m || m == 0 || selected m 6))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem cubic_block_expansion : (masks 10).all block3Rule = true := by decide

-- Cap: r,a,b,c,d, with subdivided edge endpoints a,b.
def cap : List (Nat × Nat) := [(0,1),(0,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def capRule (m : Nat) : Bool :=
  !independent cap m ||
    (size 5 m <= 2 && (size 5 m != 2 || m == 6 || m == 9 || m == 17))

theorem cap_bound : (masks 5).all capRule = true := by decide

theorem cap_maxima : independent cap 6 = true ∧ independent cap 9 = true ∧
    independent cap 17 = true ∧ size 5 6 = 2 ∧ size 5 9 = 2 ∧ size 5 17 = 2 := by decide

#print axioms path3_split
#print axioms six_vertex_split
#print axioms cubic_block_expansion
#print axioms cap_bound
#print axioms cap_maxima
end CoreDegree75
