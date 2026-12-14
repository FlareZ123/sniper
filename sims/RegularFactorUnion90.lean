import Std

namespace RegularFactorUnion90

theorem arc_length_two (L : Nat) (hL : 2 <= L) (hdiv : L ∣ 2) : L = 2 := by
  have hle : L <= 2 := Nat.le_of_dvd (by decide : 0 < 2) hdiv
  omega

theorem regular_degree_lower_bound (d x y : Nat)
    (hx : x <= d) (hy : y <= d) (hxy : 2 <= x - y ∨ 2 <= y - x) :
    2 <= d := by
  omega

theorem degree_two_endpoint_values (x y : Nat)
    (hx : x <= 2) (hy : y <= 2)
    (hxy : 2 <= x - y ∨ 2 <= y - x) :
    (x = 2 ∧ y = 0) ∨ (x = 0 ∧ y = 2) := by
  omega

/-- R_eff=delta/alpha >= 2/d, expressed without division. -/
theorem resistance_crossmultiply (d alpha delta : Nat)
    (ha : alpha <= d) (hd : 2 <= delta) :
    2 * alpha <= d * delta := by
  calc
    2 * alpha <= 2 * d := Nat.mul_le_mul_left 2 ha
    _ = d * 2 := by omega
    _ <= d * delta := Nat.mul_le_mul_left d hd

/-- A complete-graph union would force 2 alpha=(d+1) delta,
contradicting alpha<=d and delta>=2. -/
theorem complete_union_exclusion (d alpha delta : Nat)
    (ha : alpha <= d) (hd : 2 <= delta)
    (h : 2 * alpha = (d + 1) * delta) : False := by
  have hleft : 2 * alpha <= 2 * d := Nat.mul_le_mul_left 2 ha
  have hright : 2 * (d + 1) <= (d + 1) * delta := by
    calc
      2 * (d + 1) = (d + 1) * 2 := by omega
      _ <= (d + 1) * delta := Nat.mul_le_mul_left (d + 1) hd
  omega

#print axioms arc_length_two
#print axioms regular_degree_lower_bound
#print axioms degree_two_endpoint_values
#print axioms resistance_crossmultiply
#print axioms complete_union_exclusion

end RegularFactorUnion90
