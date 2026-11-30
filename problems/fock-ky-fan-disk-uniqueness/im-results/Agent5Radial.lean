import Std

namespace Agent5Radial

-- The integer cross-multiplied terminal-shell flux inequality.
theorem terminal_flux (gL gb gn m : Nat)
    (hLg : gL ≤ gb) (hgn : gb ≤ gn) (hm : m ≤ gL) :
    (gL - m) * gn ≤ gb * (gn - m) := by
  have hm' : m ≤ gn := Nat.le_trans hm (Nat.le_trans hLg hgn)
  have h1 : gL * gn ≤ gb * gn := Nat.mul_le_mul_right gn hLg
  have h2 : gb * m ≤ gn * m := Nat.mul_le_mul_right m hgn
  have h3 : (gL - m) * gn + m * gn = gL * gn := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hm]
  have h4 : gb * (gn - m) + gb * m = gb * gn := by
    rw [← Nat.mul_add, Nat.sub_add_cancel hm']
  rw [Nat.mul_comm m gn] at h3
  omega

-- If the partial shell contributes fewer than gL copies, the full shells
-- cannot all fit into the previous complete shell rank.
theorem full_mass_exceeds_previous (Dprev gL N m : Nat)
    (hN : N = Dprev + gL) (hm : m < gL) :
    Dprev < N - m := by omega

-- Flux cancellation for the passive comparator at a complete-shell rank.
theorem residual_cancellation (d N L gL h B : Int)
    (hsize : d * N = (L + d) * gL) :
    -(d * N) * h - (L + d) * (B - gL * h) = -(L + d) * B := by
  rw [hsize]
  simp only [Int.mul_sub, Int.neg_mul, Int.mul_assoc]
  omega

end Agent5Radial
#print axioms Agent5Radial.terminal_flux
#print axioms Agent5Radial.full_mass_exceeds_previous
#print axioms Agent5Radial.residual_cancellation
