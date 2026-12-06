import Std

/-- The arithmetic of the contracted zero-component hull: every eligible
    nonzero block outside the hull supplies a cut divisible by R. -/
theorem hull_count_bound (poles cuts good hull internal massUnits : Nat)
    (hp : poles + 1 <= good) (hc : good <= cuts + hull)
    (hi : hull <= internal) (hm : hull + 1 <= massUnits) :
    poles <= cuts + min (internal - 1) (massUnits - 2) := by
  have ha : poles <= cuts + (internal - 1) := by omega
  have hb : poles <= cuts + (massUnits - 2) := by omega
  by_cases h : internal - 1 <= massUnits - 2
  · simpa [Nat.min_eq_left h] using ha
  · have h' : massUnits - 2 <= internal - 1 := by omega
    simpa [Nat.min_eq_right h'] using hb

/-- The first cyclotomic level contributes at most l-2; after clearing the
    geometric weights, a nonzero integral valuation forces at least 2(l-1)
    internal good blocks minus one. -/
theorem primitive_core_threshold (l C v : Nat) (hl : 2 <= l) (hv : 1 <= v)
    (h : v * l * (l - 1) <= (l - 2) * (l - 1) + C) :
    (l - 1) * (l * (v - 1) + 2) <= C := by
  have hv' : (v - 1) + 1 = v := by omega
  have hl' : 2 + (l - 2) = l := by omega
  have he : l * (v - 1) + 2 + (l - 2) = v * l := by
    rw [Nat.add_assoc, hl', Nat.mul_comm l (v - 1)]
    calc
      (v - 1) * l + l = ((v - 1) + 1) * l := by simp [Nat.add_mul]
      _ = v * l := by rw [hv']
  have he' : (l - 1) * (l * (v - 1) + 2) + (l - 2) * (l - 1) = v * l * (l - 1) := by
    rw [Nat.mul_comm (l-1) (l*(v-1)+2), ← Nat.add_mul, he]
  omega

theorem primitive_core_exclusion (l C v : Nat) (hl : 2 <= l) (hv : 1 <= v)
    (h : v * l * (l - 1) <= (l - 2) * (l - 1) + C) :
    2 * (l - 1) <= C := by
  have h' := primitive_core_threshold l C v hl hv h
  have h2 : 2 <= l * (v - 1) + 2 := by omega
  have h3 := Nat.mul_le_mul_left (l-1) h2
  rw [Nat.mul_comm (l-1) 2] at h3
  omega

def primePowerWeight (l : Nat) : Nat → Nat
  | 0 => 1
  | b+1 => (l-1) * l^b

theorem primePowerWeight_sum (l u : Nat) (hl : 1 <= l) :
    ((List.range (u+1)).map (primePowerWeight l)).sum = l^u := by
  induction u with
  | zero => simp [primePowerWeight]
  | succ u ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero,
      primePowerWeight, Nat.pow_succ]
    have he : 1 + (l-1) = l := by omega
    calc
      l^u + (l-1)*l^u = (1+(l-1))*l^u := by simp [Nat.add_mul]
      _ = l^u*l := by rw [he, Nat.mul_comm]

#print axioms hull_count_bound
#print axioms primitive_core_threshold
#print axioms primitive_core_exclusion
#print axioms primePowerWeight_sum
