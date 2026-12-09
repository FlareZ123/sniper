import Std
namespace AUTernaryDependentGraph64

def add (a b : Nat) : Nat := (a%3+b%3)%3 + 3*((a/3%3+b/3%3)%3) + 9*((a/9%3+b/9%3)%3)
def neg (a : Nat) : Nat := add a a
def sub (a b : Nat) : Nat := add a (neg b)
def mul (a b : Nat) : Nat :=
  let a0 := a%3; let a1 := a/3%3; let a2 := a/9%3
  let b0 := b%3; let b1 := b/3%3; let b2 := b/9%3
  let p0 := a0*b0; let p1 := a0*b1+a1*b0; let p2 := a0*b2+a1*b1+a2*b0
  let p3 := a1*b2+a2*b1; let p4 := a2*b2
  (p0+2*p3)%3 + 3*((p1+p3+2*p4)%3) + 9*((p2+p4)%3)
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def H := List.range 27
-- Evaluation of the top covector annihilating (lambda,lambda^3).
def ev (a b l : Nat) : Nat := sub (mul a (pow l 3)) (mul b l)
def offGraph (a b : Nat) : Bool := (H.drop 1).all (fun l => ev a b l != 0)
def onto (a b : Nat) : Bool := (H.map (ev a b)).eraseDups.length == 27
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
-- Every off-graph dependent pair permits arbitrary scalar row evaluations.
theorem dependent_projection : H.all (fun a => H.all (fun b => !offGraph a b || onto a b)) = true := by native_decide
-- Six bivariate monomials in the order (j,j),(j,j+1), j=0,1,2.
def points : List (Nat × Nat) := [(1,1),(1,3),(1,9),(3,1),(3,3),(3,9)]
def row (p : Nat × Nat) : List Nat := (List.range 6).map fun i =>
  mul (pow p.1 (3^(i/2))) (pow p.2 (3^((i/2+i%2)%3)))
def mat := points.map row
def dual : List (List Nat) := [[20,24,8,11,3,1],[2,13,5,24,7,2],[25,21,6,12,5,1],[2,16,4,21,8,2],[22,19,7,15,4,1],[2,9,3,19,6,2]]
def entry (a b : List (List Nat)) (i j : Nat) : Nat :=
  (List.range 6).foldl (fun s k => add s (mul a[i]![k]! b[k]![j]!)) 0
-- Independent explicit certificate for coefficient recovery.
theorem monomial_inverse : (List.range 6).all (fun i => (List.range 6).all (fun j => entry dual mat i j == if i == j then 1 else 0)) = true := by decide
-- A factorization of the second output through the first cannot restore injectivity.
theorem fixed_ratio_collision {A B C : Type} (f : A → B) (g : B → C) (x y : A)
    (hne : x ≠ y) (heq : f x = f y) :
    ∃ a b : A, a ≠ b ∧ (f a, g (f a)) = (f b, g (f b)) := by
  exact ⟨x, y, hne, congrArg (fun z => (z, g z)) heq⟩
#print axioms dependent_projection
#print axioms monomial_inverse
#print axioms fixed_ratio_collision
end AUTernaryDependentGraph64
