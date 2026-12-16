import Std

namespace NearestReview55

-- Strict discrete midpoint concavity is preserved by a pointwise minimum.
def StrictConcaveAt (u : Nat → Rat) (k : Nat) : Prop :=
  u k + u (k + 2) < 2 * u (k + 1)

def lower (u v : Nat → Rat) (k : Nat) : Rat := if u k ≤ v k then u k else v k

theorem lower_le_left (u v : Nat → Rat) (k : Nat) : lower u v k ≤ u k := by
  unfold lower
  split <;> grind

theorem lower_le_right (u v : Nat → Rat) (k : Nat) : lower u v k ≤ v k := by
  unfold lower
  split <;> grind

theorem lower_strict {u v : Nat → Rat} {k : Nat}
    (hu : StrictConcaveAt u k) (hv : StrictConcaveAt v k) :
    StrictConcaveAt (lower u v) k := by
  unfold StrictConcaveAt at *
  by_cases h : u (k+1) ≤ v (k+1)
  · have hc : lower u v (k+1) = u (k+1) := by simp [lower, h]
    rw [hc]
    have h0 := lower_le_left u v k
    have h2 := lower_le_left u v (k+2)
    grind
  · have hc : lower u v (k+1) = v (k+1) := by simp [lower, h]
    rw [hc]
    have h0 := lower_le_right u v k
    have h2 := lower_le_right u v (k+2)
    grind

-- Finite prefix and certified tail cover every midpoint, with no gap.
theorem prefix_tail {u : Nat → Rat} {J : Nat}
    (pre : ∀ k, k < J → StrictConcaveAt u k)
    (tail : ∀ k, J ≤ k → StrictConcaveAt u k) :
    ∀ k, StrictConcaveAt u k := by
  intro k
  by_cases h : k < J
  · exact pre k h
  · exact tail k (by omega)

-- A finite family of residue-class thresholds gives an entire degree tail.
theorem even_residue_tail (d M n : Nat) (hd : 0 < d)
    (hn : 2*d*M ≤ 2*n) :
    ∃ m e : Nat, M ≤ m ∧ e < d ∧ 2*n = (2*d)*m + 2*e := by
  refine ⟨n/d, n%d, ?_, Nat.mod_lt n hd, ?_⟩
  · apply (Nat.le_div_iff_mul_le hd).2
    rw [Nat.mul_comm M d]
    rw [Nat.mul_assoc] at hn
    omega
  · have h := Nat.mod_add_div n d
    rw [Nat.mul_assoc]
    omega

-- Positive gap at the central sample survives perturbation of all three samples.
theorem stable_midpoint (l c r l' c' r' delta : Rat)
    (hgap : l + r + 4*delta < 2*c)
    (hl : l' ≤ l+delta) (hr : r' ≤ r+delta)
    (hc : c-delta ≤ c') : l'+r' < 2*c' := by
  grind

#print axioms lower_strict
#print axioms prefix_tail
#print axioms even_residue_tail
#print axioms stable_midpoint
end NearestReview55
