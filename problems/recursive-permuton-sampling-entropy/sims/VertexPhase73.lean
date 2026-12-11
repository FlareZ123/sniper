import Std

namespace VertexPhase73

-- On a reference cylinder of mean density a, a child with mean density
-- b has p/q=b/a. The likelihood ratio product telescopes exactly.
def ratioProduct (a : Rat) (xs : List Rat) : Rat :=
  match xs with
  | [] => 1
  | b::bs => (b/a)*ratioProduct b bs

def lastDensity (a : Rat) (xs : List Rat) : Rat :=
  match xs with
  | [] => a
  | b::bs => lastDensity b bs

theorem likelihood_telescopes (a : Rat) (xs : List Rat)
    (ha : a != 0) (hn : forall b, b ∈ xs → b != 0) :
    a*ratioProduct a xs = lastDensity a xs := by
  induction xs generalizing a with
  | nil => simp [ratioProduct,lastDensity, Rat.mul_one]
  | cons b bs ih =>
    have hb : b != 0 := hn b (by simp)
    have ht := ih b hb (fun c hc => hn c (by simp [hc]))
    change a*((b/a)*ratioProduct b bs) = lastDensity b bs
    rw [← ht]
    grind

-- Exact child mass ratio identity, conditional on a nonzero parent
-- mean density. The real density argument uses the identical algebra.
theorem child_ratio (q a b p : Rat) (h : p*a=q*b) :
    (p-q)*a=q*(b-a) := by grind

-- Summing mandatory blocks, each contributing at least one unit of
-- weighted square energy, gives a lower bound uniform over paths.
theorem mandatory_energy (blocks : List (List Rat))
    (h : forall xs, xs ∈ blocks → 1 <= xs.sum) :
    (blocks.map List.sum).sum >= (blocks.length : Rat) := by
  induction blocks with
  | nil => simp
  | cons xs rest ih =>
    have hx := h xs (by simp)
    have hr := ih (fun ys hy => h ys (by simp [hy]))
    simp at hr ⊢
    grind

-- If each reset attempt has a conditional failure factor <= c < 1,
-- the product of those factors is at most c^number of attempts.
theorem rat_pow_nonneg (c : Rat) (hc : 0 <= c) (n : Nat) : 0 <= c^n := by
  induction n with
  | zero => simp [Rat.pow_zero]; decide
  | succ n ih => rw [Rat.pow_succ]; exact Rat.mul_nonneg ih hc

theorem failure_product (c : Rat) (xs : List Rat) (hc : 0 <= c)
    (h : forall a, a ∈ xs → 0 <= a ∧ a <= c) :
    xs.prod <= c^xs.length := by
  induction xs with
  | nil => simp
  | cons a rest ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    have hp := rat_pow_nonneg c hc rest.length
    have h1 := Rat.mul_le_mul_of_nonneg_left ht ha.1
    have h2 := Rat.mul_le_mul_of_nonneg_right ha.2 hp
    simp only [List.prod_cons, List.length_cons, Rat.pow_succ]
    grind

#print axioms likelihood_telescopes
#print axioms child_ratio
#print axioms mandatory_energy
#print axioms failure_product

end VertexPhase73
