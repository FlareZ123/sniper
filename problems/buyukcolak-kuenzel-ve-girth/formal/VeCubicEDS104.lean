import Std

namespace VeCubicEDS104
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
def ring (r : Nat) (twist : Bool) : Graph :=
  (List.range r).flatMap (fun i =>
    let j := (i+1)%r
    let a := if twist && j == 0 then 2 else 1
    let b := if twist && j == 0 then 1 else 2
    block i ++ [(4*i+1,4*j+a),(4*i+2,4*j+b),(4*i+3,4*((i+2)%r)+3)])

def square : Graph :=
  (List.range 4).flatMap (fun i =>
    let j := (i+1)%4
    let a := if j == 0 then 2 else 1
    let b := if j == 0 then 1 else 2
    block i ++ [(4*i+1,4*j+a),(4*i+2,4*j+b)]) ++ [(3,11),(7,15)]
def centers (r : Nat) : Set := (List.range r).map (4*·)
def squareSet : Set := [1,2,3,7,10]
def ringSet (r : Nat) : Set :=
  [9,10,11,4*(r-1)+1,4*(r-1)+2,4*(r-1)+3] ++
  ((List.range r).filter (fun i => 3 ≤ i && i < r-1)).map (4*·)

theorem square_witness : good square (centers 4) = true ∧
    good square squareSet = true ∧ (centers 4).length = 4 ∧ squareSet.length = 5 := by decide

theorem square_private_edges :
  (squareSet.filter (fun v => closed square [v] 1 || closed square [v] 5)) = [1] ∧
  (squareSet.filter (fun v => closed square [v] 12 || closed square [v] 13)) = [2] ∧
  (squareSet.filter (fun v => closed square [v] 3 || closed square [v] 11)) = [3] ∧
  (squareSet.filter (fun v => closed square [v] 4 || closed square [v] 7)) = [7] ∧
  (squareSet.filter (fun v => closed square [v] 8 || closed square [v] 10)) = [10] := by decide

theorem ring7_both : good (ring 7 false) (ringSet 7) = true ∧
    good (ring 7 true) (ringSet 7) = true ∧ (ringSet 7).length = 9 := by decide

theorem ring9_both : good (ring 9 false) (ringSet 9) = true ∧
    good (ring 9 true) (ringSet 9) = true ∧ (ringSet 9).length = 11 := by decide

theorem ring12_both : good (ring 12 false) (ringSet 12) = true ∧
    good (ring 12 true) (ringSet 12) = true ∧ (ringSet 12).length = 14 := by decide

-- Only two distinct spare neighbors can be targets of distinct permitted choices.
theorem two_spare_no_four (f : Fin 4 → Fin 2) : ¬ Function.Injective f := by
  intro h
  have h01 : f 0 ≠ f 1 := fun e => by have := h e; omega
  have h02 : f 0 ≠ f 2 := fun e => by have := h e; omega
  have h12 : f 1 ≠ f 2 := fun e => by have := h e; omega
  omega

-- With two distinct choices and two possible targets, each spare is attained.
theorem two_spare_both (f : Fin 2 → Fin 2) (h : Function.Injective f) :
    ∀ x : Fin 2, ∃ y : Fin 2, f y = x := by
  intro x
  by_cases hx : f 0 = x
  · exact ⟨0,hx⟩
  · refine ⟨1,?_⟩
    have h01 : f 0 ≠ f 1 := fun e => by have := h e; omega
    omega

#print axioms square_witness
#print axioms square_private_edges
#print axioms ring7_both
#print axioms ring9_both
#print axioms ring12_both
#print axioms two_spare_no_four
#print axioms two_spare_both
end VeCubicEDS104
