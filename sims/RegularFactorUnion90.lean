import Std

namespace RegularFactorUnion90

/-- An arc of length at least two whose first affine-interpolation value
between 2 and 0 is integral must have length exactly two. -/
theorem arc_length_two (L : Nat) (hL : 2 <= L) (hdiv : L ∣ 2) : L = 2 := by
  have hle : L <= 2 := Nat.le_of_dvd (by decide : 0 < 2) hdiv
  omega

/-- If two endpoint degrees lie in [0,d] and differ by at least two,
then a regular union of degree d has d at least two. -/
theorem regular_degree_lower_bound (d x y : Nat)
    (hx : x <= d) (hy : y <= d) (hxy : 2 <= x - y ∨ 2 <= y - x) :
    2 <= d := by
  omega

/-- In degree two, endpoint degrees separated by at least two are 0 and 2. -/
theorem degree_two_endpoint_values (x y : Nat)
    (hx : x <= 2) (hy : y <= 2)
    (hxy : 2 <= x - y ∨ 2 <= y - x) :
    (x = 2 ∧ y = 0) ∨ (x = 0 ∧ y = 2) := by
  omega

#print axioms arc_length_two
#print axioms regular_degree_lower_bound
#print axioms degree_two_endpoint_values

end RegularFactorUnion90
