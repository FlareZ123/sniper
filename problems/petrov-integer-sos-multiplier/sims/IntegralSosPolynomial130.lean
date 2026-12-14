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
on the number of summands. The second section proves the polynomial-to-pair bridge for genuine integer
coefficient lists of arbitrary length. Strict positivity over the real
numbers remains a mathematical argument outside this Std-only file.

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

namespace IntegralSosObstruction130

/-!
## Integer polynomial coefficients and the quotient map

Coefficients are stored in ascending degree order. `CoeffEq` is equality of
every coefficient with zero padding, so trailing zeroes do not matter.
`polyMul` is ordinary Cauchy multiplication, implemented by the identity
  (a + x*p)*q = a*q + x*(p*q).
No degree bound is imposed on the alleged square summands.
-/

abbrev Coeffs := List Int

def coefficient : Coeffs → Nat → Int
  | [], _ => 0
  | a :: _, 0 => a
  | _ :: p, n + 1 => coefficient p n

def CoeffEq (p q : Coeffs) : Prop :=
  ∀ n : Nat, coefficient p n = coefficient q n

def polyAdd : Coeffs → Coeffs → Coeffs
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: polyAdd p q

def polyScale (a : Int) : Coeffs → Coeffs
  | [] => []
  | b :: p => (a * b) :: polyScale a p

def polyMul : Coeffs → Coeffs → Coeffs
  | [], _ => []
  | a :: p, q => polyAdd (polyScale a q) (0 :: polyMul p q)

def polySos : List Coeffs → Coeffs
  | [] => []
  | p :: ps => polyAdd (polyMul p p) (polySos ps)

def pairAdd (p q : Int × Int) : Int × Int :=
  (p.1 + q.1, p.2 + q.2)

def pairScale (a : Int) (p : Int × Int) : Int × Int :=
  (a * p.1, a * p.2)

def pairShift (D : Int) (p : Int × Int) : Int × Int :=
  (D * p.2, p.1)

def pairMul (D : Int) (p q : Int × Int) : Int × Int :=
  (p.1 * q.1 + D * (p.2 * q.2), p.1 * q.2 + p.2 * q.1)

/-- Horner evaluation at the class of x in Z[x]/(x^2-D). -/
def remainderPair (D : Int) : Coeffs → Int × Int
  | [] => (0, 0)
  | a :: p =>
    let r := remainderPair D p
    (a + D * r.2, r.1)

theorem remainder_zero_of_coefficients_zero (D : Int) (p : Coeffs) :
    (∀ n, coefficient p n = 0) → remainderPair D p = (0, 0) := by
  induction p with
  | nil =>
    intro _
    rfl
  | cons a p ih =>
    intro hz
    have ha : a = 0 := hz 0
    have hp : ∀ n, coefficient p n = 0 := fun n => hz (n + 1)
    have hr := ih hp
    simp [remainderPair, ha, hr]

/-- Coefficientwise equal polynomials have the same quadratic remainder. -/
theorem remainder_congr (D : Int) (p q : Coeffs) :
    CoeffEq p q → remainderPair D p = remainderPair D q := by
  induction p generalizing q with
  | nil =>
    intro h
    symm
    apply remainder_zero_of_coefficients_zero
    intro n
    exact (h n).symm
  | cons a p ih =>
    intro h
    cases q with
    | nil =>
      apply remainder_zero_of_coefficients_zero
      intro n
      exact h n
    | cons b q =>
      have hab : a = b := h 0
      have ht : CoeffEq p q := fun n => h (n + 1)
      have hr := ih q ht
      simp [remainderPair, hab, hr]

theorem remainder_add (D : Int) (p q : Coeffs) :
    remainderPair D (polyAdd p q) =
      pairAdd (remainderPair D p) (remainderPair D q) := by
  induction p generalizing q with
  | nil => simp [polyAdd, remainderPair, pairAdd]
  | cons a p ih =>
    cases q with
    | nil => simp [polyAdd, remainderPair, pairAdd]
    | cons b q =>
      apply Prod.ext <;>
        simp only [polyAdd, remainderPair, ih, pairAdd, Int.mul_add] <;>
        omega

