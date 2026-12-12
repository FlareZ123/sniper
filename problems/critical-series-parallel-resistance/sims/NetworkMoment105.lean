import Std

namespace NetworkMoment105

-- The exact rational Cauchy inequality for an arbitrary finite cut of
-- signed currents. No positivity assumption on the currents is needed.
def squares (xs : List Rat) : Rat := (xs.map (fun x => x*x)).sum

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have h2 := Rat.mul_nonneg hn hn
    grind

theorem cut_cauchy (xs : List Rat) : xs.sum*xs.sum ≤ (xs.length : Rat)*squares xs := by
  induction xs with
  | nil => simp [squares]
  | cons x xs ih =>
    by_cases hz : xs = []
    · subst xs
      simp [squares]; grind
    · have hp : 0 < xs.length := List.length_pos_iff.mpr hz
      have hn : (0 : Rat) < (xs.length : Rat) := Rat.natCast_pos.mpr hp
      have hsum : (0 : Rat) ≤ (xs.length : Rat)*squares xs-xs.sum*xs.sum := by grind
      have hprod := Rat.mul_nonneg (show (0 : Rat) ≤ (xs.length : Rat)+1 by grind) hsum
      have hsq := sq_nonneg ((xs.length : Rat)*x-xs.sum)
      have hmul : (xs.length : Rat)*((x+xs.sum)*(x+xs.sum)) ≤
          (xs.length : Rat)*(((xs.length : Rat)+1)*(x*x+squares xs)) := by grind
      have h := Rat.le_of_mul_le_mul_left hmul hn
      simpa [List.length_cons, Rat.natCast_add, squares, Rat.natCast_ofNat] using h

-- On a high-resistance cut with total signed current one, a pointwise
-- energy lower bound z*current^2 implies the finite cut energy bound.
theorem cut_energy (xs : List Rat) (z E : Rat)
    (hz : 0 ≤ z) (hflow : xs.sum = 1) (henergy : z*squares xs ≤ E) :
    z ≤ (xs.length : Rat)*E := by
  have h := cut_cauchy xs
  rw [hflow] at h
  have h1 := Rat.mul_le_mul_of_nonneg_left h hz
  have h2 := Rat.mul_le_mul_of_nonneg_left henergy (Rat.natCast_nonneg (a := xs.length))
  grind

-- The two paths share only the unavoidable terminal-separating edges.
-- Nonnegative private path sums u,v bound the square of their minimum.
theorem private_path_moment (u v w : Rat) (hw : 0 ≤ w)
    (hu : w ≤ u) (hv : w ≤ v) : w*w ≤ u*v := by
  have hv0 : 0 ≤ v := Rat.le_trans hw hv
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hv hw)
    (Rat.mul_le_mul_of_nonneg_right hu hv0)

-- If the common bridge sum is b, then the resistance bound from the
-- two paths has a square expansion with only the private product uv.
theorem two_path_second_bound (b u v r : Rat) (_hb : 0 ≤ b) (_hu : 0 ≤ u)
    (_hv : 0 ≤ v) (hr : 0 ≤ r) (h1 : r ≤ b+u) (h2 : r ≤ b+v) :
    r*r ≤ b*b+b*(u+v)+u*v := by
  have hprod := private_path_moment (b+u) (b+v) r hr h1 h2
  grind

-- The simple path-size coefficient needed in the annealed moment proof.
theorem moment_coefficient (b u v M : Nat) (h : b+u+v ≤ M) :
    b*(b-1)+b*(u+v)+u*v ≤ M*M := by
  have h1 : b*(b-1) ≤ b*b := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
  have h3 := Nat.mul_le_mul h h
  grind

#print axioms cut_cauchy
#print axioms cut_energy
#print axioms private_path_moment
#print axioms two_path_second_bound
#print axioms moment_coefficient
end NetworkMoment105
