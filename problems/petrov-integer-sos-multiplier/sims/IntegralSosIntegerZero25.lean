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





/-!
# Arbitrary-degree sharp obstruction through the quadratic-square quotient

Agent25 extension of the frozen polynomial source (base Git blob
82d6795f63b1d60319259002b6b93ca952a680d5).

The new evaluator is the actual polynomial homomorphism into
Z[X]/((X^2-D)^2), written as four integer coordinates
  u + v*X + (X^2-D)*(a + b*X).
Its q-coordinate proves the necessary parity of sum v_i^2 directly.
The final theorem quantifies arbitrary integer-polynomial H and arbitrary
finite lists of arbitrary-degree integer polynomials. No quotient identities
are assumed in that final theorem.
-/

namespace IntegralSosSharp25

open IntegralSosPolynomial25

abbrev Jet := (Int × Int) × (Int × Int)

def jetAdd (x y : Jet) : Jet :=
  ((x.1.1 + y.1.1, x.1.2 + y.1.2),
   (x.2.1 + y.2.1, x.2.2 + y.2.2))

def jetScale (c : Int) (x : Jet) : Jet :=
  ((c * x.1.1, c * x.1.2), (c * x.2.1, c * x.2.2))

/-- Multiplication modulo q^2, where q=X^2-D. -/
def jetMul (D : Int) (x y : Jet) : Jet :=
  ((x.1.1 * y.1.1 + D * (x.1.2 * y.1.2),
    x.1.1 * y.1.2 + x.1.2 * y.1.1),
   (x.1.2 * y.1.2 + x.2.1 * y.1.1 + D * (x.2.2 * y.1.2)
      + x.1.1 * y.2.1 + D * (x.1.2 * y.2.2),
    x.2.1 * y.1.2 + x.2.2 * y.1.1
      + x.1.1 * y.2.2 + x.1.2 * y.2.1))

/-- Horner evaluation of an actual polynomial into the quadratic-square quotient. -/
def jetEval (D : Int) : Poly → Jet
  | [] => ((0, 0), (0, 0))
  | c :: p =>
    let e := jetEval D p
    ((c + D * e.1.2, e.1.1), (e.1.2 + D * e.2.2, e.2.1))

theorem jetEval_low (D : Int) (p : Poly) :
    (jetEval D p).1 = qEval D p := by
  induction p with
  | nil => rfl
  | cons c p ih => simp [jetEval, qEval, ih]

theorem jetEval_zero_of_coeff_zero (D : Int) (p : Poly) :
    (∀ n : Nat, coeff p n = 0) →
      jetEval D p = ((0, 0), (0, 0)) := by
  induction p with
  | nil =>
    intro _
    rfl
  | cons c p ih =>
    intro h
    have hc : c = 0 := by simpa [coeff] using h 0
    have hp : ∀ n : Nat, coeff p n = 0 := by
      intro n
      simpa [coeff] using h (n + 1)
    have he := ih hp
    simp [jetEval, hc, he]

theorem jetEval_eq_of_coeffEq (D : Int) (p : Poly) :
    ∀ q : Poly, CoeffEq p q → jetEval D p = jetEval D q := by
  induction p with
  | nil =>
    intro q h
    have hz : ∀ n : Nat, coeff q n = 0 := by
      intro n
      have hn := h n
      simpa [coeff] using hn.symm
    exact (jetEval_zero_of_coeff_zero D q hz).symm
  | cons c p ih =>
    intro q h
    cases q with
    | nil =>
      apply jetEval_zero_of_coeff_zero D (c :: p)
      intro n
      simpa [coeff] using h n
    | cons d q =>
      have hcd : c = d := by simpa [coeff] using h 0
      have hpq : CoeffEq p q := by
        intro n
        simpa [coeff] using h (n + 1)
      have he := ih q hpq
      simp only [jetEval, hcd, he]

theorem jetEval_add (D : Int) (p q : Poly) :
    jetEval D (add p q) = jetAdd (jetEval D p) (jetEval D q) := by
  induction p generalizing q with
  | nil => simp [add, jetEval, jetAdd]
  | cons c p ih =>
    cases q with
    | nil => simp [add, jetEval, jetAdd]
    | cons d q =>
      apply Prod.ext <;> apply Prod.ext <;>
        simp [add, jetEval, ih, jetAdd] <;> grind

theorem jetEval_scale (D c : Int) (p : Poly) :
    jetEval D (scale c p) = jetScale c (jetEval D p) := by
  induction p with
  | nil => simp [scale, jetEval, jetScale]
  | cons a p ih =>
    apply Prod.ext <;> apply Prod.ext <;>
      simp [scale, jetEval, ih, jetScale] <;> grind

theorem jetEval_shift (D : Int) (p : Poly) :
    jetEval D (shift p) =
      ((D * (jetEval D p).1.2, (jetEval D p).1.1),
       ((jetEval D p).1.2 + D * (jetEval D p).2.2,
        (jetEval D p).2.1)) := by
  simp [shift, jetEval]

theorem jetEval_mul (D : Int) (p q : Poly) :
    jetEval D (mul p q) = jetMul D (jetEval D p) (jetEval D q) := by
  induction p with
  | nil => simp [mul, jetEval, jetMul]
  | cons c p ih =>
    apply Prod.ext <;> apply Prod.ext <;>
      simp [mul, jetEval_add, jetEval_scale, jetEval_shift, jetEval, ih,
        jetAdd, jetScale, jetMul] <;> grind

