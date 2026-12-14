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



/-!
# Actual integer-polynomial SOS obstruction

The arithmetic namespace above is copied from Agent130's source
  problems/petrov-integer-sos-multiplier/sims/IntegralSosObstruction130.lean
at Git blob bf677e988baa1eadf5237ff3e4424ee26e435261, omitting only its
final print commands. The polynomial definitions and proofs below are
Agent25's independent extension.

A polynomial is a finite list of integer coefficients, constant term first.
Trailing zeroes are allowed. CoeffEq is equality of every coefficient, so
the main theorem is invariant under adding or deleting trailing zeroes.

Addition is padded pointwise addition; multiplication is the ordinary
Cauchy product, defined by (a + X*p)*q = a*q + X*(p*q).
The coefficient lemmas below establish these operations directly.

The evaluator sends X to an element with square D. Its multiplicativity
is PROVED for arbitrary input polynomials. Thus the final obstruction
assumes a literal polynomial coefficient identity, not quotient equations.

Real positivity and the interpretation of a finite coefficient list as a
real polynomial remain outside this Std-only module. They are proved in
the reviewed manuscript. No assertion here is a replacement for that
analytic statement-correspondence obligation.
-/

namespace IntegralSosPolynomial25

abbrev Poly := List Int

/-- Coefficient at X^n, including the zero extension beyond the list. -/
def coeff : Poly → Nat → Int
  | [], _ => 0
  | a :: _, 0 => a
  | _ :: p, n + 1 => coeff p n

/-- Literal equality of the represented integer polynomials. -/
def CoeffEq (p q : Poly) : Prop := ∀ n : Nat, coeff p n = coeff q n

/-- Padded pointwise coefficient addition. -/
def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: add p q

/-- Multiplication of every coefficient by an integer. -/
def scale (c : Int) : Poly → Poly
  | [] => []
  | a :: p => (c * a) :: scale c p

/-- Multiplication by X. -/
def shift (p : Poly) : Poly := 0 :: p

/-- The ordinary finite Cauchy product, in Horner form. -/
def mul : Poly → Poly → Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (shift (mul p q))

/-- The recursively expanded finite Cauchy convolution coefficient. -/
def cauchyCoeff : Poly → Poly → Nat → Int
  | [], _, _ => 0
  | a :: _, q, 0 => a * coeff q 0
  | a :: p, q, n + 1 => a * coeff q (n + 1) + cauchyCoeff p q n

theorem coeff_add (p q : Poly) (n : Nat) :
    coeff (add p q) n = coeff p n + coeff q n := by
  induction p generalizing q n with
  | nil => simp [add, coeff]
  | cons a p ih =>
    cases q with
    | nil => simp [add, coeff]
    | cons b q =>
      cases n with
      | zero => rfl
      | succ n => simpa [add, coeff] using ih q n

theorem coeff_scale (c : Int) (p : Poly) (n : Nat) :
    coeff (scale c p) n = c * coeff p n := by
  induction p generalizing n with
  | nil => simp [scale, coeff]
  | cons a p ih =>
    cases n with
    | zero => rfl
    | succ n => simpa [scale, coeff] using ih n

theorem coeff_shift_zero (p : Poly) : coeff (shift p) 0 = 0 := rfl

theorem coeff_shift_succ (p : Poly) (n : Nat) :
    coeff (shift p) (n + 1) = coeff p n := rfl

theorem coeff_mul (p q : Poly) (n : Nat) :
    coeff (mul p q) n = cauchyCoeff p q n := by
  induction p generalizing n with
  | nil => rfl
  | cons a p ih =>
    cases n with
    | zero =>
      simp [mul, coeff_add, coeff_scale, shift, coeff, cauchyCoeff]
    | succ n =>
      simp [mul, coeff_add, coeff_scale, shift, coeff, cauchyCoeff, ih]

