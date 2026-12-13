import Std
open Lean.Grind

namespace DPVMorse43
variable {K : Type} [Field K]

def prodRoots (z : K) (xs : List K) : K := (xs.map (fun x => z - x)).prod

def prodDiff (a b : K) : List K → K
  | [] => 0
  | x :: xs => prodRoots b xs + (a - x) * prodDiff a b xs

theorem prodRoots_cons (z x : K) (xs : List K) :
    prodRoots z (x :: xs) = (z - x) * prodRoots z xs := by
  simp [prodRoots]

theorem product_divided_difference (a b : K) (xs : List K) :
    (a - b) * prodDiff a b xs = prodRoots a xs - prodRoots b xs := by
  induction xs with
  | nil => simp [prodDiff, prodRoots]; grind
  | cons x xs ih =>
    rw [prodDiff, prodRoots_cons, prodRoots_cons]
    grind

theorem product_at_member (a : K) (xs : List K) (h : a ∈ xs) :
    prodRoots a xs = 0 := by
  induction xs with
  | nil => simp at h
  | cons x xs ih =>
    rw [prodRoots_cons]
    rcases List.mem_cons.mp h with e | e
    · rw [e]; grind
    · rw [ih e]; grind

theorem product_not_member (a : K) (xs : List K) (h : a ∉ xs) :
    prodRoots a xs ≠ 0 := by
  induction xs with
  | nil => simp [prodRoots]; grind
  | cons x xs ih =>
    rw [prodRoots_cons]
    have hx : a ≠ x := fun e => h (List.mem_cons.mpr (Or.inl e))
    have ht : a ∉ xs := fun e => h (List.mem_cons.mpr (Or.inr e))
    have hh := ih ht
    grind

theorem off_diagonal_isolation (a b : K) (xs : List K)
    (ha : a ∈ xs) (hb : b ∈ xs) (hne : a ≠ b) : prodDiff a b xs = 0 := by
  have h := product_divided_difference a b xs
  rw [product_at_member a xs ha, product_at_member b xs hb] at h
  grind

theorem diagonal_isolation (a : K) (xs : List K)
    (ha : a ∈ xs) (hn : xs.Nodup) : prodDiff a a xs ≠ 0 := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    have hs := List.nodup_cons.mp hn
    rw [prodDiff]
    rcases List.mem_cons.mp ha with e | e
    · subst x
      have hp := product_not_member a xs hs.1
      grind
    · have hax : a ≠ x := by
        intro eq
        subst x
        exact hs.1 e
      have hp := product_at_member a xs e
      have hd := ih e hs.2
      grind

/-- The diagonal coefficient equals the product of differences after removing
    the one root, independent of where the root occurs in the list. -/
theorem diagonal_formula (a : K) (xs ys : List K) (h : a ∉ xs) :
    prodDiff a a (xs ++ a :: ys) = prodRoots a xs * prodRoots a ys := by
  induction xs with
  | nil => simp [prodDiff, prodRoots]; grind
  | cons x xs ih =>
    simp only [List.cons_append, prodDiff, prodRoots_cons]
    have ht : a ∉ xs := fun e => h (List.mem_cons.mpr (Or.inr e))
    have hm : a ∈ xs ++ a :: ys := List.mem_append.mpr (Or.inr (by simp))
    rw [product_at_member a _ hm, ih ht]
    grind

/-- Algebraic expansion used in the negative perturbation of a radical block.
    The analytic strict negativity for small positive epsilon is separate. -/
theorem negative_block (e kr zr rk rz zz : K) (hkr : kr = 0)
    (hzr : zr = rk) (hrz : rz = rk) :
    kr + e * rz + e * zr + e*e*zz = 2*e*rk + e*e*zz := by
  grind

/-- Classical Jacobi eigenvalue gap, over any field, not just integer parameters. -/
theorem jacobi_gap (a b j n : K) :
    n * (n + a + b + 1) - j * (j + a + b + 1) =
      (n-j) * (n+j+a+b+1) := by grind

#print axioms product_divided_difference
#print axioms product_at_member
#print axioms product_not_member
#print axioms off_diagonal_isolation
#print axioms diagonal_isolation
#print axioms diagonal_formula
#print axioms negative_block
#print axioms jacobi_gap
end DPVMorse43
