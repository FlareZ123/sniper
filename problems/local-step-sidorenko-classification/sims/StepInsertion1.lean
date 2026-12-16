import Std

namespace StepInsertion1

-- The all-one-sign configurations have total conditional mass p. The
-- opposite mixed-sign increment is chosen to balance the coarse block.
theorem internal_split_balance (p q u a b : Rat)
    (h : p*a+(1-p)*b=0) :
    p*(q+u*a)+(1-p)*(q+u*b)=q := by
  grind

-- In particular, k=2 gives two equally weighted same/mixed classes.
theorem binary_internal_split (q u h : Rat) :
    ((q+u*h)+(q-u*h))/2=q := by grind

-- The identical slopes from the two zero-mass rare types add to one
-- insertion slope. Thus a vanishing internal-split slope forces it zero.
theorem identical_slopes (j : Rat) (h : j/2+j/2=0) : j=0 := by grind

-- The symmetric profile split cancels first derivatives and averages
-- equal second derivatives without a factor-of-two ambiguity.
theorem opposite_linear (a b : Rat) : ((a+b)+(a-b))/2=a := by grind
theorem equal_quadratic (a b : Rat) : ((a+b)+(a+b))/2=a+b := by grind

-- Finite centered mass derivative: subtracting the common insertion
-- base-point term does not change a zero-total-mass directional sum.
theorem centered_sum (xs : List (Rat × Rat)) (c : Rat) :
    (xs.map (fun x => x.1*(x.2-c))).sum =
      (xs.map (fun x => x.1*x.2)).sum-c*(xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    grind

theorem zero_mass_centering (xs : List (Rat × Rat)) (c : Rat)
    (h : (xs.map Prod.fst).sum=0) :
    (xs.map (fun x => x.1*(x.2-c))).sum =
      (xs.map (fun x => x.1*x.2)).sum := by
  rw [centered_sum, h]
  grind

-- Jensen certificates can be summed across an arbitrary number of coarse
-- classes. This checks only the scalar combination, not convexity itself.
theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have hs : ∀ y ∈ xs, 0 ≤ y := by
      intro y hy
      exact h y (by simp [hy])
    have ht := ih hs
    simp only [List.sum_cons]
    grind

theorem class_gap (p a b : Rat) (hp : 0 ≤ p) (h : b ≤ a) : 0 ≤ p*(a-b) := by
  exact Rat.mul_nonneg hp (by grind)

#print axioms internal_split_balance
#print axioms binary_internal_split
#print axioms identical_slopes
#print axioms opposite_linear
#print axioms equal_quadratic
#print axioms centered_sum
#print axioms zero_mass_centering
#print axioms sum_nonneg
#print axioms class_gap
end StepInsertion1