/-- A finite sum of squares of arbitrary integer polynomials. -/
def sumSquares : List Poly → Poly
  | [] => []
  | p :: ps => add (mul p p) (sumSquares ps)

/-- Addition of quadratic-quotient coordinates u + v*t. -/
def qAdd (a b : Int × Int) : Int × Int :=
  (a.1 + b.1, a.2 + b.2)

/-- Multiplication in coordinates with t^2 = D. -/
def qMul (D : Int) (a b : Int × Int) : Int × Int :=
  (a.1 * b.1 + D * (a.2 * b.2), a.1 * b.2 + a.2 * b.1)

/-- Horner evaluation of the actual coefficient list at t^2 = D. -/
def qEval (D : Int) : Poly → Int × Int
  | [] => (0, 0)
  | a :: p =>
    let e := qEval D p
    (a + D * e.2, e.1)

theorem qEval_zero_of_coeff_zero (D : Int) (p : Poly) :
    (∀ n : Nat, coeff p n = 0) → qEval D p = (0, 0) := by
  induction p with
  | nil =>
    intro _
    rfl
  | cons a p ih =>
    intro h
    have ha : a = 0 := by simpa [coeff] using h 0
    have hp : ∀ n : Nat, coeff p n = 0 := by
      intro n
      simpa [coeff] using h (n + 1)
    have he := ih hp
    simp [qEval, ha, he]

/-- The evaluator respects actual polynomial equality, including zero padding. -/
theorem qEval_eq_of_coeffEq (D : Int) (p : Poly) :
    ∀ q : Poly, CoeffEq p q → qEval D p = qEval D q := by
  induction p with
  | nil =>
    intro q h
    have hz : ∀ n : Nat, coeff q n = 0 := by
      intro n
      have hn := h n
      simpa [coeff] using hn.symm
    exact (qEval_zero_of_coeff_zero D q hz).symm
  | cons a p ih =>
    intro q h
    cases q with
    | nil =>
      apply qEval_zero_of_coeff_zero D (a :: p)
      intro n
      simpa [coeff] using h n
    | cons b q =>
      have hab : a = b := by simpa [coeff] using h 0
      have hpq : CoeffEq p q := by
        intro n
        simpa [coeff] using h (n + 1)
      have he := ih q hpq
      simp only [qEval, hab, he]

theorem qEval_add (D : Int) (p q : Poly) :
    qEval D (add p q) = qAdd (qEval D p) (qEval D q) := by
  induction p generalizing q with
  | nil => simp [add, qEval, qAdd]
  | cons a p ih =>
    cases q with
    | nil => simp [add, qEval, qAdd]
    | cons b q =>
      simp [add, qEval, ih, qAdd, Int.mul_add,
        Int.add_assoc, Int.add_comm, Int.add_left_comm]

