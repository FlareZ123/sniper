import Std

namespace NullityCompletion20

abbrev Vector (n : Nat) := Fin n → Int
abbrev Matrix (n : Nat) := Fin n → Fin n → Int

def mulVec {n : Nat} (B : Matrix n) (x : Vector n) : Vector n :=
  fun i => (List.ofFn (fun w : Fin n => B i w * x w)).sum

def mul {n : Nat} (B C : Matrix n) : Matrix n :=
  fun i j => mulVec B (fun w => C w j) i

def symmetric {n : Nat} (C : Matrix n) : Prop :=
  ∀ i j, C i j = C j i

-- A set of k coordinate indices that determines each vector in a fiber of B.
-- Rational Gaussian elimination supplies such a set with k = nullity(B).
def determining {n : Nat} (B : Matrix n) (S : Fin n → Prop) : Prop :=
  ∀ x y : Vector n, mulVec B x = mulVec B y →
    (∀ i, S i → x i = y i) → x = y

-- All symmetric matrix completions of the *ordinary* product are determined
-- by their principal restriction to the free indices, not k full columns.
theorem principal_restriction_injective {n : Nat} (B C D : Matrix n)
    (S : Fin n → Prop) (hS : determining B S)
    (hC : symmetric C) (hD : symmetric D) (hprod : mul B C = mul B D)
    (hfree : ∀ i j, S i → S j → C i j = D i j) : C = D := by
  have hcol : ∀ j, mulVec B (fun i => C i j) = mulVec B (fun i => D i j) := by
    intro j
    funext i
    exact congrFun (congrFun hprod i) j
  have hfcol : ∀ j, S j → ∀ i, C i j = D i j := by
    intro j hj i
    exact congrFun (hS _ _ (hcol j) (fun w hw => hfree w j hw hj)) i
  funext i j
  have hrow : ∀ w, S w → C w j = D w j := by
    intro w hw
    calc
      C w j = C j w := hC w j
      _ = D j w := hfcol w hw j
      _ = D w j := (hD w j).symm
  exact congrFun (hS _ _ (hcol j) hrow) i

-- The actual target is part of the input; B need not be nonsingular.
theorem target_fiber_injective {n : Nat} (B A C D : Matrix n)
    (S : Fin n → Prop) (hS : determining B S)
    (hC : symmetric C) (hD : symmetric D)
    (hBC : mul B C = A) (hBD : mul B D = A)
    (hfree : ∀ i j, S i → S j → C i j = D i j) : C = D :=
  principal_restriction_injective B C D S hS hC hD (hBC.trans hBD.symm) hfree

-- In a simple adjacency matrix, knowing the strict upper triangle of the
-- free principal block is sufficient; its diagonal is fixed and its lower
-- triangle follows by symmetry.
theorem simple_upper_triangle_injective {n : Nat} (B A C D : Matrix n)
    (S : Fin n → Prop) (hS : determining B S)
    (hC : symmetric C) (hD : symmetric D)
    (hCdiag : ∀ i, C i i = 0) (hDdiag : ∀ i, D i i = 0)
    (hBC : mul B C = A) (hBD : mul B D = A)
    (hfree : ∀ i j, S i → S j → i.val < j.val → C i j = D i j) : C = D := by
  apply target_fiber_injective B A C D S hS hC hD hBC hBD
  intro i j hi hj
  by_cases hlt : i.val < j.val
  · exact hfree i j hi hj hlt
  by_cases heq : i = j
  · subst j
    rw [hCdiag, hDdiag]
  have hv : i.val ≠ j.val := fun h => heq (Fin.ext h)
  have hgt : j.val < i.val := by omega
  calc
    C i j = C j i := hC i j
    _ = D j i := hfree j i hj hi hgt
    _ = D i j := (hD i j).symm

#print axioms principal_restriction_injective
#print axioms target_fiber_injective
#print axioms simple_upper_triangle_injective

end NullityCompletion20
