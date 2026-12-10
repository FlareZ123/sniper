import Std

namespace RadixGap105

/-- The gap at one radix digit persists after a signed correction and
    two units of normalized tail error. -/
theorem digit_gap (R B d m e : Rat) (hB : 0 < B)
    (hd0 : 0 <= d) (hd1 : d <= R - 4*B - 4)
    (hm0 : -B <= m) (hm1 : m <= B)
    (he0 : -2 <= e) (he1 : e <= 2) :
    0 < (R - 2*B - 2) - d - m + e /\
      (R - 2*B - 2) - d - m + e < R := by
  constructor <;> grind


/-- No integer multiple of a positive radix lies strictly between 0 and R. -/
theorem no_lattice_point (R : Rat) (z : Int) (hR : 0 < R) :
    ¬ (0 < (z : Rat)*R /\ (z : Rat)*R < R) := by
  intro h
  by_cases hz : z <= 0
  · have hz' : (z : Rat) <= 0 := by exact_mod_cast hz
    have hh := Rat.mul_le_mul_of_nonneg_right hz' (by grind : 0 <= R)
    grind
  · have hz' : 1 <= (z : Rat) := by
      have hzi : (1 : Int) <= z := by omega
      exact_mod_cast hzi
    have hh := Rat.mul_le_mul_of_nonneg_right hz' (by grind : 0 <= R)
    grind

/-- Exact exclusion criterion with the earlier digits represented by an
    arbitrary integer lattice coefficient. -/
theorem forbidden_radix (R B d m e : Rat) (z : Int)
    (hR : 0 < R) (hB : 0 < B)
    (hd0 : 0 <= d) (hd1 : d <= R - 4*B - 4)
    (hm0 : -B <= m) (hm1 : m <= B)
    (he0 : -2 <= e) (he1 : e <= 2) :
    (R - 2*B - 2) - d - m + e ≠ (z : Rat)*R := by
  intro h
  have hg := digit_gap R B d m e hB hd0 hd1 hm0 hm1 he0 he1
  rw [h] at hg
  exact no_lattice_point R z hR hg

/-- Full digit maximum times scale is the successive scale difference. -/
theorem telescoping_digit (R a prev : Rat) (h : R*a = prev) :
    (R-1)*a = prev-a := by grind

/-- Lower bound for a finite retained fraction product. -/
def retained : List Rat → Rat
  | [] => 1
  | x :: xs => (1-x)*retained xs

theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 <= x) :
    0 <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem product_lower (xs : List Rat) (h : ∀ x ∈ xs, 0 <= x /\ x <= 1) :
    1 - xs.sum <= retained xs := by
  induction xs with
  | nil => simp [retained]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 <= y /\ y <= 1 := fun y hy => h y (by simp [hy])
    have hi := ih ht
    have hsum := sum_nonneg xs (fun y hy => (ht y hy).1)
    have hh := Rat.mul_le_mul_of_nonneg_left hi (by grind : 0 <= 1-x)
    have hh2 := Rat.mul_nonneg hx.1 hsum
    simp only [retained, List.sum_cons]
    grind

#print axioms digit_gap
#print axioms no_lattice_point
#print axioms forbidden_radix
#print axioms telescoping_digit
#print axioms product_lower

end RadixGap105