theorem remainder_scale (D a : Int) (p : Coeffs) :
    remainderPair D (polyScale a p) = pairScale a (remainderPair D p) := by
  induction p with
  | nil => simp [polyScale, remainderPair, pairScale]
  | cons b p ih =>
    simp [polyScale, remainderPair, ih, pairScale,
      Int.mul_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem pair_mul_horner (D a : Int) (p q : Int × Int) :
    pairMul D (a + D * p.2, p.1) q =
      pairAdd (pairScale a q) (pairShift D (pairMul D p q)) := by
  apply Prod.ext <;>
    simp [pairMul, pairAdd, pairScale, pairShift,
      Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm,
      Int.mul_left_comm, Int.add_assoc, Int.add_comm, Int.add_left_comm]

/-- The quadratic remainder map respects actual polynomial multiplication. -/
theorem remainder_mul (D : Int) (p q : Coeffs) :
    remainderPair D (polyMul p q) =
      pairMul D (remainderPair D p) (remainderPair D q) := by
  induction p with
  | nil => simp [polyMul, remainderPair, pairMul]
  | cons a p ih =>
    calc
      remainderPair D (polyMul (a :: p) q) =
          pairAdd (pairScale a (remainderPair D q))
            (pairShift D (pairMul D (remainderPair D p) (remainderPair D q))) := by
        simp [polyMul, remainder_add, remainder_scale, remainderPair, ih, pairShift]
      _ = pairMul D (remainderPair D (a :: p)) (remainderPair D q) := by
        simpa only [remainderPair] using
          (pair_mul_horner D a (remainderPair D p) (remainderPair D q)).symm

/-- Constant and linear coefficients of the image of any finite SOS. -/
theorem remainder_sos (D : Int) (ps : List Coeffs) :
    remainderPair D (polySos ps) =
      (energy D (ps.map (remainderPair D)), mixed (ps.map (remainderPair D))) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    cases hp : remainderPair D p with
    | mk u v =>
      simp [polySos, remainder_add, remainder_mul, ih, List.map,
        energy, mixed, pairAdd, pairMul, hp, Int.mul_comm, Int.two_mul] <;> omega

/-- Coefficients of (x^2-D)^2+x+m, in ascending degree order. -/
def quarticCoefficients (D m : Int) : Coeffs :=
  [D * D + m, 1, -(D + D), 0, 1]

theorem remainder_quartic (D m : Int) :
    remainderPair D (quarticCoefficients D m) = (m, 1) := by
  apply Prod.ext <;>
    simp [quarticCoefficients, remainderPair, Int.mul_add, Int.mul_neg] <;>
    omega

/--
The scaled positive-quartic candidate is not an SOS of integer polynomials.
The summands range over arbitrary finite coefficient lists; equality means
equality of all coefficients, including the zero-padded tail.
-/
theorem no_integral_polynomial_sos (N : Int) (hN : 0 < N)
    (ps : List Coeffs)
    (hsos : CoeffEq (polySos ps)
      (polyScale N (quarticCoefficients ((N + 2) * (N + 2) - 1) (N + 2)))) :
    False := by
  let D := (N + 2) * (N + 2) - 1
  have hr := remainder_congr D (polySos ps)
    (polyScale N (quarticCoefficients D (N + 2))) hsos
  rw [remainder_sos, remainder_scale, remainder_quartic] at hr
  have henergy : energy D (ps.map (remainderPair D)) = N * (N + 2) := by
    simpa [pairScale] using congrArg Prod.fst hr
  have hmixed : mixed (ps.map (remainderPair D)) = N := by
    simpa [pairScale] using congrArg Prod.snd hr
  exact quartic_pair_obstruction N hN (ps.map (remainderPair D)) henergy hmixed

theorem no_integral_polynomial_sos_nat (N : Nat) (hN : 1 ≤ N)
    (ps : List Coeffs)
    (hsos : CoeffEq (polySos ps)
      (polyScale (N : Int) (quarticCoefficients
        (((N : Int) + 2) * ((N : Int) + 2) - 1) ((N : Int) + 2)))) : False := by
  exact no_integral_polynomial_sos (N : Int) (by omega) ps hsos

end IntegralSosObstruction130

#print axioms IntegralSosObstruction130.remainder_zero_of_coefficients_zero
#print axioms IntegralSosObstruction130.remainder_congr
#print axioms IntegralSosObstruction130.remainder_add
#print axioms IntegralSosObstruction130.remainder_scale
#print axioms IntegralSosObstruction130.pair_mul_horner
#print axioms IntegralSosObstruction130.remainder_mul
#print axioms IntegralSosObstruction130.remainder_sos
#print axioms IntegralSosObstruction130.remainder_quartic
#print axioms IntegralSosObstruction130.no_integral_polynomial_sos
#print axioms IntegralSosObstruction130.no_integral_polynomial_sos_nat
