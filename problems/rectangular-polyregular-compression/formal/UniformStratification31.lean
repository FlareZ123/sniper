import Std

namespace UniformStratification31

-- A nonnegative polynomial is a finite sum of nonnegative-coefficient products.
def monEval (xs : List Nat) : Nat := xs.prod
def polyEval (p : List (Nat × List Nat)) : Nat := (p.map fun (c,xs) => c * monEval xs).sum

theorem monNonneg (xs : List Nat) : 0 ≤ monEval xs := Nat.zero_le _
theorem polyNonneg (p : List (Nat × List Nat)) : 0 ≤ polyEval p := Nat.zero_le _

-- Refining a frequent cell increases the population baseline; the old shifted
-- size is the sum of new nonnegative increments and a nonnegative constant.
theorem refinePopulation (M base inc : Nat) (h : M ≤ base) :
    base + inc - M = (base-M) + inc := by omega

theorem refineCoordinate (T T' x : Nat) (h : T ≤ T') :
    T'+x-T = (T'-T)+x := by omega

-- Coordinatewise positive substitutions distribute over sum/product.
theorem affineProduct (a b x y : Nat) :
    (a+x)*(b+y) = a*b+a*y+x*b+x*y := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

-- Every matched population group must occur in the dominator's support.
def support (gs : List (List Nat)) : List Bool := gs.map (! ·.isEmpty)

theorem supportMonotone (a b : List Nat) (h : a.length ≤ b.length) :
    a ≠ [] → b ≠ [] := by
  intro ha hb
  subst b
  cases a <;> simp_all

-- Erasing a group leaves coefficients of terms with no occurrence in it.
def eraseUnused (p : List (Nat × List Nat)) (g : Nat) :=
    p.filter fun u => !(u.2.contains g)

theorem eraseUnused_keeps (p : List (Nat × List Nat)) (g : Nat)
    (u : Nat × List Nat) (hu : u ∈ p) (h : g ∉ u.2) :
    u ∈ eraseUnused p g := by
  simp [eraseUnused,hu,h]

#print axioms monNonneg
#print axioms polyNonneg
#print axioms refinePopulation
#print axioms refineCoordinate
#print axioms affineProduct
#print axioms supportMonotone
#print axioms eraseUnused_keeps
end UniformStratification31
