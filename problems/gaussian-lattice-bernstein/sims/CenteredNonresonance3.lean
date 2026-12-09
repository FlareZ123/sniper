import Std

namespace CenteredNonresonance3

abbrev Atoms := List (Rat × Rat)
abbrev Poly := List (Nat × Rat)

def moment (xs : Atoms) (j : Nat) : Rat :=
  (xs.map fun x => x.1 * x.2 ^ j).sum

def peval (p : Poly) (z : Rat) : Rat :=
  (p.map fun q => q.2 * z ^ q.1).sum

def weighted (xs : Atoms) (f : Rat → Rat) : Rat :=
  (xs.map fun x => x.1 * f x.2).sum

theorem weighted_append (xs ys : Atoms) (f : Rat → Rat) :
    weighted (xs ++ ys) f = weighted xs f + weighted ys f := by
  simp [weighted, List.map_append, List.sum_append]

theorem weighted_add (xs : Atoms) (f g : Rat → Rat) :
    weighted xs (fun x => f x + g x) = weighted xs f + weighted xs g := by
  induction xs with
  | nil => simp [weighted, Rat.add_zero]
  | cons x xs ih =>
    simp only [weighted, List.map_cons, List.sum_cons] at *
    rw [ih, Rat.mul_add]
    grind

theorem weighted_scale (xs : Atoms) (f : Rat → Rat) (b : Rat) :
    weighted xs (fun x => b * f x) = b * weighted xs f := by
  induction xs with
  | nil => simp [weighted, Rat.mul_zero]
  | cons x xs ih =>
    simp only [weighted, List.map_cons, List.sum_cons] at *
    rw [ih, Rat.mul_add]
    grind

theorem weighted_neg (xs : Atoms) (f : Rat → Rat) :
    weighted xs (fun x => -f x) = -weighted xs f := by
  induction xs with
  | nil => simp [weighted, Rat.neg_zero]
  | cons x xs ih =>
    simp only [weighted, List.map_cons, List.sum_cons] at *
    rw [ih, Rat.mul_neg]
    grind

theorem weighted_sub (xs : Atoms) (f g : Rat → Rat) :
    weighted xs (fun x => f x - g x) = weighted xs f - weighted xs g := by
  simp only [Rat.sub_eq_add_neg, weighted_add, weighted_neg]

theorem weighted_zero (xs : Atoms) : weighted xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change x.1 * 0 + weighted xs (fun _ => 0) = 0
    rw [ih, Rat.mul_zero, Rat.add_zero]

theorem polynomial_cancel (xs : Atoms) (ps : Poly)
    (h : ∀ q ∈ ps, moment xs q.1 = 0) :
    weighted xs (peval ps) = 0 := by
  induction ps with
  | nil =>
    exact weighted_zero xs
  | cons q qs ih =>
    have hq : moment xs q.1 = 0 := h q (by simp)
    have ht : ∀ r ∈ qs, moment xs r.1 = 0 := fun r hr => h r (by simp [hr])
    have step : peval (q :: qs) = fun z => q.2 * z ^ q.1 + peval qs z := by
      funext z
      rfl
    rw [step, weighted_add, weighted_scale, ih ht]
    change q.2 * moment xs q.1 + 0 = 0
    simp [hq, Rat.mul_zero, Rat.add_zero]

theorem split_remainder (near far : Atoms) (p : Poly) (f : Rat → Rat)
    (h : ∀ q ∈ p, moment (near ++ far) q.1 = 0) :
    weighted (near ++ far) f =
      weighted near (fun x => f x - peval p x) +
      weighted far (fun x => f x - peval p x) := by
  rw [← weighted_append, weighted_sub, polynomial_cancel _ _ h]
  simp [Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero]

-- A finite translation filter on a pure exponential with rational multiplier r.
-- If one root equals r, the product filter vanishes, regardless of filter order.
def factorFilter (roots : List Rat) (r : Rat) : Rat :=
  (roots.map fun q => 1 - q * r).prod

theorem filter_zero_of_mem (roots : List Rat) (r q : Rat)
    (hq : q ∈ roots) (hqr : q * r = 1) : factorFilter roots r = 0 := by
  induction roots with
  | nil => simp at hq
  | cons a xs ih =>
    simp only [List.mem_cons] at hq
    simp only [factorFilter, List.map_cons, List.prod_cons] at *
    cases hq with
    | inl ha => rw [← ha, hqr, Rat.sub_self, Rat.zero_mul]
    | inr ht => rw [ih ht, Rat.mul_zero]

#print axioms weighted_add
#print axioms weighted_scale
#print axioms polynomial_cancel
#print axioms split_remainder
#print axioms filter_zero_of_mem

end CenteredNonresonance3
