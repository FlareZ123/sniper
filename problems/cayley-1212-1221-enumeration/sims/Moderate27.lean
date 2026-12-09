import Std

namespace Moderate27

-- A marker-slot factor after excluding two disjoint target children
-- is at most the product of the two single-exclusion factors.
theorem two_exclusions (x a b : Nat) :
    x * (x + a + b) <= (x+a)*(x+b) := by
  have h : (x+a)*(x+b) = x*(x+a+b)+a*b := by
    simp only [Nat.mul_add, Nat.add_mul]
    have he : a*x=x*a := Nat.mul_comm _ _
    omega
  rw [h]
  omega

-- For the actual affine slot count g(s)=3s-2, excluding a child
-- of size a from a parent of size a+r weakens slots by at least a/(a+r).
theorem slot_ratio (a r : Nat) (hr : 1 <= r) :
    (3*r-2)*(a+r) <= (3*(a+r)-2)*r := by
  have h : 3*(a+r)-2 = 3*a+(3*r-2) := by omega
  rw [h, Nat.mul_add, Nat.add_mul]
  have h1 : (3*r-2)*a <= (3*r)*a := Nat.mul_le_mul_right a (Nat.sub_le _ _)
  have h2 : (3*r)*a = (3*a)*r := by
    rw [Nat.mul_assoc, Nat.mul_comm r a, <-Nat.mul_assoc]
  omega

-- Bound the squared singleton activity by the two-child product.
theorem min_square (a b : Nat) : min a b * min a b <= a*b :=
  Nat.mul_le_mul (Nat.min_le_left a b) (Nat.min_le_right a b)

-- A deepest bad-edge child can be paired with its own good side.
theorem anchor_product (a b : Nat) : (a+b)*min a b <= 2*(a*b) := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.min_eq_left h, Nat.add_mul]
    have h1 := Nat.mul_le_mul_right a h
    have h2 : b*a=a*b := Nat.mul_comm _ _
    omega
  · rw [Nat.min_eq_right h, Nat.add_mul]
    have h1 := Nat.mul_le_mul_right b h
    omega

-- Bound two selected good sides at one vertex; the endpoint
-- target sizes are a,b and the remaining size is r.
theorem two_side_product (a b r : Nat) :
    min a (b+r) * min b (a+r) <= a*b :=
  Nat.mul_le_mul (Nat.min_le_left a _) (Nat.min_le_left b _)

-- The quadratic potential charges at one node telescope.
def sqsum (xs : List Nat) : Nat := (xs.map fun a => a*a).sum
def charge (s : Nat) (xs : List Nat) : Nat := (xs.map fun a => a*(s-a)).sum

theorem charge_eq (s : Nat) (xs : List Nat) (h : ∀ a ∈ xs, a <= s) :
    charge s xs + sqsum xs = s*xs.sum := by
  induction xs with
  | nil => simp [charge, sqsum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, b <= s := by
      intro b hb
      exact h b (by simp [hb])
    have hi := ih hx
    have he : a*(s-a)+a*a=s*a := by
      rw [← Nat.mul_add, Nat.sub_add_cancel ha, Nat.mul_comm]
    simp only [charge, sqsum, List.map_cons, List.sum_cons] at hi ⊢
    rw [Nat.mul_add]
    omega

theorem charge_bound (s : Nat) (xs : List Nat) (h : ∀ a ∈ xs, a <= s)
    (hs : xs.sum <= s) : charge s xs + sqsum xs <= s*s := by
  rw [charge_eq s xs h]
  exact Nat.mul_le_mul_left s hs

-- Entropy-free product anchor for two same-node good endpoints.
theorem siblings_charge (a b r : Nat) :
    a*b <= a*((a+b+r)-a) := by
  have hh : b <= (a+b+r)-a := by omega
  exact Nat.mul_le_mul_left a hh

-- The root toll is bounded by the mass outside the largest child.
-- For any child a <= M, either a=M or a lies in the complement.
theorem extreme_small (s M a : Nat) (hM : M <= s) (_ha : a <= s)
    (h : a=M ∨ a <= s-M) : min a (s-a) <= s-M := by
  rcases h with rfl | h
  · exact Nat.min_le_right _ _
  · exact Nat.le_trans (Nat.min_le_left _ _) h

#print axioms two_exclusions
#print axioms slot_ratio
#print axioms min_square
#print axioms anchor_product
#print axioms two_side_product
#print axioms charge_eq
#print axioms charge_bound
#print axioms siblings_charge
#print axioms extreme_small

end Moderate27
