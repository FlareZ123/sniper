import Std
namespace CRTStability99

-- A difference between counts in two degree-k products is at most k.
theorem factor_difference (a b k : Int) (ha : 0 ≤ a ∧ a ≤ k)
    (hb : 0 ≤ b ∧ b ≤ k) : -k ≤ a-b ∧ a-b ≤ k := by omega

-- The CRT residue t_i-t_j is strictly between 0 and half the modulus.
-- Any representative has absolute value at least that residue.
theorem short_representative (N z t q : Int) (hN : 0 < N)
    (hz : 0 < z ∧ 2*z < N) (h : t = z+q*N) : z ≤ t ∨ t ≤ -z := by
  by_cases hq : 0 ≤ q
  · have hm := Int.mul_nonneg hq (Int.le_of_lt hN)
    omega
  · have hq' : q ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hq' (Int.le_of_lt hN)
    simp at hm
    omega

theorem no_adjacent_short_products (N z t q k : Int) (hN : 0 < N)
    (hz : 0 < z ∧ 2*z < N) (h : t = z+q*N)
    (hk : k < z) (ht : -k ≤ t ∧ t ≤ k) : False := by
  rcases short_representative N z t q hN hz h with h₁ | h₂ <;> omega

-- Rational inequalities are cleared using the common positive denominator.
-- With M≥2, scaled fractions i/L(1−1/(iM+1)) differ by at least 1/(2L).
-- Here ai=i/(iM+1), aj=j/(jM+1), represented on a common denominator d.
theorem spaced_fraction (i j ai aj d : Int) (hd : 0 < d)
    (hij : j+1 ≤ i) (hai : 0 ≤ ai ∧ 2*ai ≤ d) (haj : 0 ≤ aj) :
    d ≤ 2*((i-j)*d - ai + aj) := by
  have hm := Int.mul_le_mul_of_nonneg_right (show 1 ≤ i-j by omega) (Int.le_of_lt hd)
  simp at hm
  omega

-- The eventual witness counts must dominate the negative parts of every
-- signed relation. This pointwise inequality is exactly nonnegativity after
-- adding the relation; the sum condition preserves the power.
theorem shifted_count_nonnegative (b z T : Int) (hb : T ≤ b) (hz : -T ≤ z) :
    0 ≤ b+z := by omega

theorem sum_map_int_add (xs : List (Int × Int)) :
    (xs.map (fun p => p.1+p.2)).sum = (xs.map Prod.fst).sum + (xs.map Prod.snd).sum := by
  induction xs with
  | nil => rfl
  | cons p xs ih => simp [ih]; omega

theorem shifted_power (xs : List (Int × Int)) (hz : (xs.map Prod.snd).sum = 0) :
    (xs.map (fun p => p.1+p.2)).sum = (xs.map Prod.fst).sum := by
  rw [sum_map_int_add, hz, Int.add_zero]

-- If the witness uses degree D*k−1, every variable augmentation has
-- degree D*k. A representation containing any positive slack is impossible.
theorem no_slack_at_minimum (D k slack degree : Nat) (heq : degree = D*k)
    (hrep : degree = D*k+slack) : slack = 0 := by omega

-- No early value meets the eventual affine line; hence onset cannot precede
-- the first permitted residue length (abstract arithmetic statement).
theorem onset_lower (v : Nat → Int) (D N S : Nat)
    (hS : 0 < S) (hline : ∀ k ≥ S, v k = (D*k : Nat)-1)
    (hearly : ∀ k, 0 < k → k < N → v k ≠ (D*k : Nat)-1) : N ≤ S := by
  by_cases h : N ≤ S
  · exact h
  · exact False.elim (hearly S hS (by omega) (hline S (by omega)))

#print axioms factor_difference
#print axioms short_representative
#print axioms no_adjacent_short_products
#print axioms spaced_fraction
#print axioms shifted_count_nonnegative
#print axioms shifted_power
#print axioms no_slack_at_minimum
#print axioms onset_lower
end CRTStability99
