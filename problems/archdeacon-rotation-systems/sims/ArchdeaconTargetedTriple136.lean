import Std

namespace ArchdeaconTargetedTriple136

/-- Summing the targeted type-247 inequalities and the five-point
    bounds on all un-packed pairs. -/
theorem weighted_local_aggregation
    (s p24 p27 p47 other : Nat)
    (hLocal : p24 + p27 + p47 ≤ 256 * (s*s))
    (hOther : other + 29*s ≤ 369 * (s*s)) :
    other + p24 + p27 + p47 + 29*s ≤ 625 * (s*s) := by
  omega

/-- For K = floor((29s+1)^2/4), four times K dominates (29s)^2. -/
theorem floor_K_lower (s : Nat) (hs : 1 ≤ s) :
    4 * (((29*s+1)*(29*s+1))/4) ≥ 841 * (s*s) := by
  let m := 29*s
  let k := ((m+1)*(m+1))/4
  have hm : 1 ≤ m := by dsimp [m]; omega
  have hrem : ((m+1)*(m+1)) % 4 < 4 := Nat.mod_lt _ (by decide)
  have hdiv : ((m+1)*(m+1)) % 4 + 4*k = (m+1)*(m+1) := by
    dsimp [k]
    simpa [Nat.mul_comm] using Nat.mod_add_div ((m+1)*(m+1)) 4
  have hsq : (m+1)*(m+1) = m*m + (2*m+1) := by
    calc
      (m+1)*(m+1) = m*(m+1) + 1*(m+1) := by rw [Nat.add_mul]
      _ = (m*m + m) + (m+1) := by simp [Nat.mul_add]
      _ = m*m + (2*m+1) := by omega
  have hgap : 3 ≤ 2*m+1 := by omega
  have hk : 4*k ≥ m*m := by omega
  have hmsq : m*m = 841*(s*s) := by
    dsimp [m]
    simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  rw [hmsq] at hk
  exact hk

/-- The targeted packing bound is strictly below three clone thresholds. -/
theorem profile_planar_bound (s : Nat) (hs : 1 ≤ s)
    (P : Nat) (hP : P + 29*s ≤ 625*(s*s)) :
    P ≤ 3 * (((29*s+1)*(29*s+1))/4) := by
  let t := s*s
  let k := ((29*s+1)*(29*s+1))/4
  have hP4 : 4 * P ≤ 2500*t := by omega
  have hK0 : 4*k ≥ 841*t := by
    have h := floor_K_lower s hs
    dsimp [k, t] at h ⊢
    exact h
  have hK : 2523*t ≤ 12*k := by omega
  have h : 4 * P ≤ 12*k := by omega
  have hfinal : P ≤ 3*k := by omega
  simpa [k] using hfinal

end ArchdeaconTargetedTriple136
