import Std

/-!
# Exact integer obstruction for a quartic sum-of-squares family

This file formalizes the unrestricted finite-list arithmetic obstruction used
for the family

  f_N(x) = (x^2 - ((N+2)^2-1))^2 + x + N+2.

Reducing an alleged integral polynomial sum of squares modulo the monic
polynomial x^2-D gives pairs (u_i,v_i) and the two identities

  sum_i (u_i^2 + D*v_i^2) = N*(N+2),
  sum_i 2*u_i*v_i = N.

`quartic_pair_obstruction` proves that these identities cannot hold for any
positive integer N and any finite list of integer pairs. There is no bound
on the number of summands. The polynomial quotient reduction and positivity
over the real numbers are mathematical arguments outside the scope of this
Std-only file; this file does not claim to formalize those bridges.

The final theorem `sharp_scalar_lower_bound` records the arithmetic last step
of the stronger least-multiplier argument for the parameter-m family.
-/

namespace IntegralSosObstruction130

/-- The constant coefficient of a sum of squares in Z[t]/(t^2-D). -/
def energy (D : Int) : List (Int × Int) → Int
  | [] => 0
  | (u, v) :: xs => u * u + D * (v * v) + energy D xs

/-- The linear coefficient of the same sum of squares. -/
def mixed : List (Int × Int) → Int
  | [] => 0
  | (u, v) :: xs => 2 * (u * v) + mixed xs

theorem square_nonnegative (z : Int) : 0 ≤ z * z := by
  by_cases hz : 0 ≤ z
  · exact Int.mul_nonneg hz hz
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem square_positive_of_nonzero (z : Int) (hz : z ≠ 0) :
    0 < z * z := by
  by_cases hp : 0 < z
  · exact Int.mul_pos hp hp
  · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)

theorem square_at_least_one (z : Int) (hz : z ≠ 0) : 1 ≤ z * z := by
  have h := square_positive_of_nonzero z hz
  omega

theorem energy_nonnegative (D : Int) (hD : 0 ≤ D)
    (xs : List (Int × Int)) : 0 ≤ energy D xs := by
  induction xs with
  | nil => simp [energy]
  | cons x xs ih =>
    rcases x with ⟨u, v⟩
    have hu := square_nonnegative u
    have hv := Int.mul_nonneg hD (square_nonnegative v)
    change 0 ≤ u * u + D * (v * v) + energy D xs
    omega

/-- Below the cost D of any nonzero v-coordinate, the mixed sum must vanish. -/
theorem mixed_zero_of_energy_lt (D : Int) (hD : 0 ≤ D)
    (xs : List (Int × Int)) : energy D xs < D → mixed xs = 0 := by
  induction xs with
  | nil =>
    intro _
    simp [mixed]
  | cons x xs ih =>
    rcases x with ⟨u, v⟩
    intro htotal
    change u * u + D * (v * v) + energy D xs < D at htotal
    have hu := square_nonnegative u
    have htail0 := energy_nonnegative D hD xs
    have hv0 := Int.mul_nonneg hD (square_nonnegative v)
    have hv : v = 0 := by
      by_cases heq : v = 0
      · exact heq
      · have hv1 := square_at_least_one v heq
        have hcost : D ≤ D * (v * v) := by
          have hmul := Int.mul_le_mul_of_nonneg_left hv1 hD
          simpa using hmul
        omega
    have htail : energy D xs < D := by omega
    have hmix : mixed xs = 0 := ih htail
    simp [mixed, hv, hmix]

/-- Generic exact integer obstruction, with an arbitrary finite sum. -/
theorem integral_pair_obstruction (D N C : Int)
    (hD : 0 ≤ D) (hN : 0 < N) (hC : C < D)
    (xs : List (Int × Int))
    (henergy : energy D xs = C) (hmixed : mixed xs = N) : False := by
  have hlt : energy D xs < D := by omega
  have hzero := mixed_zero_of_energy_lt D hD xs hlt
  omega

theorem quartic_budget_lt_radicand (N : Int) (hN : 0 < N) :
    N * (N + 2) < (N + 2) * (N + 2) - 1 := by
  simp only [Int.add_mul, Int.mul_add]
  omega

theorem quartic_radicand_nonnegative (N : Int) (hN : 0 < N) :
    0 ≤ (N + 2) * (N + 2) - 1 := by
  have hbudget : 0 ≤ N * (N + 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have hgap := quartic_budget_lt_radicand N hN
  omega

/-- No positive integer N admits the coefficient pair identities for f_N. -/
theorem quartic_pair_obstruction (N : Int) (hN : 0 < N)
    (xs : List (Int × Int))
    (henergy : energy ((N + 2) * (N + 2) - 1) xs = N * (N + 2))
    (hmixed : mixed xs = N) : False := by
  exact integral_pair_obstruction
    ((N + 2) * (N + 2) - 1) N (N * (N + 2))
    (quartic_radicand_nonnegative N hN) hN
    (quartic_budget_lt_radicand N hN) xs henergy hmixed

/-- The same theorem with the natural-number multiplier convention. -/
theorem quartic_pair_obstruction_nat (N : Nat) (hN : 1 ≤ N)
    (xs : List (Int × Int))
    (henergy : energy (((N : Int) + 2) * ((N : Int) + 2) - 1) xs =
      (N : Int) * ((N : Int) + 2))
    (hmixed : mixed xs = (N : Int)) : False := by
  exact quartic_pair_obstruction (N : Int) (by omega) xs henergy hmixed

/-- Arithmetic last step of the exact lower bound 4m-2.

In its application, S is the positive even sum of squared linear
coefficients, Z is a nonzero integer vector's squared norm, and 2t=N
comes from the odd-coefficient parity condition for an integral SOS.
-/
theorem sharp_scalar_lower_bound (m N S Z t : Int)
    (hm : 2 ≤ m) (hS : 2 ≤ S) (hZ : 1 ≤ Z)
    (hidentity : N = 2 * (m - 1) * S + Z)
    (heven : N = 2 * t) : 4 * m - 2 ≤ N := by
  have hcoef : 0 ≤ 2 * (m - 1) := by omega
  have hprod := Int.mul_le_mul_of_nonneg_left hS hcoef
  omega

end IntegralSosObstruction130

#print axioms IntegralSosObstruction130.square_nonnegative
#print axioms IntegralSosObstruction130.square_positive_of_nonzero
#print axioms IntegralSosObstruction130.square_at_least_one
#print axioms IntegralSosObstruction130.energy_nonnegative
#print axioms IntegralSosObstruction130.mixed_zero_of_energy_lt
#print axioms IntegralSosObstruction130.integral_pair_obstruction
#print axioms IntegralSosObstruction130.quartic_budget_lt_radicand
#print axioms IntegralSosObstruction130.quartic_radicand_nonnegative
#print axioms IntegralSosObstruction130.quartic_pair_obstruction
#print axioms IntegralSosObstruction130.quartic_pair_obstruction_nat
#print axioms IntegralSosObstruction130.sharp_scalar_lower_bound
