import Std
namespace VeTripleFive104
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
def block (i : Nat) : Graph := [(4*i,4*i+1),(4*i,4*i+2),(4*i,4*i+3)]
def d (j : Nat) : Nat := 1+j
def e (j : Nat) : Nat := 5+j
def h (i j : Nat) : Nat := 9+8*i+j
def k (i j : Nat) : Nat := 13+8*i+j
-- Eight centers: d,e,h_0,k_0,h_1,k_1,h_2,k_2.
def graph : Graph := (List.range 8).flatMap block ++
  (List.range 3).flatMap (fun i =>
    let js := (List.range 3).filter (· != i)
    [(d i,e i),(h i i,e i),(k i i,d i)] ++
    (js.zip js.reverse).flatMap fun (j,l) => [(d j,h i j),(e j,k i j),(h i j,k i l)])
def T : Set := [d 0,d 1,e 2,h 0 2,h 1 2,28]
def V : List Nat := List.range 32
-- A bounded-step Boolean reachability test. Repeated vertices are allowed;
-- any resulting walk can be shortened to a path of no greater length.
def step (s : List Nat) : List Nat := V.filter (closed graph s)
def reach4 (u : Nat) : List Nat := step (step (step (step [u])))
def leaf : List Nat := V.filter (fun v => v % 4 != 0)
theorem triple_core_six_for_eight : ind graph T = true ∧ ve graph T = true ∧
    T.length = 6 ∧ T.eraseDups.length = 6 := by decide
-- Every possible additional edge between leaves closes a walk of length <=4.
theorem triple_core_leaf_diameter : leaf.all (fun u => leaf.all ((reach4 u).contains)) = true := by decide
#print axioms triple_core_six_for_eight
#print axioms triple_core_leaf_diameter
end VeTripleFive104
