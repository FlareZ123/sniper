import Std

namespace MatchingCurve95

/-- The first strict parameter comparison in (5), valid for every k >= 3. -/
theorem six_mul_lt_two_quadratic (k : Nat) (hk : 3 <= k) :
    6 * (k - 1) < 2 * ((k - 1)^2 + 3) := by
  have heq : 2 * ((k - 1)^2 + 3) = 6 * (k - 1) + 2 * ((k - 2) * (k - 3) + 1) := by grind
  rw [heq]
  omega

/-- The degree comparison needed for the third margin in (5). -/
theorem k_lt_two_quadratic (k : Nat) (hk : 3 <= k) :
    k < 2 * ((k - 1)^2 + 3) := by
  have heq : 2 * ((k - 1)^2 + 3) = k + (k * (2 * k - 5) + 8) := by grind
  rw [heq]
  omega

/-- The comparison needed for the upper entropy-branch exponent. -/
theorem k_mul_k_sub_one_lt_two_quadratic (k : Nat) (hk : 3 <= k) :
    k * (k - 1) < 2 * ((k - 1)^2 + 3) := by
  have heq : 2 * ((k - 1)^2 + 3) = k * (k - 1) + (k * (k - 3) + 8) := by grind
  rw [heq]
  omega

/-- A rational epsilon satisfying all three strict margins (5).
    The explicit choice is half the positive gap in the first margin. -/
theorem exists_rational_epsilon (k : Nat) (c : Rat)
    (hk : 3 <= k)
    (hcpos : 0 < c)
    (hc : c < 1 / (2 * (((k : Rat) - 1)^2 + 3))) :
    ∃ eps : Rat, 0 < eps ∧
      (((k : Rat) - 1)^2 + 3) * (c + eps) < 1/2 ∧
      3 * (c + eps) < 1 / (2 * ((k : Rat) - 1)) ∧
      (k : Rat) * (c + eps) < 1 := by
  let j : Rat := (k : Rat) - 1
  let A : Rat := j^2 + 3
  let gap : Rat := 1 / (2 * A) - c
  let eps : Rat := gap * (1/2)
  have hj : 2 <= j := by dsimp [j]; grind
  have hjpos : 0 < j := by grind [hj]
  have hjnonneg : 0 <= j := by grind [hj]
  have hjsq : 0 <= j^2 := by
    have h := Rat.mul_nonneg hjnonneg hjnonneg
    simpa [pow_two] using h
  have hA : 0 < A := by dsimp [A]; grind [hjsq]
  have hA0 : 0 <= A := by grind [hA]
  have h3j : 3 * j <= A := by
    have hsq : 0 <= (j - 3/2)^2 := by
      rcases Rat.le_total (a := 0) (b := j - 3/2) with h | h
      · exact Rat.pow_nonneg h
      · have hneg : 0 <= 3/2 - j := by grind
        have heq : (j - 3/2)^2 = (3/2 - j)^2 := by grind
        rw [heq]
        exact Rat.pow_nonneg hneg
    have heq : A = 3*j + ((j - 3/2)^2 + 3/4) := by dsimp [A]; grind
    have hrest : 0 <= (j - 3/2)^2 + 3/4 := Rat.add_nonneg hsq (by decide)
    rw [heq]
    grind [hrest]
  have hkrel : (k : Rat) = j + 1 := by dsimp [j]; grind
  have hfactor : 0 <= 2*j - 1 := by grind [hj]
  have hprod : 0 <= j * (2*j - 1) := Rat.mul_nonneg hjnonneg hfactor
  have hkA : (k : Rat) < 2*A := by
    rw [hkrel]
    have heq : 2*A = (j+1) + (j*(2*j-1)+5) := by dsimp [A]; grind
    rw [heq]
    grind [hprod]
  have hgap : 0 < gap := by dsimp [gap, A, j]; grind [hc]
  have heps : 0 < eps := by dsimp [eps]; grind [hgap]
  have hepslt : eps < gap := by dsimp [eps]; grind [hgap]
  have hsum : c + eps < 1 / (2*A) := by dsimp [gap, eps]; grind [hc]
  have hfirst : A * (c + eps) < 1/2 := by
    have h := Rat.mul_lt_mul_of_pos_left hsum hA
    have hEq : A * (1 / (2*A)) = (1:Rat)/2 := by grind [hA]
    rw [hEq] at h
    exact h
  have hsecondBound : 3 * (1 / (2*A)) <= 1 / (2*j) := by
    apply Rat.le_of_mul_le_mul_left (c := (2*A)*(2*j))
    · have hleft : ((2*A)*(2*j))*(3*(1/(2*A))) = 6*j := by grind [hA, hjpos]
      have hright : ((2*A)*(2*j))*(1/(2*j)) = 2*A := by grind [hA, hjpos]
      rw [hleft, hright]
      have hscaled := Rat.mul_le_mul_of_nonneg_left h3j (by decide : 0 <= (2:Rat))
      grind
    · exact Rat.mul_nonneg (Rat.mul_nonneg (by decide) hA0) (Rat.mul_nonneg (by decide) (by grind [hj]))
  have hsecond : 3 * (c + eps) < 1 / (2*j) := by
    have h := Rat.mul_lt_mul_of_pos_left hsum (by decide : (0:Rat) < 3)
    exact lt_of_lt_of_le h hsecondBound
  have hthirdBound : (k : Rat) * (1 / (2*A)) < 1 := by
    apply Rat.lt_of_mul_lt_mul_left (c := 2*A)
    · have hleft : (2*A)*((k:Rat)*(1/(2*A))) = (k:Rat) := by grind [hA]
      have hright : (2*A)*1 = 2*A := by grind
      rw [hleft, hright]
      exact hkA
    · exact Rat.mul_nonneg (by decide : (0:Rat) <= 2) hA0
  have hthird : (k : Rat) * (c + eps) < 1 := by
    have hkpos : 0 < (k : Rat) := by grind [hk]
    have h := Rat.mul_lt_mul_of_pos_left hsum hkpos
    exact lt_trans h hthirdBound
  exact ⟨eps, heps, by simpa [A, j] using hfirst, by simpa [j] using hsecond, hthird⟩

/-- Arithmetic consequence of the distinguished-endpoint cap charge. -/
theorem cap_charge_combination (k m E n : Nat) (hk : 1 <= k) (hm : m <= E + n) :
    (k - 1) * m + n <= (k - 1) * E + k * n := by
  have hmul := Nat.mul_le_mul_left (k - 1) hm
  have hkrel : k = (k - 1) + 1 := by omega
  calc
    (k - 1) * m + n <= (k - 1) * (E + n) + n := Nat.add_le_add_right hmul n
    _ = (k - 1) * E + k * n := by rw [Nat.mul_add, hkrel, Nat.add_mul]; omega

#print axioms six_mul_lt_two_quadratic
#print axioms k_lt_two_quadratic
#print axioms k_mul_k_sub_one_lt_two_quadratic
#print axioms exists_rational_epsilon
#print axioms cap_charge_combination

end MatchingCurve95
