import Mathlib

namespace N7DSingletonContact

/-- Left and right support-contact heights for a perimeter-two
    fixed-base singleton, in half-angle tangent coordinates. -/
def leftHeight (u v : ℝ) : ℝ := 2 * v * u^2 / (1 + u^2)
def rightHeight (u v : ℝ) : ℝ := 2 * u * v^2 / (1 + v^2)

/-- The opposite-excircle contact coordinate, measured from the left
    endpoint of the triangle's base. -/
def contactFromLeft (u v xL H : ℝ) : ℝ :=
  xL - H * (1 - u^2) / (2 * u) + u * (1 - u * v) / (u + v)

/-- The same coordinate computed from the right contact vertex. -/
def contactFromRight (u v xR J : ℝ) : ℝ :=
  xR + J * (1 - v^2) / (2 * v) - v * (1 - u * v) / (u + v)

/-- A perimeter-two base triangle gives a consistent opposite-excircle
    coordinate when computed from either nonbase contact vertex. -/
theorem opposite_excircle_contact_consistent
    (u v xL xR H J : ℝ)
    (hu : u ≠ 0) (hv : v ≠ 0) (huv : u + v ≠ 0)
    (hcost : xR - xL + H * (1 - u^2) / (2 * u)
      + J * (1 - v^2) / (2 * v) = 1 - u * v) :
    contactFromLeft u v xL H = contactFromRight u v xR J := by
  unfold contactFromLeft contactFromRight
  have h := hcost
  field_simp [hu, hv, huv] at h ⊢
  nlinarith [h]

/-- The two tangent lengths from the base endpoints to the
    opposite-excircle contact sum to the triangle's base length. -/
theorem opposite_excircle_contact_split
    (u v : ℝ) (huv : u + v ≠ 0) :
    u * (1 - u * v) / (u + v)
      + v * (1 - u * v) / (u + v) = 1 - u * v := by
  field_simp [huv]
  ring

/-- Product identity for the two stationary contact heights. -/
theorem stationary_height_product
    (u v : ℝ) :
    leftHeight u v * rightHeight u v
      = 4 * (u * v)^3 / ((1 + u^2) * (1 + v^2)) := by
  unfold leftHeight rightHeight
  have hu2 : 1 + u^2 ≠ 0 := by positivity
  have hv2 : 1 + v^2 ≠ 0 := by positivity
  field_simp [hu2, hv2]
  ring

/-- The stable-singleton inequality forces a strict lower bound on
    the product of the two contact heights. -/
theorem stable_height_product_lower_bound
    (u v : ℝ) (hu : 0 < u) (hv : 0 < v)
    (hstable : (1 + u^2) * (1 + v^2) < 4) :
    (u * v)^3 < leftHeight u v * rightHeight u v := by
  rw [stationary_height_product]
  have hden : 0 < (1 + u^2) * (1 + v^2) := by positivity
  have hprod : 0 < (u * v)^3 := by positivity
  rw [lt_div_iff₀ hden]
  have hm := mul_lt_mul_of_pos_left hstable hprod
  nlinarith [hm]

end N7DSingletonContact
