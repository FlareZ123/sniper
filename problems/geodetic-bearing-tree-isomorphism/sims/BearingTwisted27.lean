import Lean

/- Exact finite certificate for the order-27 twisted-field plane witness.
   The projective-plane and polarity-graph arguments are analytic. -/
namespace BearingTwisted27

def add (x y : Nat) : Nat :=
  (x%3+y%3)%3 + 3*((x/3%3+y/3%3)%3) + 9*((x/9%3+y/9%3)%3)
def mul (x y : Nat) : Nat :=
  let a := x%3; let b := x/3%3; let c := x/9%3
  let d := y%3; let e := y/3%3; let f := y/9%3
  let u := b*f+c*e; let v := c*f
  (a*d+u)%3 + 3*((a*e+b*d+u+v)%3) + 9*((a*f+b*e+c*d+v)%3)
def cube (x : Nat) : Nat := mul (mul x x) x
def neg (x : Nat) : Nat := add x x
def star (x y : Nat) : Nat := add (mul (cube x) y) (mul x (cube y))
def invL (z : Nat) : Nat := add (add (neg z) (cube z)) (neg (cube (cube z)))
def circ (x y : Nat) : Nat := invL (star x y)

def onLine (p : Nat × Nat) (m b : Nat) : Prop := p.2 = add (circ p.1 m) b
instance (p : Nat × Nat) (m b : Nat) : Decidable (onLine p m b) :=
  inferInstanceAs (Decidable (p.2 = add (circ p.1 m) b))

theorem no_cubic_root : ∀ x : Fin 3, x.val^3%3 ≠ (x.val+1)%3 := by decide
theorem first_sides :
  onLine (1,0) 2 1 ∧ onLine (0,1) 2 1 ∧ onLine (22,15) 2 1 ∧
  onLine (2,0) 3 3 ∧ onLine (0,3) 3 3 ∧ onLine (22,15) 3 3 := by decide

theorem second_sides :
  onLine (2,0) 24 24 ∧ onLine (4,4) 24 24 ∧ onLine (1,12) 24 24 := by decide

theorem third_sides :
  onLine (0,1) 0 1 ∧ onLine (1,1) 0 1 ∧ onLine (26,1) 0 1 ∧
  onLine (0,3) 16 3 ∧ onLine (4,4) 16 3 ∧ onLine (26,1) 16 3 := by decide

theorem nondegenerate_triangles :
  ¬ onLine (1,1) 2 1 ∧ ¬ onLine (4,4) 3 3 := by decide

theorem noncollinear_intersections :
  onLine (22,15) 4 11 ∧ onLine (1,12) 4 11 ∧
  ¬ onLine (26,1) 4 11 := by decide

theorem diagonal_rays :
  onLine (1,1) 1 0 ∧ onLine (4,4) 1 0 := by decide

#print axioms no_cubic_root
#print axioms first_sides
#print axioms second_sides
#print axioms third_sides
#print axioms nondegenerate_triangles
#print axioms noncollinear_intersections
#print axioms diagonal_rays
end BearingTwisted27