theorem jetMul_self (D : Int) (e : Jet) :
    jetMul D e e =
      ((e.1.1 * e.1.1 + D * (e.1.2 * e.1.2), 2 * (e.1.1 * e.1.2)),
       (e.1.2 * e.1.2 + 2 * (e.2.1 * e.1.1)
          + 2 * D * (e.2.2 * e.1.2),
        2 * (e.2.1 * e.1.2) + 2 * (e.2.2 * e.1.1))) := by
  apply Prod.ext <;> apply Prod.ext <;> simp [jetMul] <;> grind

def energy (D : Int) : List Jet → Int
  | [] => 0
  | e :: es =>
    e.1.1 * e.1.1 + D * (e.1.2 * e.1.2) + energy D es

def mixed : List Jet → Int
  | [] => 0
  | e :: es => 2 * (e.1.1 * e.1.2) + mixed es

def qCoefficient (D : Int) : List Jet → Int
  | [] => 0
  | e :: es =>
    e.1.2 * e.1.2 + 2 * (e.2.1 * e.1.1)
      + 2 * D * (e.2.2 * e.1.2) + qCoefficient D es

def xqCoefficient : List Jet → Int
  | [] => 0
  | e :: es =>
    2 * (e.2.1 * e.1.2) + 2 * (e.2.2 * e.1.1) + xqCoefficient es

def vSquares : List Jet → Int
  | [] => 0
  | e :: es => e.1.2 * e.1.2 + vSquares es

def crossSum : List Jet → Int
  | [] => 0
  | e :: es => e.1.1 * e.1.2 + crossSum es

def qHalfSum (D : Int) : List Jet → Int
  | [] => 0
  | e :: es =>
    e.2.1 * e.1.1 + D * (e.2.2 * e.1.2) + qHalfSum D es

def bvSum : List Jet → Int
  | [] => 0
  | e :: es => e.2.2 * e.1.2 + bvSum es

def deviation (m : Int) : List Jet → Int
  | [] => 0
  | e :: es =>
    (e.1.1 - (m - 1) * e.1.2) * (e.1.1 - (m - 1) * e.1.2)
      + deviation m es

theorem jetEval_sumSquares (D : Int) (ps : List Poly) :
    jetEval D (sumSquares ps) =
      ((energy D (ps.map (jetEval D)), mixed (ps.map (jetEval D))),
       (qCoefficient D (ps.map (jetEval D)),
        xqCoefficient (ps.map (jetEval D)))) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp [sumSquares, jetEval_add, jetEval_mul, jetMul_self, ih,
      jetAdd, energy, mixed, qCoefficient, xqCoefficient]

theorem mixed_even (es : List Jet) : mixed es = 2 * crossSum es := by
  induction es with
  | nil => simp [mixed, crossSum]
  | cons e es ih =>
    simp only [mixed, crossSum]
    rw [ih]
    grind

theorem qCoefficient_parity (D : Int) (es : List Jet) :
    qCoefficient D es = vSquares es + 2 * qHalfSum D es := by
  induction es with
  | nil => simp [qCoefficient, vSquares, qHalfSum]
  | cons e es ih =>
    simp only [qCoefficient, vSquares, qHalfSum]
    rw [ih]
    grind

theorem vSquares_nonnegative (es : List Jet) : 0 ≤ vSquares es := by
  induction es with
  | nil => simp [vSquares]
  | cons e es ih =>
    have hv := IntegralSosObstruction130.square_nonnegative e.1.2
    change 0 ≤ e.1.2 * e.1.2 + vSquares es
    omega

theorem mixed_zero_of_vSquares_zero (es : List Jet) :
    vSquares es = 0 → mixed es = 0 := by
  induction es with
  | nil =>
    intro _
    rfl
  | cons e es ih =>
    intro h
    have hv0 := IntegralSosObstruction130.square_nonnegative e.1.2
    have ht0 := vSquares_nonnegative es
    change e.1.2 * e.1.2 + vSquares es = 0 at h
    have hv : e.1.2 = 0 := by
      by_cases he : e.1.2 = 0
      · exact he
      · have hv1 := IntegralSosObstruction130.square_at_least_one e.1.2 he
        omega
    have ht : vSquares es = 0 := by omega
    have hm := ih ht
    simp [mixed, hv, hm]

theorem deviation_nonnegative (m : Int) (es : List Jet) :
    0 ≤ deviation m es := by
  induction es with
  | nil => simp [deviation]
  | cons e es ih =>
    have hz := IntegralSosObstruction130.square_nonnegative
      (e.1.1 - (m - 1) * e.1.2)
    change 0 ≤
      (e.1.1 - (m - 1) * e.1.2) * (e.1.1 - (m - 1) * e.1.2)
        + deviation m es
    omega

theorem deviation_identity (m : Int) (es : List Jet) :
    deviation m es =
      energy (m * m - 1) es - (m - 1) * mixed es
        - 2 * (m - 1) * vSquares es := by
  induction es with
  | nil => simp [deviation, energy, mixed, vSquares]
  | cons e es ih =>
    simp only [deviation, energy, mixed, vSquares]
    rw [ih]
    grind

theorem deviation_zero_head_tail (m : Int) (e : Jet) (es : List Jet)
    (h : deviation m (e :: es) = 0) :
    e.1.1 = (m - 1) * e.1.2 ∧ deviation m es = 0 := by
  have hz0 := IntegralSosObstruction130.square_nonnegative
    (e.1.1 - (m - 1) * e.1.2)
  have ht0 := deviation_nonnegative m es
  change
    (e.1.1 - (m - 1) * e.1.2) * (e.1.1 - (m - 1) * e.1.2)
      + deviation m es = 0 at h
  have hz : e.1.1 - (m - 1) * e.1.2 = 0 := by
    by_cases he : e.1.1 - (m - 1) * e.1.2 = 0
    · exact he
    · have hpos := IntegralSosObstruction130.square_at_least_one
        (e.1.1 - (m - 1) * e.1.2) he
      omega
  constructor
  · omega
  · omega

