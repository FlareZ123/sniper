import Std

/-! Scalar certificates for the microscopic defective polynomial-block theorem.
    Analytic canonical products, Cauchy estimates, and root-count transfer are
    proved in the accompanying manuscript, not asserted here. -/
namespace MicroscopicBlock60

-- The exact first two elementary symmetric coefficients of a monic polynomial.
def pairs : List Rat → Rat
  | [] => 0
  | x :: xs => x * xs.sum + pairs xs

def squares : List Rat → Rat
  | [] => 0
  | x :: xs => x*x + squares xs

theorem square_nonnegative (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a := 0) (b := x) with hx | hx
  · exact Rat.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem squares_nonnegative (xs : List Rat) : 0 ≤ squares xs := by
  induction xs with
  | nil => simp [squares]
  | cons x xs ih => exact Rat.add_nonneg (square_nonnegative x) ih

theorem symmetric_coefficients (xs : List Rat) :
    xs.sum * xs.sum = squares xs + 2 * pairs xs := by
  induction xs with
  | nil => simp [squares, pairs]; grind
  | cons x xs ih => simp only [List.sum_cons, squares, pairs]; grind

-- Reverse heat of z^m has zero z^(m-1) coefficient and strictly positive
-- z^(m-2) coefficient for m≥2. These two coefficients cannot belong to
-- a monic polynomial all of whose roots are real (rational algebra here).
theorem centered_pair_nonpositive (xs : List Rat) (h : xs.sum = 0) :
    pairs xs ≤ 0 := by
  have h1 := symmetric_coefficients xs
  have h2 := squares_nonnegative xs
  grind

theorem reverse_heat_obstruction (xs : List Rat) (m : Nat)
    (hm : 2 ≤ m) (hcenter : xs.sum = 0)
    (hcoeff : pairs xs = (m : Rat) * ((m : Rat)-1)) : False := by
  have h0 := centered_pair_nonpositive xs hcenter
  have hm2 : (2 : Rat) ≤ (m : Rat) := Rat.natCast_le_natCast.mpr hm
  have hp : (0 : Rat) < (m : Rat) := by grind
  have hq : (0 : Rat) < (m : Rat)-1 := by grind
  have hpos := Rat.mul_pos hp hq
  grind

-- Every regularized real root contributes a weight between 0 and 1.
theorem sum_le_length (xs : List Rat) (h : ∀ x ∈ xs, x ≤ 1) :
    xs.sum ≤ (xs.length : Rat) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ 1 := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ 1 := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.sum_cons, List.length_cons]
    grind

theorem mass_endpoint_count (xs : List Rat) (d : Nat) (hd : 2 ≤ d)
    (h : ∀ x ∈ xs, x ≤ 1)
    (hmass : (d : Rat) - 3/2 ≤ xs.sum) : d-1 ≤ xs.length := by
  have hs := sum_le_length xs h
  by_cases hh : d-1 ≤ xs.length
  · exact hh
  · have hnat : xs.length + 2 ≤ d := by omega
    have hrat := Rat.natCast_le_natCast.mpr hnat
    grind

theorem origin_multiplicity_bound (d m : Nat) (hd : 2 ≤ d)
    (h : (m : Rat) ≤ (d : Rat)-3/2) : m ≤ d-2 := by
  by_cases hh : m ≤ d-2
  · exact hh
  · have hnat : d ≤ m+1 := by omega
    have hrat := Rat.natCast_le_natCast.mpr hnat
    grind

-- The strict Jensen-disk sign of a pair's logarithmic derivative.
theorem jensen_pair_numerator (x u y v : Rat)
    (hy : 0 < y) (hout : v*v < (x-u)*(x-u) + y*y) :
    0 < 2*y*((x-u)*(x-u)+y*y-v*v) := by
  have hp : 0 < 2*y := by grind
  have hq : 0 < (x-u)*(x-u)+y*y-v*v := by grind
  exact Rat.mul_pos hp hq

-- Exact scalar regularized weight identity; no assumption on tilt sign.
theorem mass_denominator (t b eta rho : Rat) :
    (t*b-rho)*(t*b-rho)+(t*eta)*(t*eta) =
      t*t*(b*b+eta*eta)-2*t*b*rho+rho*rho := by grind

end MicroscopicBlock60

#print axioms MicroscopicBlock60.square_nonnegative
#print axioms MicroscopicBlock60.squares_nonnegative
#print axioms MicroscopicBlock60.symmetric_coefficients
#print axioms MicroscopicBlock60.centered_pair_nonpositive
#print axioms MicroscopicBlock60.reverse_heat_obstruction
#print axioms MicroscopicBlock60.sum_le_length
#print axioms MicroscopicBlock60.mass_endpoint_count
#print axioms MicroscopicBlock60.origin_multiplicity_bound
#print axioms MicroscopicBlock60.jensen_pair_numerator
#print axioms MicroscopicBlock60.mass_denominator
