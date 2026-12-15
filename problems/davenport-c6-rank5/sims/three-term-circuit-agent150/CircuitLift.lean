import Std

/-! Finite algebra and exact branching implications for the distinct
three-term circuit a,b,a+b. The C++ exhaustive enumeration is separate. -/
namespace CircuitLift
abbrev F3 := Fin 3

def add3 : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (a%3+b%3)%3 + 3*add3 n (a/3) (b/3)

def subsetSums (n : Nat) : List Nat → List Nat
  | [] => [0]
  | a::as => let s := subsetSums n as; s ++ s.map (add3 n a)

def signedSums (n : Nat) : List Nat → List (Nat × Nat)
  | [] => [(0,1)]
  | a::as => let s := signedSums n as; s ++ s.map (fun (t,c) => (add3 n a t,(3-c)%3))

def q (n : Nat) (as : List Nat) (t : Nat) : Nat :=
  ((signedSums n as).foldl (fun s (u,c) => if u=t then s+c else s) 0)%3

-- Coordinates (quotient t, radical b-a), base-three codes.
def circuit := [1,4,5]

theorem circuit_sum : circuit.foldl (add3 2) 0 = 7 := by decide

theorem full_fibers : (List.range 9).all (fun x =>
  (subsetSums 2 circuit).contains x == (x%3 != 2 || x=5)) = true := by decide

theorem signed_fibers : (List.range 9).map (q 2 circuit) = [1,2,0,1,2,0,1,2,0] := by decide

-- For the distinguished c=a+b split, the central quotient fiber can
-- be canceled by either a or b, which differ by radical scalar 1.
theorem center_value : ∀ s : F3, s≠0 → s+1≠0 → s=1 := by decide

theorem centered_eq : ∀ x e r : F3, x+(e+r)=1 ↔ (x+e-1)+r=0 := by decide

theorem adjacent_plus : ∀ x e r : F3, x+(e+2+r)=(x+e-1)+r := by decide

theorem adjacent_minus : ∀ x e r : F3, x+(e-2+r)+1=(x+e-1)+r := by decide

-- The exact homogeneous branching rules over F3. These justify
-- every forced equation and both branches of the linear solver.
theorem force_minus : ∀ a b : F3, a≠0 → b≠0 → a+b≠0 → a-b=0 := by decide

theorem force_plus : ∀ a b : F3, a≠0 → b≠0 → a-b≠0 → a+b=0 := by decide

theorem branch_complete : ∀ a b : F3, a≠0 → b≠0 → a+b=0 ∨ a-b=0 := by decide

theorem branch_disjoint : ∀ a b : F3, a≠0 → b≠0 → ¬(a+b=0 ∧ a-b=0) := by decide

#print axioms circuit_sum
#print axioms full_fibers
#print axioms signed_fibers
#print axioms center_value
#print axioms centered_eq
#print axioms adjacent_plus
#print axioms adjacent_minus
#print axioms force_minus
#print axioms force_plus
#print axioms branch_complete
#print axioms branch_disjoint
end CircuitLift
