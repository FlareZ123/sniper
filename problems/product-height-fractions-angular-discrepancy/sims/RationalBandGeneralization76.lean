import Std

namespace RationalBandGeneralization76

/-- The residue of the rational endpoint c/v at the p-th lattice slice. -/
def residue (c v p : Nat) : Nat := (c * p) % v

/-- Twice the first Euler--Maclaurin boundary coefficient, with the
integer-endpoint convention 1/2. The actual coefficient is this value
multiplied by 1/(2v). -/
def boundaryNumerator (c v p : Nat) : Int :=
  if residue c v p = 0 then (v : Int)
  else (2 * (residue c v p) : Int) - v

theorem residue_period (c v p : Nat) :
    residue c v (p + v) = residue c v p := by
  unfold residue
  have hdiv : v ∣ c * v := ⟨c, by ac_rfl⟩
  have hzero : (c * v) % v = 0 := Nat.mod_eq_zero_of_dvd hdiv
  rw [Nat.mul_add, Nat.add_mod, hzero]
  simp

theorem boundary_period (c v p : Nat) :
    boundaryNumerator c v (p + v) = boundaryNumerator c v p := by
  simp [boundaryNumerator, residue_period]

theorem residue_depends_only_on_c_mod_v (c c' v p : Nat)
    (h : c % v = c' % v) :
    residue c v p = residue c' v p := by
  simp [residue, Nat.mul_mod, h]

theorem boundary_depends_only_on_c_mod_v (c c' v p : Nat)
    (h : c % v = c' % v) :
    boundaryNumerator c v p = boundaryNumerator c' v p := by
  simp [boundaryNumerator, residue_depends_only_on_c_mod_v c c' v p h]

theorem boundary_bounds (c v p : Nat) (hv : 0 < v) :
    -(v : Int) ≤ boundaryNumerator c v p ∧
      boundaryNumerator c v p ≤ (v : Int) := by
  unfold boundaryNumerator residue
  have hr : (c * p) % v < v := Nat.mod_lt _ hv
  split <;> omega

theorem boundary_integer_endpoint (c v p : Nat)
    (h : residue c v p = 0) :
    boundaryNumerator c v p = (v : Int) := by
  simp [boundaryNumerator, h]

theorem boundary_noninteger_endpoint (c v p : Nat)
    (h : residue c v p ≠ 0) :
    boundaryNumerator c v p =
      (2 * (residue c v p) : Int) - v := by
  simp [boundaryNumerator, h]

theorem boundary_integer_scale (c p : Nat) :
    boundaryNumerator c 1 p = 1 := by
  simp [boundaryNumerator, residue]

theorem boundary_half_integer_even_p (c p : Nat)
    (hc : c % 2 = 1) (hp : p % 2 = 0) :
    boundaryNumerator c 2 p = 2 := by
  have hr : residue c 2 p = 0 := by
    simp [residue, Nat.mul_mod, hc, hp]
  simp [boundaryNumerator, hr]

theorem boundary_half_integer_odd_p (c p : Nat)
    (hc : c % 2 = 1) (hp : p % 2 = 1) :
    boundaryNumerator c 2 p = 0 := by
  have hr : residue c 2 p = 1 := by
    simp [residue, Nat.mul_mod, hc, hp]
  simp [boundaryNumerator, hr]

theorem three_halves_power_inequality :
    27^4 * 8 < 3^3 * 20^4 := by
  decide

theorem three_halves_threshold (k : Nat) (hk : 40 ≤ k) :
    32000 < 21 * k * k := by
  have hsq : 40 * 40 ≤ k * k := Nat.mul_le_mul hk hk
  have hmul : 21 * (40 * 40) ≤ 21 * (k * k) := Nat.mul_le_mul_left 21 hsq
  have hnum : 32000 < 21 * (40 * 40) := by decide
  exact lt_of_lt_of_le hnum hmul

#print axioms residue_period
#print axioms boundary_period
#print axioms residue_depends_only_on_c_mod_v
#print axioms boundary_depends_only_on_c_mod_v
#print axioms boundary_bounds
#print axioms boundary_integer_endpoint
#print axioms boundary_noninteger_endpoint
#print axioms boundary_integer_scale
#print axioms boundary_half_integer_even_p
#print axioms boundary_half_integer_odd_p
#print axioms three_halves_power_inequality
#print axioms three_halves_threshold

end RationalBandGeneralization76