theorem qEval_scale (D c : Int) (p : Poly) :
    qEval D (scale c p) = (c * (qEval D p).1, c * (qEval D p).2) := by
  induction p with
  | nil => simp [scale, qEval]
  | cons a p ih =>
    simp [scale, qEval, ih, Int.mul_add, Int.add_mul,
      Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem qEval_shift (D : Int) (p : Poly) :
    qEval D (shift p) = (D * (qEval D p).2, (qEval D p).1) := by
  simp [shift, qEval]

/-- The key polynomial bridge: multiplicativity for every two coefficient lists. -/
theorem qEval_mul (D : Int) (p q : Poly) :
    qEval D (mul p q) = qMul D (qEval D p) (qEval D q) := by
  induction p with
  | nil => simp [mul, qEval, qMul]
  | cons a p ih =>
    simp [mul, qEval_add, qEval_scale, qEval_shift, qEval, ih, qAdd, qMul,
      Int.add_mul, Int.mul_add,
      Int.add_assoc, Int.add_comm, Int.add_left_comm,
      Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem qMul_self (D : Int) (e : Int × Int) :
    qMul D e e =
      (e.1 * e.1 + D * (e.2 * e.2), 2 * (e.1 * e.2)) := by
  apply Prod.ext
  · rfl
  · change e.1 * e.2 + e.2 * e.1 = 2 * (e.1 * e.2)
    rw [Int.mul_comm e.2 e.1]
    omega

/-- Every actual polynomial SOS has the proved quotient energy/mixed coordinates. -/
theorem qEval_sumSquares (D : Int) (ps : List Poly) :
    qEval D (sumSquares ps) =
      (IntegralSosObstruction130.energy D (ps.map (qEval D)),
       IntegralSosObstruction130.mixed (ps.map (qEval D))) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    cases he : qEval D p with
    | mk u v =>
      simp [sumSquares, qEval_add, qEval_mul, qMul_self, he, ih, qAdd,
        IntegralSosObstruction130.energy, IntegralSosObstruction130.mixed]

/-- Exact coefficient list of (X^2-D)^2 + X + m. -/
def quarticAt (D m : Int) : Poly := [D * D + m, 1, -(2 * D), 0, 1]

theorem quarticAt_coefficients (D m : Int) :
    coeff (quarticAt D m) 0 = D * D + m ∧
    coeff (quarticAt D m) 1 = 1 ∧
    coeff (quarticAt D m) 2 = -(2 * D) ∧
    coeff (quarticAt D m) 3 = 0 ∧
    coeff (quarticAt D m) 4 = 1 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem quarticAt_monic_degree_four (D m : Int) :
    coeff (quarticAt D m) 4 = 1 ∧
    ∀ n : Nat, coeff (quarticAt D m) (n + 5) = 0 := by
  constructor
  · rfl
  · intro n
    rfl

theorem qEval_quarticAt (D m : Int) :
    qEval D (quarticAt D m) = (m, 1) := by
  have hmid : -(2 * D) + D = -D := by omega
  apply Prod.ext
  · simp [quarticAt, qEval, hmid, Int.mul_neg] <;> omega
  · simp [quarticAt, qEval]

def radicand (N : Int) : Int := (N + 2) * (N + 2) - 1

/-- The source-faithful quartic selected against a proposed multiplier N. -/
def counterexample (N : Int) : Poly := quarticAt (radicand N) (N + 2)

theorem counterexample_monic_degree_four (N : Int) :
    coeff (counterexample N) 4 = 1 ∧
    ∀ n : Nat, coeff (counterexample N) (n + 5) = 0 :=
  quarticAt_monic_degree_four (radicand N) (N + 2)

/-- Main algebraic result: no actual integer-polynomial SOS identity.

The quantified polynomials have arbitrary length, so neither the number
nor the degree of the hypothetical summands is restricted. No quotient
coefficient equations occur among the hypotheses.
-/
theorem no_integer_polynomial_sos (N : Int) (hN : 0 < N)
    (ps : List Poly) :
    ¬ CoeffEq (scale N (counterexample N)) (sumSquares ps) := by
  intro h
  have he := qEval_eq_of_coeffEq (radicand N)
    (scale N (counterexample N)) (sumSquares ps) h
  simp only [qEval_scale, counterexample, qEval_quarticAt, qEval_sumSquares] at he
  have henergy :
      IntegralSosObstruction130.energy (radicand N)
        (ps.map (qEval (radicand N))) = N * (N + 2) := by
    have hh := congrArg Prod.fst he
    simpa using hh.symm
  have hmixed :
      IntegralSosObstruction130.mixed (ps.map (qEval (radicand N))) = N := by
    have hh := congrArg Prod.snd he
    simpa using hh.symm
  exact IntegralSosObstruction130.quartic_pair_obstruction N hN
    (ps.map (qEval (radicand N))) henergy hmixed

/-- A literal list identity is in particular impossible. -/
theorem no_literal_list_sos (N : Int) (hN : 0 < N)
    (ps : List Poly) :
    scale N (counterexample N) ≠ sumSquares ps := by
  intro h
  apply no_integer_polynomial_sos N hN ps
  intro n
  exact congrArg (fun p : Poly => coeff p n) h

/-- Quantified monic-quartic algebraic counterexample, with all coefficients pinned. -/
theorem monic_quartic_obstruction (N : Int) (hN : 0 < N) :
    ∃ f : Poly,
      f = [radicand N * radicand N + (N + 2), 1,
        -(2 * radicand N), 0, 1] ∧
      coeff f 4 = 1 ∧
      (∀ n : Nat, coeff f (n + 5) = 0) ∧
      ∀ ps : List Poly, ¬ CoeffEq (scale N f) (sumSquares ps) := by
  refine ⟨counterexample N, rfl, ?_, ?_, ?_⟩
  · exact (counterexample_monic_degree_four N).1
  · exact (counterexample_monic_degree_four N).2
  · intro ps
    exact no_integer_polynomial_sos N hN ps

end IntegralSosPolynomial25

#print axioms IntegralSosPolynomial25.coeff_mul
#print axioms IntegralSosPolynomial25.qEval_eq_of_coeffEq
#print axioms IntegralSosPolynomial25.qEval_mul
#print axioms IntegralSosPolynomial25.qEval_sumSquares
#print axioms IntegralSosPolynomial25.qEval_quarticAt
#print axioms IntegralSosPolynomial25.no_integer_polynomial_sos
#print axioms IntegralSosPolynomial25.monic_quartic_obstruction

namespace IntegralSosPolynomial25

/-- The actual coefficient list of q=X^2-(m^2-1). -/
def qPolynomial (m : Int) : Poly := [-(m * m - 1), 0, 1]

/-- The four displayed terms of the sharp SOS identity, with the last coefficient. -/
def upperWeighted (m : Int) : Poly :=
  add (mul [m - 1, 1] [m - 1, 1])
    (add (mul [m, 1] [m, 1])
      (add (mul [-(m * m), 0, 1] [-(m * m), 0, 1])
        (scale (4 * m - 3) (mul (qPolynomial m) (qPolynomial m)))))

/-- The complete algebraic upper identity as literal coefficient-list equality. -/
theorem sharp_weighted_identity (m : Int) :
    scale (4 * m - 2) (quarticAt (m * m - 1) m) = upperWeighted m := by
  simp [upperWeighted, quarticAt, qPolynomial, mul, add, scale, shift] <;> grind

/-- Repetition of a polynomial square is exactly integer coefficient scaling. -/
theorem coeff_sumSquares_replicate (p : Poly) (k n : Nat) :
    coeff (sumSquares (List.replicate k p)) n =
      (k : Int) * coeff (mul p p) n := by
  induction k with
  | zero => simp [List.replicate, sumSquares, coeff]
  | succ k ih =>
    have hk : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    simp [List.replicate, sumSquares, coeff_add, ih, hk,
      Int.add_mul, Int.add_comm]

/-- The actual finite integer-polynomial list realizing the sharp upper multiplier. -/
def upperWitness (m : Int) : List Poly :=
  [[m - 1, 1], [m, 1], [-(m * m), 0, 1]] ++
    List.replicate (4 * m - 3).toNat (qPolynomial m)

/-- A genuine polynomial SOS certificate, with no weighted-square abbreviation. -/
theorem sharp_upper_certificate (m : Int) (hm : 2 ≤ m) :
    CoeffEq (scale (4 * m - 2) (quarticAt (m * m - 1) m))
      (sumSquares (upperWitness m)) := by
  intro n
  rw [sharp_weighted_identity]
  have hk : ((4 * m - 3).toNat : Int) = 4 * m - 3 := by omega
  simp [upperWeighted, upperWitness, sumSquares, coeff_add, coeff_scale,
    coeff_sumSquares_replicate, hk]

end IntegralSosPolynomial25

#print axioms IntegralSosPolynomial25.sharp_weighted_identity
#print axioms IntegralSosPolynomial25.sharp_upper_certificate