/-- The extra q^2 information excludes the apparent zero-deviation endpoint. -/
theorem zero_endpoint_relation (m : Int) (es : List Jet) :
    deviation m es = 0 →
      qCoefficient (m * m - 1) es - (m - 1) * xqCoefficient es =
        vSquares es + 4 * (m - 1) * bvSum es := by
  induction es with
  | nil =>
    intro _
    simp [qCoefficient, xqCoefficient, vSquares, bvSum]
  | cons e es ih =>
    intro h
    have hz := deviation_zero_head_tail m e es h
    have ht := ih hz.2
    simp only [qCoefficient, xqCoefficient, vSquares, bvSum]
    rw [hz.1]
    grind

/-- Complete sharp lower bound from all four, derived quotient-square coordinates. -/
theorem sharp_jet_lower_bound (m N : Int) (es : List Jet)
    (hm : 2 ≤ m) (hN : 0 < N)
    (henergy : energy (m * m - 1) es = N * m)
    (hmixed : mixed es = N)
    (hq : qCoefficient (m * m - 1) es = 0)
    (hxq : xqCoefficient es = 0) :
    4 * m - 2 ≤ N := by
  let S := vSquares es
  let Z := deviation m es
  have hs_nonneg : 0 ≤ S := vSquares_nonnegative es
  have hz_nonneg : 0 ≤ Z := deviation_nonnegative m es
  have hs_pos : 0 < S := by
    by_cases hs_zero : S = 0
    · have hzero := mixed_zero_of_vSquares_zero es hs_zero
      omega
    · omega
  have hS_parity : S + 2 * qHalfSum (m * m - 1) es = 0 := by
    exact (qCoefficient_parity (m * m - 1) es).symm.trans hq
  have hs_two : 2 ≤ S := by omega
  have hN_parity : N = 2 * crossSum es := by
    exact hmixed.symm.trans (mixed_even es)
  have hz_identity : Z = N - 2 * (m - 1) * S := by
    change deviation m es = N - 2 * (m - 1) * vSquares es
    rw [deviation_identity, henergy, hmixed]
    grind
  by_cases hgoal : 4 * m - 2 ≤ N
  · exact hgoal
  · have hupper : N ≤ 4 * m - 4 := by omega
    have hcoef : 0 ≤ 2 * (m - 1) := by omega
    have hprod_two := Int.mul_le_mul_of_nonneg_left hs_two hcoef
    have hboundary : N = 4 * m - 4 := by omega
    have hs_exact : S = 2 := by
      by_cases ht : S = 2
      · exact ht
      · have hs_three : 3 ≤ S := by omega
        have hprod_three := Int.mul_le_mul_of_nonneg_left hs_three hcoef
        omega
    have hz_zero : deviation m es = 0 := by
      change Z = 0
      rw [hs_exact] at hz_identity
      omega
    have hendpoint := zero_endpoint_relation m es hz_zero
    have hs_exact' : vSquares es = 2 := hs_exact
    rw [hq, hxq, hs_exact'] at hendpoint
    have hbad : 0 = 2 + 4 * ((m - 1) * bvSum es) := by
      simpa [Int.mul_assoc] using hendpoint
    omega

/-- Literal coefficient list for the monic quadratic q=X^2-D. -/
def quadratic (D : Int) : Poly := [-D, 0, 1]

theorem jetEval_quadratic (D : Int) :
    jetEval D (quadratic D) = ((0, 0), (1, 0)) := by
  simp [quadratic, jetEval] <;> omega

/-- The exact polynomial q^2*H + X + m, with arbitrary integer-polynomial H. -/
def family (m : Int) (H : Poly) : Poly :=
  add (mul (mul (quadratic (m * m - 1)) (quadratic (m * m - 1))) H)
    [m, 1]

theorem jetEval_family (m : Int) (H : Poly) :
    jetEval (m * m - 1) (family m H) = ((m, 1), (0, 0)) := by
  simp [family, jetEval_add, jetEval_mul, jetEval_quadratic, jetEval,
    jetAdd, jetMul]

theorem family_one_is_quartic (m : Int) :
    family m [1] = quarticAt (m * m - 1) m := by
  simp [family, quadratic, quarticAt, mul, add, scale, shift] <;> grind

/-- Parity derived from an actual polynomial SOS, not assumed modulo two. -/
theorem polynomial_sos_remainder_parity (m N : Int)
    (H : Poly) (ps : List Poly)
    (hsos : CoeffEq (scale N (family m H)) (sumSquares ps)) :
    ∃ t : Int, vSquares (ps.map (jetEval (m * m - 1))) = 2 * t := by
  have he := jetEval_eq_of_coeffEq (m * m - 1)
    (scale N (family m H)) (sumSquares ps) hsos
  simp only [jetEval_scale, jetEval_family, jetEval_sumSquares] at he
  have hq :
      qCoefficient (m * m - 1) (ps.map (jetEval (m * m - 1))) = 0 := by
    have hh := congrArg (fun x : Jet => x.2.1) he
    simpa [jetScale] using hh.symm
  have hp := qCoefficient_parity (m * m - 1)
    (ps.map (jetEval (m * m - 1)))
  refine ⟨-qHalfSum (m * m - 1) (ps.map (jetEval (m * m - 1))), ?_⟩
  omega

/-- Full literal arbitrary-degree sharp theorem: no quotient hypotheses remain. -/
theorem arbitrary_degree_sharp_lower_bound (m N : Int)
    (H : Poly) (ps : List Poly) (hm : 2 ≤ m) (hN : 0 < N)
    (hsos : CoeffEq (scale N (family m H)) (sumSquares ps)) :
    4 * m - 2 ≤ N := by
  have he := jetEval_eq_of_coeffEq (m * m - 1)
    (scale N (family m H)) (sumSquares ps) hsos
  simp only [jetEval_scale, jetEval_family, jetEval_sumSquares] at he
  have henergy :
      energy (m * m - 1) (ps.map (jetEval (m * m - 1))) = N * m := by
    have hh := congrArg (fun x : Jet => x.1.1) he
    simpa [jetScale] using hh.symm
  have hmixed :
      mixed (ps.map (jetEval (m * m - 1))) = N := by
    have hh := congrArg (fun x : Jet => x.1.2) he
    simpa [jetScale] using hh.symm
  have hq :
      qCoefficient (m * m - 1) (ps.map (jetEval (m * m - 1))) = 0 := by
    have hh := congrArg (fun x : Jet => x.2.1) he
    simpa [jetScale] using hh.symm
  have hxq :
      xqCoefficient (ps.map (jetEval (m * m - 1))) = 0 := by
    have hh := congrArg (fun x : Jet => x.2.2) he
    simpa [jetScale] using hh.symm
  exact sharp_jet_lower_bound m N (ps.map (jetEval (m * m - 1)))
    hm hN henergy hmixed hq hxq

theorem quartic_sharp_lower_bound (m N : Int) (ps : List Poly)
    (hm : 2 ≤ m) (hN : 0 < N)
    (hsos : CoeffEq (scale N (quarticAt (m * m - 1) m)) (sumSquares ps)) :
    4 * m - 2 ≤ N := by
  apply arbitrary_degree_sharp_lower_bound m N [1] ps hm hN
  simpa only [family_one_is_quartic] using hsos

/-- Exact least positive multiplier for the actual integer coefficient lists. -/
theorem quartic_exact_least_multiplier (m : Int) (hm : 2 ≤ m) :
    0 < 4 * m - 2 ∧
    (∃ ps : List Poly,
      CoeffEq (scale (4 * m - 2) (quarticAt (m * m - 1) m))
        (sumSquares ps)) ∧
    ∀ (N : Int), 0 < N → ∀ ps : List Poly,
      CoeffEq (scale N (quarticAt (m * m - 1) m)) (sumSquares ps) →
        4 * m - 2 ≤ N := by
  constructor
  · omega
  · constructor
    · exact ⟨upperWitness m, sharp_upper_certificate m hm⟩
    · intro N hN ps hsos
      exact quartic_sharp_lower_bound m N ps hm hN hsos

end IntegralSosSharp25

#print axioms IntegralSosSharp25.jetEval_eq_of_coeffEq
#print axioms IntegralSosSharp25.jetEval_low
#print axioms IntegralSosSharp25.jetEval_mul
#print axioms IntegralSosSharp25.qCoefficient_parity
#print axioms IntegralSosSharp25.polynomial_sos_remainder_parity
#print axioms IntegralSosSharp25.zero_endpoint_relation
#print axioms IntegralSosSharp25.sharp_jet_lower_bound
#print axioms IntegralSosSharp25.arbitrary_degree_sharp_lower_bound
#print axioms IntegralSosSharp25.quartic_exact_least_multiplier



/-!
# Finite-vector and scalar arithmetic for the sextic integral-SOS bound

This module proves Cauchy's inequality for every finite list of integer
pairs, then proves the integer endpoint inequalities used for
F_m = X^2 (X^2-(m^2-1))^2 + X + m.

The scalar theorems have explicit arithmetic hypotheses. The separate
actual-polynomial module supplies these hypotheses from an unrestricted
coefficientwise polynomial SOS identity; that bridge is not assumed to be
formalized by this file alone. There is no bound on a list's length.
-/

set_option maxHeartbeats 2000000

namespace IntegralSosSexticArithmetic25

def normFst : List (Int × Int) → Int
  | [] => 0
  | (x, _) :: xs => x * x + normFst xs

def normSnd : List (Int × Int) → Int
  | [] => 0
  | (_, y) :: xs => y * y + normSnd xs

def dot : List (Int × Int) → Int
  | [] => 0
  | (x, y) :: xs => x * y + dot xs

def crossSquares (a b : Int) : List (Int × Int) → Int
  | [] => 0
  | (x, y) :: xs =>
      (a * y - x * b) * (a * y - x * b) + crossSquares a b xs

theorem square_nonnegative (z : Int) : 0 ≤ z * z := by
  by_cases hz : 0 ≤ z
  · exact Int.mul_nonneg hz hz
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem normFst_nonnegative (xs : List (Int × Int)) : 0 ≤ normFst xs := by
  induction xs with
  | nil => simp [normFst]
  | cons x xs ih =>
    rcases x with ⟨a, b⟩
    have hs := square_nonnegative a
    change 0 ≤ a * a + normFst xs
    omega

theorem normSnd_nonnegative (xs : List (Int × Int)) : 0 ≤ normSnd xs := by
  induction xs with
  | nil => simp [normSnd]
  | cons x xs ih =>
    rcases x with ⟨a, b⟩
    have hs := square_nonnegative b
    change 0 ≤ b * b + normSnd xs
    omega

theorem crossSquares_nonnegative (a b : Int) (xs : List (Int × Int)) :
    0 ≤ crossSquares a b xs := by
  induction xs with
  | nil => simp [crossSquares]
  | cons x xs ih =>
    rcases x with ⟨x, y⟩
    have hs := square_nonnegative (a * y - x * b)
    change 0 ≤ (a * y - x * b) * (a * y - x * b) + crossSquares a b xs
    omega

theorem crossSquares_identity (a b : Int) (xs : List (Int × Int)) :
    crossSquares a b xs =
      a * a * normSnd xs - 2 * a * b * dot xs + b * b * normFst xs := by
  induction xs with
  | nil => simp [crossSquares, normSnd, dot, normFst]
  | cons x xs ih =>
    rcases x with ⟨x, y⟩
    simp only [crossSquares, normSnd, dot, normFst]
    rw [ih]
    grind

/-- Finite-dimensional Cauchy, proved by the Lagrange square identity. -/
theorem cauchy (xs : List (Int × Int)) :
    dot xs * dot xs ≤ normFst xs * normSnd xs := by
  induction xs with
  | nil => simp [dot, normFst, normSnd]
  | cons x xs ih =>
    rcases x with ⟨a, b⟩
    have hc := crossSquares_nonnegative a b xs
    have hid :
        (a * a + normFst xs) * (b * b + normSnd xs) -
          (a * b + dot xs) * (a * b + dot xs) =
        normFst xs * normSnd xs - dot xs * dot xs + crossSquares a b xs := by
      rw [crossSquares_identity]
      grind
    change (a * b + dot xs) * (a * b + dot xs) ≤
      (a * a + normFst xs) * (b * b + normSnd xs)
    omega

/-- The two relevant coefficient equations convert Cauchy to the sextic form. -/
theorem coefficient_cauchy (D N m S : Int) (xs : List (Int × Int))
    (hlinear : 2 * dot xs = D * normFst xs - S)
    (henergy : normSnd xs + D * S = N * m) :
    (D * normFst xs + S) * (D * normFst xs + S) ≤
      4 * N * m * normFst xs := by
  have hscale := Int.mul_le_mul_of_nonneg_left (cauchy xs) (by decide : (0 : Int) ≤ 4)
  have hlinearSq :
      (D * normFst xs - S) * (D * normFst xs - S) =
        4 * (dot xs * dot xs) := by
    rw [← hlinear]
    grind
  have hbalance :
      (D * normFst xs + S) * (D * normFst xs + S) -
          4 * N * m * normFst xs =
        4 * (dot xs * dot xs) - 4 * (normFst xs * normSnd xs) := by
    grind
  omega

/-- A positive integer multiplier can be cancelled in a nonpositive product. -/
theorem nonpositive_of_positive_mul (c x : Int)
    (hc : 0 < c) (hprod : c * x ≤ 0) : x ≤ 0 := by
  by_cases hx : x ≤ 0
  · exact hx
  · have hp := Int.mul_pos hc (by omega : 0 < x)
    omega

/-- The scalar endpoint 2N >= m^3, without divisibility or finite-search premises. -/
theorem cubic_bound (m N T S : Int)
    (hm : 2 ≤ m) (hN : 0 < N) (hT : 2 ≤ T) (hS : 2 ≤ S)
    (hCS : ((m * m - 1) * T + S) * ((m * m - 1) * T + S) ≤
      4 * N * m * T) :
    m * m * m ≤ 2 * N := by
  let D := m * m - 1
  have hmm := Int.mul_le_mul_of_nonneg_left hm (by omega : 0 ≤ m)
  have hD : 3 ≤ D := by dsimp [D]; omega
  have hDT := Int.mul_nonneg (by omega : 0 ≤ D) (by omega : 0 ≤ T)
  have hDD := Int.mul_le_mul_of_nonneg_left hD (by omega : 0 ≤ D)
  have hDDT := Int.mul_le_mul_of_nonneg_left hT (square_nonnegative D)
  have hfirst : 0 ≤ (S - 2) * (2 * (D * T) + S + 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have hsecond : 0 ≤ (T - 2) * (D * D * T - 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have hidentity :
      (D * T + S) * (D * T + S) - 2 * T * (D + 1) * (D + 1) =
        (S - 2) * (2 * (D * T) + S + 2) + (T - 2) * (D * D * T - 2) := by
    grind
  have hlower : 2 * T * (D + 1) * (D + 1) ≤ (D * T + S) * (D * T + S) := by
    omega
  have hCS' : (D * T + S) * (D * T + S) ≤ 4 * N * m * T := hCS
  have hbudget : 2 * T * (m * m) * (m * m) ≤ 4 * N * m * T := by
    have hrewrite : 2 * T * (D + 1) * (D + 1) = 2 * T * (m * m) * (m * m) := by
      dsimp [D]
      grind
    omega
  by_cases hb : m * m * m ≤ 2 * N
  · exact hb
  · have hpositive := Int.mul_pos
      (Int.mul_pos (by omega : 0 < 2 * m) (by omega : 0 < T))
      (by omega : 0 < m * m * m - 2 * N)
    have hgap :
        (2 * m * T) * (m * m * m - 2 * N) =
          2 * T * (m * m) * (m * m) - 4 * N * m * T := by
      grind
    omega

/-- The extra nonnegative norm gives the strict rational cubic bound. -/
theorem rational_bound (m N T S : Int)
    (hm : 2 ≤ m) (hN : 0 < N) (hT : 2 ≤ T) (hS : 2 ≤ S)
    (hCS : ((m * m - 1) * T + S) * ((m * m - 1) * T + S) ≤
      4 * N * m * T)
    (hw : 0 ≤ 2 * (m + 1) * S - N) :
    2 * (m * m - 1) * (m * m - 1) < (3 * m + 1) * N := by
  let D := m * m - 1
  let M := m + 1
  have hmm := Int.mul_le_mul_of_nonneg_left hm (by omega : 0 ≤ m)
  have hD : 3 ≤ D := by dsimp [D]; omega
  have hM : 0 < M := by dsimp [M]; omega
  have hDT : 0 ≤ D * T := Int.mul_nonneg (by omega) (by omega)
  have hweighted := Int.mul_le_mul_of_nonneg_left hCS (by omega : 0 ≤ M)
  have hnorm : 0 ≤ (D * T) * (2 * M * S - N) :=
    Int.mul_nonneg hDT hw
  have hidentity :
      M * (D * D * T * T + S * S - (3 * m + 1) * N * T) =
        M * ((D * T + S) * (D * T + S)) - M * (4 * N * m * T) -
          (D * T) * (2 * M * S - N) := by
    dsimp [D, M]
    grind
  have hcombined : M * (D * D * T * T + S * S - (3 * m + 1) * N * T) ≤ 0 := by
    change M * ((D * T + S) * (D * T + S)) ≤ M * (4 * N * m * T) at hweighted
    omega
  have hmain := nonpositive_of_positive_mul M
    (D * D * T * T + S * S - (3 * m + 1) * N * T) hM hcombined
  have hSsq := Int.mul_pos (by omega : 0 < S) (by omega : 0 < S)
  have hbase := Int.mul_le_mul_of_nonneg_left hT
    (Int.mul_nonneg (square_nonnegative D) (by omega : 0 ≤ T))
  have hbase' : 2 * D * D * T ≤ D * D * T * T := by
    grind
  by_cases hb : 2 * D * D < (3 * m + 1) * N
  · exact hb
  · have hbad : (3 * m + 1) * N ≤ 2 * D * D := by omega
    have hbadT := Int.mul_le_mul_of_nonneg_left hbad (by omega : 0 ≤ T)
    have hbadT' : (3 * m + 1) * N * T ≤ 2 * D * D * T := by
      grind
    omega

#print axioms cauchy
#print axioms coefficient_cauchy
#print axioms cubic_bound
#print axioms rational_bound

end IntegralSosSexticArithmetic25

/-!
# Integer-zero barrier: finite-pair and scalar endpoint

Append after SexticArithmetic25.lean. All pair inequalities below refer to
its actual recursively defined finite-list squared norms and dot product.
The separate polynomial bridge supplies the norm and evaluation equations.
-/

namespace IntegralSosIntegerZeroArithmetic25

open IntegralSosSexticArithmetic25

def differenceNorm (K : Int) : List (Int × Int) → Int
  | [] => 0
  | (x, y) :: xs => (y - K * x) * (y - K * x) + differenceNorm K xs

theorem differenceNorm_identity (K : Int) (xs : List (Int × Int)) :
    differenceNorm K xs = normSnd xs - 2 * K * dot xs + K * K * normFst xs := by
  induction xs with
  | nil => simp [differenceNorm, normSnd, dot, normFst]
  | cons z xs ih =>
    rcases z with ⟨x, y⟩
    simp only [differenceNorm, normSnd, dot, normFst]
    rw [ih]
    grind

theorem dot_zero_of_normFst_zero (xs : List (Int × Int))
    (hzero : normFst xs = 0) : dot xs = 0 := by
  have hc := cauchy xs
  rw [hzero] at hc
  by_cases hz : dot xs = 0
  · exact hz
  · have hs : 0 < dot xs * dot xs := by
      by_cases hp : 0 < dot xs
      · exact Int.mul_pos hp hp
      · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)
    omega

theorem scalar_baseline (K N L T S : Int)
    (hK : 2 ≤ K) (hT : 1 ≤ T) (hS : 2 ≤ S)
    (hCS : (K * T + S) * (K * T + S) ≤ 4 * N * L * T) :
    (K + 2) * (K + 2) ≤ 4 * N * L := by
  have hKT := Int.mul_nonneg (by omega : 0 ≤ K) (by omega : 0 ≤ T)
  have hKK := Int.mul_le_mul_of_nonneg_left hK (by omega : 0 ≤ K)
  have hKKT := Int.mul_le_mul_of_nonneg_left hT (square_nonnegative K)
  have hfirst : 0 ≤ (S - 2) * (2 * (K * T) + S + 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have hsecond : 0 ≤ (T - 1) * (K * K * T - 4) :=
    Int.mul_nonneg (by omega) (by omega)
  have hidentity :
      (K * T + S) * (K * T + S) - T * (K + 2) * (K + 2) =
        (S - 2) * (2 * (K * T) + S + 2) + (T - 1) * (K * K * T - 4) := by
    grind
  have hbudget : T * (K + 2) * (K + 2) ≤ 4 * N * L * T := by omega
  by_cases hb : (K + 2) * (K + 2) ≤ 4 * N * L
  · exact hb
  · have hp := Int.mul_pos (by omega : 0 < T)
      (by omega : 0 < (K + 2) * (K + 2) - 4 * N * L)
    have hid :
        T * ((K + 2) * (K + 2) - 4 * N * L) =
          T * (K + 2) * (K + 2) - 4 * N * L * T := by
      grind
    omega

theorem scalar_even_norm (K N L T S : Int)
    (hK : 2 ≤ K) (hT : 2 ≤ T) (hS : 2 ≤ S)
    (hCS : (K * T + S) * (K * T + S) ≤ 4 * N * L * T) :
    (K + 1) * (K + 1) ≤ 2 * N * L := by
  have hKT := Int.mul_nonneg (by omega : 0 ≤ K) (by omega : 0 ≤ T)
  have hKK := Int.mul_le_mul_of_nonneg_left hK (by omega : 0 ≤ K)
  have hKKT := Int.mul_le_mul_of_nonneg_left hT (square_nonnegative K)
  have hfirst : 0 ≤ (S - 2) * (2 * (K * T) + S + 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have hsecond : 0 ≤ (T - 2) * (K * K * T - 2) :=
    Int.mul_nonneg (by omega) (by omega)
  have hidentity :
      (K * T + S) * (K * T + S) - 2 * T * (K + 1) * (K + 1) =
        (S - 2) * (2 * (K * T) + S + 2) + (T - 2) * (K * K * T - 2) := by
    grind
  have hbudget : 2 * T * (K + 1) * (K + 1) ≤ 4 * N * L * T := by omega
  by_cases hb : (K + 1) * (K + 1) ≤ 2 * N * L
  · exact hb
  · have hp := Int.mul_pos (by omega : 0 < 2 * T)
      (by omega : 0 < (K + 1) * (K + 1) - 2 * N * L)
    have hid :
        (2 * T) * ((K + 1) * (K + 1) - 2 * N * L) =
          2 * T * (K + 1) * (K + 1) - 4 * N * L * T := by
      grind
    omega

/-- Complete finite-pair obstruction derived from the two actual norm identities. -/
theorem point_barrier (K N L S : Int) (xs : List (Int × Int))
    (hK : 2 ≤ K) (hN : 0 < N) (hL : 1 ≤ L) (hS : 2 ≤ S)
    (hSeven : ∃ s : Int, S = 2 * s)
    (hnorm : normSnd xs + K * S = N * L)
    (heval : differenceNorm K xs = N * L) :
    (K + 2) * (K + 2) ≤ 4 * N * L ∧
      ((∃ k : Int, K = 2 * k + 1) →
        (K + 1) * (K + 1) ≤ 2 * N * L) := by
  have hdiff := differenceNorm_identity K xs
  have hproduct : K * (K * normFst xs - S - 2 * dot xs) = 0 := by
    grind
  have hKpos : 0 < K := by omega
  have hnonpos := nonpositive_of_positive_mul K
    (K * normFst xs - S - 2 * dot xs) hKpos (by omega)
  have hnegativeProduct : K * (-(K * normFst xs - S - 2 * dot xs)) ≤ 0 := by
    grind
  have hnonneg := nonpositive_of_positive_mul K
    (-(K * normFst xs - S - 2 * dot xs)) hKpos hnegativeProduct
  have hlinear : 2 * dot xs = K * normFst xs - S := by omega
  have hT0 := normFst_nonnegative xs
  have hTpos : 0 < normFst xs := by
    by_cases hz : normFst xs = 0
    · have hdot := dot_zero_of_normFst_zero xs hz
      rw [hz, hdot] at hlinear
      omega
    · omega
  have hTone : 1 ≤ normFst xs := by omega
  have hCS := coefficient_cauchy K N L S xs hlinear hnorm
  constructor
  · exact scalar_baseline K N L (normFst xs) S hK hTone hS hCS
  · intro hKodd
    obtain ⟨k, hk⟩ := hKodd
    obtain ⟨s, hs⟩ := hSeven
    have hTeven : normFst xs = 2 * (s + dot xs - k * normFst xs) := by
      rw [hk, hs] at hlinear
      grind
    have hTtwo : 2 ≤ normFst xs := by omega
    exact scalar_even_norm K N L (normFst xs) S hK hTtwo hS hCS

#print axioms scalar_baseline
#print axioms scalar_even_norm
#print axioms point_barrier

end IntegralSosIntegerZeroArithmetic25


/-! Degree-free barriers from an actual integer zero of the polynomial factor. -/
namespace IntegralSosIntegerZero25
open IntegralSosPolynomial25 IntegralSosSharp25
open IntegralSosSexticArithmetic25 IntegralSosIntegerZeroArithmetic25

/-- Actual integer evaluation of a constant-first coefficient list. -/
def iEval (a : Int) : Poly → Int
  | [] => 0
  | c :: p => c + a * iEval a p

theorem iEval_via_qEval (a : Int) (p : Poly) :
    iEval a p = (qEval (a * a) p).1 + a * (qEval (a * a) p).2 := by
  induction p with
  | nil => simp [iEval, qEval]
  | cons c p ih =>
    simp only [iEval, qEval]
    rw [ih]
    grind

theorem iEval_eq_of_coeffEq (a : Int) (p q : Poly) (h : CoeffEq p q) :
    iEval a p = iEval a q := by
  rw [iEval_via_qEval, iEval_via_qEval, qEval_eq_of_coeffEq (a * a) p q h]

theorem iEval_add (a : Int) (p q : Poly) :
    iEval a (add p q) = iEval a p + iEval a q := by
  induction p generalizing q with
  | nil => simp [add, iEval]
  | cons c p ih =>
    cases q with
    | nil => simp [add, iEval]
    | cons d q =>
      simp only [add, iEval]
      rw [ih]
      grind

theorem iEval_scale (a c : Int) (p : Poly) :
    iEval a (scale c p) = c * iEval a p := by
  induction p with
  | nil => simp [scale, iEval]
  | cons d p ih =>
    simp only [scale, iEval]
    rw [ih]
    grind

theorem iEval_shift (a : Int) (p : Poly) :
    iEval a (shift p) = a * iEval a p := by simp [shift, iEval]

theorem iEval_mul (a : Int) (p q : Poly) :
    iEval a (mul p q) = iEval a p * iEval a q := by
  induction p with
  | nil => simp [mul, iEval]
  | cons c p ih =>
    simp only [mul, iEval_add, iEval_scale, iEval_shift, iEval]
    rw [ih]
    grind

/-- Evaluation of the quotient by the monic X²-D, constructed directly. -/
def pointA (D a : Int) : Poly → Int
  | [] => 0
  | _ :: p => a * pointA D a p + (qEval D p).2

/-- Exact evaluation/remainder identity, valid for every polynomial degree. -/
theorem pointEval_identity (D a : Int) (p : Poly) :
    iEval a p = (qEval D p).1 + a * (qEval D p).2 +
      (a * a - D) * pointA D a p := by
  induction p with
  | nil => simp [iEval, pointA, qEval]
  | cons c p ih =>
    simp only [iEval, pointA, qEval]
    rw [ih]
    grind

theorem pointEval_identity_jet (D a : Int) (p : Poly) :
    iEval a p = (jetEval D p).1.1 + a * (jetEval D p).1.2 -
      (D - a * a) * pointA D a p := by
  have he := pointEval_identity D a p
  rw [← jetEval_low D p] at he
  grind

/-- Actual quotient-at-a and linear remainder-at-a pairs for each summand. -/
def pointPairs (D a : Int) (ps : List Poly) : List (Int × Int) :=
  ps.map (fun p =>
    (pointA D a p, (jetEval D p).1.1 + a * (jetEval D p).1.2))

theorem pointPairs_norm_balance (D a : Int) (ps : List Poly) :
    normSnd (pointPairs D a ps) + (D - a * a) * vSquares (ps.map (jetEval D)) =
      energy D (ps.map (jetEval D)) + a * mixed (ps.map (jetEval D)) := by
  induction ps with
  | nil => simp [pointPairs, normSnd, vSquares, energy, mixed]
  | cons p ps ih =>
    simp only [pointPairs, List.map_cons, normSnd, vSquares, energy, mixed] at ih ⊢
    grind

theorem pointPairs_differenceNorm (D a : Int) (ps : List Poly) :
    differenceNorm (D - a * a) (pointPairs D a ps) = iEval a (sumSquares ps) := by
  induction ps with
  | nil => simp [pointPairs, differenceNorm, sumSquares, iEval]
  | cons p ps ih =>
    simp only [pointPairs, List.map_cons, differenceNorm, sumSquares,
      iEval_add, iEval_mul] at ih ⊢
    rw [pointEval_identity_jet D a p, ih]

theorem iEval_family_at_zero (m a : Int) (H : Poly) (hH : iEval a H = 0) :
    iEval a (family m H) = m + a := by
  simp [family, iEval_add, iEval_mul, hH, iEval]

/-- An actual integer zero of H forces a degree-free polynomial SOS barrier. -/
theorem integer_zero_multiplier_barrier (m a N : Int)
    (H : Poly) (ps : List Poly) (hm : 2 ≤ m)
    (haLow : -m + 1 ≤ a) (haHigh : a ≤ m - 1) (hN : 0 < N)
    (hH : iEval a H = 0)
    (hsos : CoeffEq (scale N (family m H)) (sumSquares ps)) :
    let K := m * m - 1 - a * a
    (∃ n : Int, N = 2 * n) ∧
      (K + 2) * (K + 2) ≤ 4 * N * (m + a) ∧
      ((∃ k : Int, K = 2 * k + 1) →
        (K + 1) * (K + 1) ≤ 2 * N * (m + a)) := by
  let D := m * m - 1
  let K := D - a * a
  let L := m + a
  let es := ps.map (jetEval D)
  let S := vSquares es
  let xs := pointPairs D a ps
  have hinterval := Int.mul_nonneg
    (by omega : 0 ≤ (m - 1) - a) (by omega : 0 ≤ (m - 1) + a)
  have hK : 2 ≤ K := by dsimp [K, D]; grind
  have hL : 1 ≤ L := by dsimp [L]; omega
  have he := jetEval_eq_of_coeffEq D
    (scale N (family m H)) (sumSquares ps) hsos
  dsimp only [D] at he
  simp only [jetEval_scale, jetEval_family, jetEval_sumSquares] at he
  have hE : energy D es = N * m := by
    have hh := congrArg (fun x : Jet => x.1.1) he
    simpa [jetScale, D, es] using hh.symm
  have hM : mixed es = N := by
    have hh := congrArg (fun x : Jet => x.1.2) he
    simpa [jetScale, D, es] using hh.symm
  have hSeven : ∃ s : Int, S = 2 * s :=
    polynomial_sos_remainder_parity m N H ps hsos
  have hS0 : 0 ≤ S := vSquares_nonnegative es
  have hSpos : 0 < S := by
    by_cases hz : S = 0
    · have hzero := mixed_zero_of_vSquares_zero es hz
      omega
    · omega
  have hS : 2 ≤ S := by obtain ⟨s, hs⟩ := hSeven; omega
  have hnorm : normSnd xs + K * S = N * L := by
    have hn := pointPairs_norm_balance D a ps
    change normSnd xs + K * S = energy D es + a * mixed es at hn
    rw [hE, hM] at hn
    dsimp [L]
    grind
  have heval : differenceNorm K xs = N * L := by
    have hev := iEval_eq_of_coeffEq a (scale N (family m H)) (sumSquares ps) hsos
    rw [iEval_scale, iEval_family_at_zero m a H hH] at hev
    have hd := pointPairs_differenceNorm D a ps
    change differenceNorm K xs = iEval a (sumSquares ps) at hd
    exact hd.trans hev.symm
  have hb := point_barrier K N L S xs hK hN hL hS hSeven hnorm heval
  have hparity : N = 2 * crossSum es := hM.symm.trans (mixed_even es)
  exact ⟨⟨crossSum es, hparity⟩, hb.1, hb.2⟩

end IntegralSosIntegerZero25

#print axioms IntegralSosIntegerZero25.iEval_eq_of_coeffEq
#print axioms IntegralSosIntegerZero25.iEval_mul
#print axioms IntegralSosIntegerZero25.pointEval_identity
#print axioms IntegralSosIntegerZero25.pointPairs_differenceNorm
#print axioms IntegralSosIntegerZero25.integer_zero_multiplier_barrier
