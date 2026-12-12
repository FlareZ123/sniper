import Std

namespace Agent4RealMoment

/-- Finite power bound, rational version of the ordered-field inequality. -/
theorem pow_mono_nonneg (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (k : Nat) : a^k ≤ b^k := by
  have hb : 0 ≤ b := Rat.le_trans ha hab
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Rat.pow_succ, Rat.pow_succ]
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right ih ha)
      (Rat.mul_le_mul_of_nonneg_left hab (Rat.pow_nonneg hb))

/-- A small node contributes no more than its mass times the threshold power. -/
theorem small_node (m x t : Rat) (hm : 0 ≤ m) (hx : 0 ≤ x) (hxt : x ≤ t) (k : Nat) :
    m*x^(k+1) ≤ t^k * (m*x) := by
  rw [Rat.pow_succ, ← Rat.mul_assoc, Rat.mul_comm m (x^k), Rat.mul_assoc]
  exact Rat.mul_le_mul_of_nonneg_right (pow_mono_nonneg x t hx hxt k) (Rat.mul_nonneg hm hx)

/-- Bound the sum of all discarded moments by total discarded mass. -/
theorem discarded_bound (xs : List (Rat × Rat)) (t : Rat)
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ 0 ≤ a.2 ∧ a.2 ≤ t) (k : Nat) :
    (xs.map (fun a => a.1 * a.2^(k+1))).sum ≤
      t^k * (xs.map (fun a => a.1*a.2)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have htail : ∀ a ∈ xs, 0 ≤ a.1 ∧ 0 ≤ a.2 ∧ a.2 ≤ t := by
      intro b hb
      exact h b (by simp [hb])
    simp only [List.map_cons, List.sum_cons, Rat.mul_add]
    have h1 := small_node a.1 a.2 t ha.1 ha.2.1 ha.2.2 k
    have h2 := ih htail
    exact Rat.le_trans (Rat.add_le_add_right.mpr h1) (Rat.add_le_add_left.mpr h2)

/-- If a group has multiplicity above the cutoff and bounded mass, then its
    node is below the corresponding threshold. Written without division. -/
theorem high_mult_small (m M x t : Rat) (hm : M ≤ m) (hx : 0 ≤ x)
    (hM : 0 < M) (h : m*x ≤ M*t) : x ≤ t := by
  have h1 : M*x ≤ M*t := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hm hx) h
  by_cases hn : x ≤ t
  · exact hn
  · have hlt : t < x := by grind
    have h2 := Rat.mul_lt_mul_of_pos_left hlt hM
    grind

/-- Numerator identity behind strict monotonicity of the three-moment ratio.
    No calculus is asserted here. -/
theorem ratio_derivative_numerator (m t : Rat) :
    6*t*(m+t^3) - 6*t^2*(m+t^2) = 6*m*t*(1-t) := by
  grind

/-- Endpoint ratio at a unit-sized small node, after cross multiplication. -/
theorem ratio_endpoint (m : Rat) : (m+1)^3 = (m+1)*(m+1)^2 := by grind

#print axioms pow_mono_nonneg
#print axioms small_node
#print axioms discarded_bound
#print axioms high_mult_small
#print axioms ratio_derivative_numerator
#print axioms ratio_endpoint
end Agent4RealMoment
