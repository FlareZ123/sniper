import Std

namespace StarEdgeImage84

abbrev C := Nat × Nat × Nat
abbrev R := Nat × Nat

def group (a b c : Nat) (p : Bool) : List C :=
  (List.range (a+1)).flatMap fun x =>
    (List.range (b+1)).flatMap fun y =>
      (List.range (c+1)).filterMap fun z =>
        if (x+y+z)%2 == p.toNat then some (x,y,z) else none

def add (A B : List C) : List C :=
  (A.flatMap fun a => B.map fun b =>
    ((a.1+b.1)%4,(a.2.1+b.2.1)%4,(a.2.2+b.2.2)%4)).eraseDups

def F (p : Bool) (x : Nat) : Nat :=
  ((x + (if x%2=p.toNat then 0 else 1))/2)%2

def image (A : List C) (p q g : Bool) : List R :=
  (A.filterMap fun (x,y,z) =>
    if (F p x + F q y)%2 == g.toNat then
      some ((x+4-(if y%2=q.toNat then 0 else 1))%4,z)
    else none).eraseDups

/-- The remaining four all-order geometries are constant-size group sums. -/
theorem single222 (P p q g : Bool) :
    4 ≤ (image (group 2 2 2 P) p q g).length := by
  revert P p q g
  decide

theorem double112 (P Q p q g : Bool) :
    4 ≤ (image (add (group 1 1 2 P) (group 1 1 2 Q)) p q g).length := by
  revert P Q p q g
  decide

theorem one112_two_pairs (P Q S p q g : Bool) :
    4 ≤ (image (add (add (group 1 1 2 P) (group 1 0 1 Q)) (group 0 1 1 S)) p q g).length := by
  revert P Q S p q g
  decide

theorem two_triple_image (P Q p q g : Bool) :
    let I := image (add (group 1 1 1 P) (group 1 1 1 Q)) p q g
    4 ≤ I.length ∨
      (P = Q ∧ p ≠ q ∧ g = false ∧ I.length = 3 ∧
        I.all (fun r => r.2 != (if P then 0 else 2)) = true) := by
  revert P Q p q g
  decide

def triangle : List C :=
  add (add (group 1 1 0 false) (group 1 0 1 false)) (group 0 1 1 false)

theorem triangle_image (p q g : Bool) :
    let I := image triangle p q g
    4 ≤ I.length ∨
      (p ≠ q ∧ g = false ∧ I.length = 3 ∧
        (I.map Prod.snd).eraseDups.length = 3) ∨
      (p = q ∧ g = true ∧ I.length = 2 ∧
        I.all (fun r => r.2 == 1) = true) := by
  revert p q g
  decide

end StarEdgeImage84

#print axioms StarEdgeImage84.single222
#print axioms StarEdgeImage84.double112
#print axioms StarEdgeImage84.one112_two_pairs
#print axioms StarEdgeImage84.two_triple_image
#print axioms StarEdgeImage84.triangle_image
