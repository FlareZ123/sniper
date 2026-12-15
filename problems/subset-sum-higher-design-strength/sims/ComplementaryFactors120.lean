import Lean

namespace ComplementaryFactors120

theorem q2_dvd_square_residue
    {q2 r ell eta j : Int}
    (hM : q2 ∣ 8 * r - ell - 2 * eta * j)
    (hC : q2 ∣ eta ^ 2 * j - r ^ 2) :
    q2 ∣ (ell + 2 * eta * j) ^ 2 - 64 * eta ^ 2 * j := by
  rcases hM with ⟨m, hm⟩
  rcases hC with ⟨c, hc⟩
  refine ⟨-64 * c - m ^ 2 - 2 * m * (ell + 2 * eta * j), ?_⟩
  rw [hm, hc]
  ring

theorem q2_dvd_resultant
    {q2 r ell eta j : Int}
    (hM : q2 ∣ 8 * r - ell - 2 * eta * j)
    (hC : q2 ∣ eta ^ 2 * j - r ^ 2) :
    q2 ∣ 4 * eta ^ 2 * j * (16 - j) - 4 * ell * eta * j - ell ^ 2 := by
  rcases hM with ⟨m, hm⟩
  rcases hC with ⟨c, hc⟩
  refine ⟨64 * c + m ^ 2 + 2 * m * (ell + 2 * eta * j), ?_⟩
  rw [hm, hc]
  ring

theorem q1_dvd_square_residue
    {q1 r ell eta : Int}
    (hA : q1 ∣ (4 * r - ell) * eta - 2 * r ^ 2) :
    q1 ∣ (2 * r - 2 * eta) ^ 2 - 2 * eta * (2 * eta - ell) := by
  rcases hA with ⟨a, ha⟩
  refine ⟨-2 * a, ?_⟩
  rw [ha]
  ring

theorem q_dvd_complementary_product
    {q q1 q2 r ell eta j : Int}
    (hQ : q = q1 * q2)
    (hA : q1 ∣ (4 * r - ell) * eta - 2 * r ^ 2)
    (hM : q2 ∣ 8 * r - ell - 2 * eta * j)
    (hC : q2 ∣ eta ^ 2 * j - r ^ 2) :
    q ∣ ((4 * r - ell) * eta - 2 * r ^ 2) *
      (4 * eta ^ 2 * j * (16 - j) - 4 * ell * eta * j - ell ^ 2) := by
  rcases hA with ⟨a, ha⟩
  rcases q2_dvd_resultant hM hC with ⟨b, hb⟩
  refine ⟨a * b, ?_⟩
  rw [hQ, ha, hb]
  ring

end ComplementaryFactors120
