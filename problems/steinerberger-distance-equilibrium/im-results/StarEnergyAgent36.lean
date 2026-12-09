import Std

namespace StarEnergyAgent36

-- A finite geometric block, starting at its largest term.
def halfSum (x : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => x + halfSum (x/2) n

theorem halfSum_le (n : Nat) (x : Rat) (hx : 0 ≤ x) : halfSum x n ≤ 2*x := by
  induction n generalizing x with
  | zero =>
    simp [halfSum]
    grind
  | succ n ih =>
    have hx2 : 0 ≤ x/2 := by grind
    have hb := ih (x/2) hx2
    simp only [halfSum]
    grind

-- Split at the crossing r=t: each side is a geometric block whose
-- largest term is at most one. Reversal of one block does not change its sum.
theorem dyadic_two_blocks (n m : Nat) (x y : Rat)
    (hx : 0 ≤ x) (hX : x ≤ 1) (hy : 0 ≤ y) (hY : y ≤ 1) :
    halfSum x n + halfSum y m ≤ 4 := by
  have h1 := halfSum_le n x hx
  have h2 := halfSum_le m y hy
  grind

-- The t error contributes at most one over t=1/2,1/4,... .
theorem dyadic_scale_sum (n : Nat) : halfSum (1/2) n ≤ 1 := by
  have h : (0 : Rat) ≤ 1/2 := by grind
  have h1 := halfSum_le n (1/2) h
  grind

-- Quadratic energy geometry: a = E(μ)-E(ν), b = Et,
-- q = squared energy distance, c = E(μ,ν-μ), D = deficit.
-- Hypotheses encode the exact polarization and variational inequality.
theorem contraction_gap (a b q c D : Rat)
    (hb : 0 < b) (hq : 0 ≤ q) (hD : 0 ≤ D)
    (ha : b ≤ a) (hqmax : q ≤ b/2)
    (hpol : 2*c = q-a) (hvar : c*c ≤ D*q) : b/8 ≤ D := by
  have hc : c ≤ -b/4 := by grind
  have hneg : 0 ≤ -c := by grind
  have hb4 : 0 ≤ b/4 := by grind
  have hbc : b/4 ≤ -c := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hbc hb4
  have h2 := Rat.mul_le_mul_of_nonneg_left hbc hneg
  have h3 := Rat.mul_le_mul_of_nonneg_left hqmax hD
  -- Products are normalized in the arithmetic solver.
  have hs : (b/4)*(b/4) ≤ c*c := by grind
  have hbD : (b/4)*(b/4) ≤ D*(b/2) := by grind
  rcases Rat.le_total (a := b/8) (b := D) with hgood | hbad
  · exact hgood
  · by_cases heq : D = b/8
    · grind
    · have hlt : D < b/8 := Rat.lt_of_le_of_ne hbad heq
      have hb2 : 0 < b/2 := by grind
      have hh := Rat.mul_lt_mul_of_pos_right hlt hb2
      grind

-- Positive-measure midpoint obstruction. 'a' is Er²/L².
theorem midpoint_obstruction (a g eta : Rat)
    (ha : 0 < a) (hη : eta ≤ a/64)
    (hlower : a/4 ≤ g) (hupper : g ≤ 8*eta) : False := by grind

-- From q <= 4D+2tM and D <= tM, the stationary cross energy
-- is controlled by |c|² <= 6 D (tM).
theorem near_stationary_sq (D u q c : Rat)
    (hD : 0 ≤ D) (hDu : D ≤ u)
    (hq : q ≤ 4*D+2*u) (hvar : c*c ≤ D*q) :
    c*c ≤ 6*D*u := by
  have hq6 : q ≤ 6*u := by grind
  have h := Rat.mul_le_mul_of_nonneg_left hq6 hD
  grind

-- Elementary quadratic lattice-convolution estimate per pair.
theorem twice_mul_le_squares (a b : Rat) : 2*a*b ≤ a*a+b*b := by
  rcases Rat.le_total (a := a) (b := b) with hab | hba
  · have h : 0 ≤ b-a := by grind
    have h2 := Rat.mul_nonneg h h
    grind
  · have h : 0 ≤ a-b := by grind
    have h2 := Rat.mul_nonneg h h
    grind

#print axioms halfSum_le
#print axioms dyadic_two_blocks
#print axioms dyadic_scale_sum
#print axioms contraction_gap
#print axioms midpoint_obstruction
#print axioms near_stationary_sq
#print axioms twice_mul_le_squares

end StarEnergyAgent36
