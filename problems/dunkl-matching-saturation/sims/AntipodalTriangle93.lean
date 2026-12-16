import Std

namespace AntipodalTriangle93

abbrev Edge := Nat × Nat
abbrev Matching := List Edge

def crossed (i j : Nat) : Bool :=
  (i == 1 && j == 2) || (i == 2 && j == 3) || (i == 3 && j == 4)

def legalEdge (e : Edge) : Bool :=
  let (a,b) := e
  a < b && b < 10 &&
    (a / 2 == b / 2 || ((a + b) % 2 == 1) == crossed (a / 2) (b / 2))

def valid (m : Matching) : Bool :=
  m.length == 5 && m.all (fun e => e.1 < e.2 && e.2 < 10) &&
    (List.range 10).all (fun v => (m.filter (fun e => e.1 == v || e.2 == v)).length == 1)

def actual (m : Matching) : Bool := valid m && m.all legalEdge

-- All three perfect matchings coincide away from four vertices and are distinct.
def garnirTriple (x y z : Matching) : Bool :=
  valid x && valid y && valid z &&
    (x.filter (fun e => y.contains e)).length == 3 &&
    (x.filter (fun e => z.contains e)).length == 3 &&
    (y.filter (fun e => z.contains e)).length == 3 &&
    (x.filter (fun e => y.contains e && z.contains e)).length == 3

def m1 : Matching := [(0,2),(1,3),(4,7),(5,6),(8,9)]
def m2 : Matching := [(0,2),(1,7),(3,4),(5,6),(8,9)]
def m3 : Matching := [(0,2),(1,4),(3,7),(5,6),(8,9)]
def m4 : Matching := [(0,2),(1,5),(3,4),(6,7),(8,9)]
def m5 : Matching := [(0,2),(1,5),(3,4),(6,9),(7,8)]
def m6 : Matching := [(0,2),(1,5),(3,7),(4,8),(6,9)]
def m7 : Matching := [(0,2),(1,5),(3,8),(4,7),(6,9)]
def m8 : Matching := [(0,6),(1,5),(2,8),(3,9),(4,7)]
def m9 : Matching := [(0,8),(1,5),(2,6),(3,9),(4,7)]
def m10 : Matching := [(0,2),(1,5),(3,9),(4,7),(6,8)]
def m11 : Matching := [(0,2),(1,5),(3,6),(4,7),(8,9)]
def m12 : Matching := [(0,2),(1,5),(3,7),(4,6),(8,9)]
def m13 : Matching := [(0,2),(1,6),(3,7),(4,5),(8,9)]

theorem seeds : ([m1,m2,m4,m5,m6,m8,m9].all actual) = true := by decide

theorem six_steps : ([garnirTriple m3 m1 m2, garnirTriple m7 m5 m6,
  garnirTriple m10 m8 m9, garnirTriple m11 m7 m10,
  garnirTriple m12 m4 m11, garnirTriple m13 m3 m12].all id) = true := by decide

theorem target : m13 = [(0,2),(1,6),(3,7),(4,5),(8,9)] := rfl

-- The scalar identity, valid in every commutative ring by expansion.
theorem garnir_int (a b c d : Int) :
  (a-b)*(c-d) - (a-c)*(b-d) + (a-d)*(b-c) = 0 := by
  simp only [Int.mul_sub, Int.mul_comm]
  omega

#print axioms seeds
#print axioms six_steps
#print axioms target
#print axioms garnir_int
end AntipodalTriangle93
