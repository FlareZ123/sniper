import Std

namespace PaletteQuotientAgent52

-- A matched node with same-parity endpoint degrees.  Negative incidence
-- count is dv-1, and the prescribed actual exterior parity is m+q.
theorem matched_parity (du dv c : Int)
    (hp : du % 2 = dv % 2) :
    ((c - du / 2) + (c - dv / 2)) % 2 =
      (((du + dv - 2) / 2) + dv - 1) % 2 := by
  omega

-- With a mixed matched defect, balanced signed exterior spins give gap 4.
theorem balanced_difference (du dv s : Int)
    (hm : (du - dv) % 4 = 2) (hs : s % 8 = 0) :
    (2 * (du - dv) + s) % 8 = 4 := by omega

theorem signed_count_to_spin (m t : Int) :
    2 * t - 2 * m = 2 * (t - m) := by omega

theorem bridge_offset (m b t : Int) :
    2 * (m - t) - (2 * m - b) = b - 2 * t := by omega

theorem modular_defect_exact (m t : Int) :
    (2 * t - 2 * m) % 8 = 0 ↔ (t - m) % 4 = 0 := by omega

-- Near-half bounds for any normal node of nontrivial bridgeless degree.
theorem normal_interval (d p : Int) (hd : d >= 2)
    (hp : 0 <= p ∧ p <= 1) :
    let g := p
    let f := d - (d - p) % 2
    0 <= g ∧ g <= f ∧ f <= d ∧
      g % 2 = f % 2 ∧ 2 * g <= d ∧ d <= 2 * f := by
  dsimp
  omega

-- The total number of opposite-sign edges has the parity of all
-- negative stubs, so the subdivisions do not change global feasibility.
theorem subdivision_parity (p n o : Int)
    (hp : p % 2 = 0) (hn : n % 2 = o % 2) :
    (p + n + o) % 2 = 0 := by omega

-- Doubled Lovasz slack with a one-unit offset.  In a bridgeless block
-- every odd component of the deleted complement has >=2 boundary stubs.
theorem one_unit_slack (eta e cut tau deficit : Int)
    (he : 0 <= e) (hc : 2 * tau <= cut)
    (hd : deficit <= 2) (hp : eta % 2 = 0)
    (hl : 2 * eta >= 2 * e + cut - 2 * tau - deficit) :
    0 <= eta := by omega

-- Twice the signed offset <=2 implies the remaining target is attainable
-- as an integer degree whenever the residual block degree is >=2.
theorem target_range (h d : Int) (hd : d >= 2)
    (hlo : -2 <= 2*h-d) (hhi : 2*h-d <= 2) :
    0 <= h ∧ h <= d := by omega

-- The abstract bound is sharp: a shared selected edge cannot touch a
-- degree-zero prescribed vertex and simultaneously a degree-two vertex.
theorem adjacent_zero_two (e a b : Int)
    (he : 0 <= e ∧ e <= 1) (ha : 0 <= a ∧ a <= 1)
    (hb : 0 <= b ∧ b <= 1) : ¬ (e+a=0 ∧ e+b=2) := by omega

#print axioms matched_parity
#print axioms balanced_difference
#print axioms signed_count_to_spin
#print axioms bridge_offset
#print axioms modular_defect_exact
#print axioms normal_interval
#print axioms subdivision_parity
#print axioms one_unit_slack
#print axioms target_range
#print axioms adjacent_zero_two

end PaletteQuotientAgent52
