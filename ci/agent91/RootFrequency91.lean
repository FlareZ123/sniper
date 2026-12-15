import Std

namespace ScherbakIndependent91

/-- The factor-ratio parametrization preserves the exact reduced discriminant factors. -/
theorem factor_split_product (a b e P Q : ℚ)
    (he : e ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0) :
    (a^2 - e^2 * (a^2 * (P - Q) / (e^2 * P))) *
      (a^2 + e^2 * (P * b^2 / Q - a^2) / e^2) = a^2 * b^2 := by
  field_simp
  <;> ring

/-- The exact positive discriminant gap is the squared cross-difference. -/
theorem delta_factor_identity (a e P Q : ℚ)
    (he : e ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0) :
    (P * (a + e)^2 / Q - a^2) / e^2
      - 2 * a / e - a^2 * (P - Q) / (e^2 * P)
      = (P * (a + e) - Q * a)^2 / (e^2 * P * Q) := by
  field_simp
  <;> ring

/-- The root recovered from the quadratic is exactly Q*a/(P*(a+e)). -/
theorem root_ratio_identity (a e P Q : ℚ)
    (he : e ≠ 0) (hP : P ≠ 0) (hQ : Q ≠ 0)
    (hb : a + e ≠ 0)
    (hc : P * (a + e) - Q * a ≠ 0) :
    let r := 2 * a / e
    let ell := a^2 * (P - Q) / (e^2 * P)
    let delta := (P * (a + e) - Q * a)^2 / (e^2 * P * Q)
    (r + 2 * ell) / (r + 2 * ell + 2 * delta)
      = Q * a / (P * (a + e)) := by
  dsimp
  field_simp
  <;> ring

/-- The factor-ratio gap is strictly positive when P>Q>0 and a,e>0. -/
theorem positive_cross_difference (a e P Q : ℚ)
    (ha : 0 < a) (he : 0 < e) (hQ : 0 < Q) (hPQ : Q < P) :
    0 < P * (a + e) - Q * a := by
  have h1 : 0 < P * e := mul_pos (lt_trans hQ hPQ) he
  have h2 : 0 < (P - Q) * a := mul_pos (sub_pos.mpr hPQ) ha
  nlinarith

#print axioms factor_split_product
#print axioms delta_factor_identity
#print axioms root_ratio_identity
#print axioms positive_cross_difference

end ScherbakIndependent91
