import Std

namespace VeDegreeFourEDS104
abbrev Edge := Nat × Nat
abbrev Graph := List Edge
abbrev Set := List Nat

def adj (g : Graph) (a b : Nat) : Bool :=
  g.any fun e => (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a)
def closed (g : Graph) (s : Set) (a : Nat) : Bool :=
  s.any fun b => a == b || adj g a b
def ve (g : Graph) (s : Set) : Bool :=
  g.all fun e => closed g s e.1 || closed g s e.2
def ind (g : Graph) (s : Set) : Bool :=
  g.all fun e => !(s.contains e.1 && s.contains e.2)
def minimal (g : Graph) (s : Set) : Bool :=
  ve g s && s.all (fun a => !(ve g (s.filter (· != a))))
def good (g : Graph) (s : Set) : Bool := ind g s && minimal g s

def block (i : Nat) : Graph := [(4*i,4*i+1),(4*i,4*i+2),(4*i,4*i+3)]
def square : Graph :=
  (List.range 4).flatMap (fun i =>
    let j := (i+1)%4
    let a := if j == 0 then 2 else 1
    let b := if j == 0 then 1 else 2
    block i ++ [(4*i+1,4*j+a),(4*i+2,4*j+b)]) ++ [(3,11),(7,15)]
def T1 : Set := [1,3,7,10,12]
def T2 : Set := [1,3,4,9,15]
def Q1 : Set := [3,7,9,10]
def Q2 : Set := [3,9,10,15]

theorem square_exchanges : good square T1 = true ∧ good square T2 = true ∧
    good square Q1 = true ∧ good square Q2 = true ∧
    T1.length = 5 ∧ T2.length = 5 ∧ Q1.length = 4 ∧ Q2.length = 4 := by decide

-- Six consecutive blocks beginning with a Z-type step-three chord.
def six : Graph :=
  (List.range 6).flatMap block ++
  (List.range 5).flatMap (fun i => [(4*i+1,4*(i+1)+1),(4*i+2,4*(i+1)+2)]) ++
  (List.range 4).map (fun i => (4*i+3,4*(i+2)+3)) ++ [(3,15),(6,17),(9,22)]
def T6 : Set := [1,8,15,17,22]
def free : Set := [1,7,11,13,18,23]

theorem six_exchange : ind six T6 = true ∧ ve six T6 = true ∧
    T6.length = 5 ∧ free.all (closed six T6) = true ∧
    (free.filter T6.contains).length = 1 := by decide

def demand (p j : Nat) : Nat :=
  9*j*(j-1) + 12*j*(p-j) + 4*(p-j)*(p-j-1)
def capacity (p j : Nat) : Nat := 18*j+6*(p-j)

theorem three_port_table : ∀ j : Fin 4,
    demand 3 j.val >= capacity 3 j.val ∧
    (demand 3 j.val = capacity 3 j.val ↔ j.val >= 2) := by decide
theorem four_port_table : ∀ j : Fin 5,
    demand 4 j.val > capacity 4 j.val := by decide

#print axioms square_exchanges
#print axioms six_exchange
#print axioms three_port_table
#print axioms four_port_table
end VeDegreeFourEDS104
