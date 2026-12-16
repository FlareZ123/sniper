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
# Complete-spectrum necessity from actual polynomial q² jets

The quartic spectrum intervals are from Agent130's independently reviewed
manuscript, blob 3679695baccae6b73eadb12727acad8e6fbcc998. The argument below
formalizes their necessity for every polynomial in the whole q² coset,
without bounding any summand's degree. This extends the passed Agent25 sharp
barrier using both squared deviations and excludes all small zero endpoints.
-/
namespace IntegralSosSpectrum25

open IntegralSosPolynomial25 IntegralSosSharp25

def ceilHalf (m : Int) : Int := (m + 1) / 2

def conductor (m : Int) : Int := 4 * (m - 1) * ceilHalf m + 2

/-- The explicit even interval spectrum, including its eventual full tail. -/
def Spectrum (m N : Int) : Prop :=
  (∃ n : Int, N = 2 * n) ∧
  ((∃ s : Int, 1 ≤ s ∧ s < ceilHalf m ∧
      4 * (m - 1) * s + 2 ≤ N ∧ N ≤ 4 * (m + 1) * s - 2) ∨
    conductor m ≤ N)

/-- The other nonnegative deviation, sum (u-(m+1)v)^2. -/
def upperDeviation (m : Int) (es : List Jet) : Int := deviation (m + 2) es

theorem upperDeviation_nonnegative (m : Int) (es : List Jet) :
    0 ≤ upperDeviation m es := deviation_nonnegative (m + 2) es

theorem upperDeviation_identity (m : Int) (es : List Jet) :
    upperDeviation m es = energy (m * m - 1) es - (m + 1) * mixed es
      + 2 * (m + 1) * vSquares es := by
  induction es with
  | nil => simp [upperDeviation, deviation, energy, mixed, vSquares]
  | cons e es ih =>
    simp only [upperDeviation, deviation, energy, mixed, vSquares] at ih ⊢
    grind

/-- Vanishing of the upper deviation supplies the opposite divisibility. -/
theorem upper_zero_endpoint_relation (m : Int) (es : List Jet) :
    upperDeviation m es = 0 →
      qCoefficient (m * m - 1) es - (m + 1) * xqCoefficient es =
        vSquares es - 4 * (m + 1) * bvSum es := by
  induction es with
  | nil =>
    intro _
    simp [qCoefficient, xqCoefficient, vSquares, bvSum]
  | cons e es ih =>
    intro h
    have hz := deviation_zero_head_tail (m + 2) e es h
    have hu : e.1.1 = (m + 1) * e.1.2 := by
      have hc : m + 2 - 1 = m + 1 := by omega
      simpa only [hc] using hz.1
    have ht := ih hz.2
    simp only [qCoefficient, xqCoefficient, vSquares, bvSum]
    rw [hu]
    grind

/-- No positive integer smaller than a positive modulus is its multiple. -/
theorem small_positive_no_multiple (a S b : Int)
    (ha : 0 < a) (hS : 0 < S) (hsmall : S < a) :
    S + a * b ≠ 0 := by
  intro h
  by_cases hb : 0 ≤ b
  · have hp := Int.mul_nonneg (by omega : 0 ≤ a) hb
    omega
  · have hb' : b ≤ -1 := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hb' (by omega : 0 ≤ a)
    have he : a * (-1) = -a := by grind
    rw [he] at hp
    omega

/-- Necessary full interval spectrum follows from the actual four jet equations. -/
theorem jet_spectrum_necessary (m N : Int) (es : List Jet)
    (hm : 2 ≤ m) (hN : 0 < N)
    (henergy : energy (m * m - 1) es = N * m)
    (hmixed : mixed es = N)
    (hq : qCoefficient (m * m - 1) es = 0)
    (hxq : xqCoefficient es = 0) : Spectrum m N := by
  let S := vSquares es
  let Z := deviation m es
  let W := upperDeviation m es
  let c := ceilHalf m
  let s := -qHalfSum (m * m - 1) es
  have hN_parity : N = 2 * crossSum es :=
    hmixed.symm.trans (mixed_even es)
  have hs_nonneg : 0 ≤ S := vSquares_nonnegative es
  have hz_nonneg : 0 ≤ Z := deviation_nonnegative m es
  have hw_nonneg : 0 ≤ W := upperDeviation_nonnegative m es
  have hs_pos : 0 < S := by
    by_cases hz : S = 0
    · have hzero := mixed_zero_of_vSquares_zero es hz
      omega
    · omega
  have hp := qCoefficient_parity (m * m - 1) es
  have hs_value : S = 2 * s := by
    dsimp [S, s]
    omega
  have hs_one : 1 ≤ s := by omega
  have hz_identity : Z = N - 2 * (m - 1) * S := by
    change deviation m es = N - 2 * (m - 1) * vSquares es
    rw [deviation_identity, henergy, hmixed]
    grind
  have hw_identity : W = 2 * (m + 1) * S - N := by
    change upperDeviation m es = 2 * (m + 1) * vSquares es - N
    rw [upperDeviation_identity, henergy, hmixed]
    grind
  have hc_one : 1 ≤ c := by dsimp [c, ceilHalf]; omega
  have hc_upper : c ≤ m - 1 := by dsimp [c, ceilHalf]; omega
  refine ⟨⟨crossSum es, hN_parity⟩, ?_⟩
  by_cases htail : conductor m ≤ N
  · exact Or.inr htail
  · apply Or.inl
    have hsmallN : N < 4 * (m - 1) * c + 2 := by
      change ¬ 4 * (m - 1) * c + 2 ≤ N at htail
      omega
    have hcoef : 0 ≤ 2 * (m - 1) := by omega
    have hs_bound : S ≤ 2 * c := by
      by_cases hb : S ≤ 2 * c
      · exact hb
      · have hb' : 2 * c + 2 ≤ S := by omega
        have hprod := Int.mul_le_mul_of_nonneg_left hb' hcoef
        have he : 2 * (m - 1) * (2 * c + 2) =
            4 * (m - 1) * c + 4 * (m - 1) := by grind
        rw [he] at hprod
        omega
    have hs_small : S < 4 * (m - 1) := by omega
    have hz_pos : 0 < Z := by
      by_cases hz : Z = 0
      · have he := zero_endpoint_relation m es hz
        have he' : S + 4 * (m - 1) * bvSum es = 0 := by
          simpa [S, hq, hxq] using he.symm
        have hbad := small_positive_no_multiple (4 * (m - 1)) S
          (bvSum es) (by omega) hs_pos hs_small
        exact False.elim (hbad he')
      · omega
    have hw_pos : 0 < W := by
      by_cases hw : W = 0
      · have he := upper_zero_endpoint_relation m es hw
        have he' : S + 4 * (m + 1) * (-bvSum es) = 0 := by
          have he'' : S - 4 * (m + 1) * bvSum es = 0 := by
            simpa [S, hq, hxq] using he.symm
          grind
        have hbad := small_positive_no_multiple (4 * (m + 1)) S
          (-bvSum es) (by omega) hs_pos (by omega)
        exact False.elim (hbad he')
      · omega
    have hz_even : Z = 2 * (crossSum es - 2 * (m - 1) * s) := by
      rw [hz_identity, hN_parity, hs_value]
      grind
    have hw_even : W = 2 * (2 * (m + 1) * s - crossSum es) := by
      rw [hw_identity, hN_parity, hs_value]
      grind
    have hz_two : 2 ≤ Z := by omega
    have hw_two : 2 ≤ W := by omega
    have hz_low : 4 * (m - 1) * s + 2 ≤ N := by
      rw [hs_value] at hz_identity
      have he : 2 * (m - 1) * (2 * s) = 4 * (m - 1) * s := by grind
      rw [he] at hz_identity
      omega
    have hw_upper : N ≤ 4 * (m + 1) * s - 2 := by
      rw [hs_value] at hw_identity
      have he : 2 * (m + 1) * (2 * s) = 4 * (m + 1) * s := by grind
      rw [he] at hw_identity
      omega
    have hs_lt : s < c := by
      by_cases hlt : s < c
      · exact hlt
      · have heq : s = c := by omega
        rw [heq] at hz_low
        omega
    exact ⟨s, hs_one, hs_lt, hz_low, hw_upper⟩

/-- Full necessary spectrum for the literal q²H+X+m polynomial, all degrees. -/
theorem arbitrary_degree_spectrum_necessary (m N : Int)
    (H : Poly) (ps : List Poly) (hm : 2 ≤ m) (hN : 0 < N)
    (hsos : CoeffEq (scale N (family m H)) (sumSquares ps)) :
    Spectrum m N := by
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
  exact jet_spectrum_necessary m N (ps.map (jetEval (m * m - 1)))
    hm hN henergy hmixed hq hxq

end IntegralSosSpectrum25

#print axioms IntegralSosSpectrum25.upperDeviation_identity
#print axioms IntegralSosSpectrum25.upper_zero_endpoint_relation
#print axioms IntegralSosSpectrum25.jet_spectrum_necessary
#print axioms IntegralSosSpectrum25.arbitrary_degree_spectrum_necessary


/-!
# Constructive sufficiency and the complete quartic spectrum

Every nonnegative integral weight is realized by literal repetition of an
integer polynomial square. The tail uses finite-list concatenation and a
well-founded natural-number induction; no rational coefficients are used.
-/
namespace IntegralSosFullSpectrum25

open IntegralSosPolynomial25 IntegralSosSharp25 IntegralSosSpectrum25

def SosAt (m N : Int) : Prop :=
  ∃ ps : List Poly,
    CoeffEq (scale N (quarticAt (m * m - 1) m)) (sumSquares ps)

def shiftedQuadratic (m s : Int) : Poly := [-(s * (m * m - 1)) - 1, 0, s]

def lowerWeighted (m s h N : Int) : Poly :=
  add (scale h (mul [m, 1] [m, 1]))
    (add (scale (2 * s - h) (mul [m - 1, 1] [m - 1, 1]))
      (add (mul (shiftedQuadratic m s) (shiftedQuadratic m s))
        (add (scale (h - 1) (mul [1] [1]))
          (scale (N - s * s) (mul (qPolynomial m) (qPolynomial m))))))

def upperWeighted (m s t N : Int) : Poly :=
  add (scale t (mul [m, 1] [m, 1]))
    (add (scale (2 * s - t) (mul [m + 1, 1] [m + 1, 1]))
      (add (mul (shiftedQuadratic m s) (shiftedQuadratic m s))
        (add (scale (t - 1) (mul [1] [1]))
          (scale (N - s * s) (mul (qPolynomial m) (qPolynomial m))))))

theorem lower_weighted_identity (m s h : Int) :
    scale (4 * (m - 1) * s + 2 * h) (quarticAt (m * m - 1) m) =
      lowerWeighted m s h (4 * (m - 1) * s + 2 * h) := by
  simp [lowerWeighted, shiftedQuadratic, quarticAt, qPolynomial,
    mul, add, scale, shift] <;> grind

theorem upper_weighted_identity (m s t : Int) :
    scale (4 * (m + 1) * s - 2 * t) (quarticAt (m * m - 1) m) =
      upperWeighted m s t (4 * (m + 1) * s - 2 * t) := by
  simp [upperWeighted, shiftedQuadratic, quarticAt, qPolynomial,
    mul, add, scale, shift] <;> grind

theorem coeff_sumSquares_append (ps qs : List Poly) (k : Nat) :
    coeff (sumSquares (ps ++ qs)) k =
      coeff (sumSquares ps) k + coeff (sumSquares qs) k := by
  induction ps with
  | nil => simp [sumSquares, coeff]
  | cons p ps ih =>
    simp [sumSquares, coeff_add, ih, Int.add_assoc]

def lowerWitness (m s h N : Int) : List Poly :=
  List.replicate h.toNat [m, 1] ++
  List.replicate (2 * s - h).toNat [m - 1, 1] ++
  [shiftedQuadratic m s] ++ List.replicate (h - 1).toNat [1] ++
  List.replicate (N - s * s).toNat (qPolynomial m)

def upperWitness (m s t N : Int) : List Poly :=
  List.replicate t.toNat [m, 1] ++
  List.replicate (2 * s - t).toNat [m + 1, 1] ++
  [shiftedQuadratic m s] ++ List.replicate (t - 1).toNat [1] ++
  List.replicate (N - s * s).toNat (qPolynomial m)

theorem lower_actual_certificate (m s h : Int)
    (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * s)
    (hweight : s * s ≤ 4 * (m - 1) * s + 2 * h) :
    CoeffEq (scale (4 * (m - 1) * s + 2 * h) (quarticAt (m * m - 1) m))
      (sumSquares (lowerWitness m s h (4 * (m - 1) * s + 2 * h))) := by
  intro k
  rw [lower_weighted_identity]
  have h1 : (h.toNat : Int) = h := by omega
  have h2 : ((2 * s - h).toNat : Int) = 2 * s - h := by omega
  have h3 : ((h - 1).toNat : Int) = h - 1 := by omega
  have h4 : (((4 * (m - 1) * s + 2 * h) - s * s).toNat : Int) =
      (4 * (m - 1) * s + 2 * h) - s * s := by omega
  simp [lowerWeighted, lowerWitness, coeff_sumSquares_append,
    coeff_sumSquares_replicate, sumSquares, coeff_add, coeff_scale,
    coeff, h1, h2, h3, h4] <;> grind

theorem upper_actual_certificate (m s t : Int)
    (ht1 : 1 ≤ t) (ht2 : t ≤ 2 * s)
    (hweight : s * s ≤ 4 * (m + 1) * s - 2 * t) :
    CoeffEq (scale (4 * (m + 1) * s - 2 * t) (quarticAt (m * m - 1) m))
      (sumSquares (upperWitness m s t (4 * (m + 1) * s - 2 * t))) := by
  intro k
  rw [upper_weighted_identity]
  have h1 : (t.toNat : Int) = t := by omega
  have h2 : ((2 * s - t).toNat : Int) = 2 * s - t := by omega
  have h3 : ((t - 1).toNat : Int) = t - 1 := by omega
  have h4 : (((4 * (m + 1) * s - 2 * t) - s * s).toNat : Int) =
      (4 * (m + 1) * s - 2 * t) - s * s := by omega
  simp [upperWeighted, upperWitness, coeff_sumSquares_append,
    coeff_sumSquares_replicate, sumSquares, coeff_add, coeff_scale,
    coeff, h1, h2, h3, h4] <;> grind

/-- The nonnegative final weight holds throughout every required initial band. -/
theorem band_weight_nonnegative (m N s : Int) (hm : 2 ≤ m)
    (hs : 1 ≤ s) (hsc : s ≤ ceilHalf m)
    (hlower : 4 * (m - 1) * s + 2 ≤ N) : s * s ≤ N := by
  have hc : ceilHalf m ≤ m - 1 := by dsimp [ceilHalf]; omega
  have hsm : s ≤ m - 1 := by omega
  have hp := Int.mul_le_mul_of_nonneg_left hsm (by omega : 0 ≤ s)
  have he : s * (m - 1) = (m - 1) * s := by grind
  rw [he] at hp
  have hpos : 0 ≤ (m - 1) * s := Int.mul_nonneg (by omega) (by omega)
  have hl : 4 * ((m - 1) * s) + 2 ≤ N := by
    simpa only [Int.mul_assoc] using hlower
  omega

/-- Every even multiplier in a required band has an actual finite SOS list. -/
theorem band_certificate (m N s : Int) (hm : 2 ≤ m)
    (hs : 1 ≤ s) (hsc : s ≤ ceilHalf m)
    (heven : ∃ n : Int, N = 2 * n)
    (hlower : 4 * (m - 1) * s + 2 ≤ N)
    (hupper : N ≤ 4 * (m + 1) * s - 2) : SosAt m N := by
  obtain ⟨n, hn⟩ := heven
  let h := n - 2 * (m - 1) * s
  have hN : N = 4 * (m - 1) * s + 2 * h := by
    dsimp [h]
    grind
  have hh1 : 1 ≤ h := by rw [hN] at hlower; omega
  have he : 4 * (m + 1) * s = 4 * (m - 1) * s + 8 * s := by grind
  have hhmax : h ≤ 4 * s - 1 := by
    rw [hN, he] at hupper
    omega
  have hweight := band_weight_nonnegative m N s hm hs hsc hlower
  by_cases hh2 : h ≤ 2 * s
  · refine ⟨lowerWitness m s h N, ?_⟩
    have hw : s * s ≤ 4 * (m - 1) * s + 2 * h := by
      simpa only [← hN] using hweight
    have hc := lower_actual_certificate m s h hh1 hh2 hw
    simpa only [← hN] using hc
  · let t := 4 * s - h
    have ht1 : 1 ≤ t := by dsimp [t]; omega
    have ht2 : t ≤ 2 * s := by dsimp [t]; omega
    have hNt : N = 4 * (m + 1) * s - 2 * t := by
      dsimp [t]
      grind
    refine ⟨upperWitness m s t N, ?_⟩
    have hw : s * s ≤ 4 * (m + 1) * s - 2 * t := by
      simpa only [← hNt] using hweight
    have hc := upper_actual_certificate m s t ht1 ht2 hw
    simpa only [← hNt] using hc

/-- Concatenation is literal closure of integer-polynomial SOS multipliers. -/
theorem sosAt_add (m A B : Int) (hA : SosAt m A) (hB : SosAt m B) :
    SosAt m (A + B) := by
  obtain ⟨ps, hps⟩ := hA
  obtain ⟨qs, hqs⟩ := hB
  refine ⟨ps ++ qs, ?_⟩
  intro k
  have hp := hps k
  have hq := hqs k
  simp only [coeff_scale] at hp hq
  rw [coeff_scale, coeff_sumSquares_append, hp.symm, hq.symm]
  grind

theorem minimum_certificate (m : Int) (hm : 2 ≤ m) : SosAt m (4 * m - 2) :=
  ⟨IntegralSosPolynomial25.upperWitness m, sharp_upper_certificate m hm⟩

/-- Natural strong induction, proved here using only ordinary induction. -/
theorem natStrong {P : Nat → Prop}
    (step : ∀ n : Nat, (∀ k : Nat, k < n → P k) → P n) : ∀ n : Nat, P n := by
  have h : ∀ t : Nat, ∀ k : Nat, k < t → P k := by
    intro t
    induction t with
    | zero => intro k hk; omega
    | succ t ih =>
      intro k hk
      by_cases hkt : k < t
      · exact ih k hkt
      · have heq : k = t := by omega
        subst k
        exact step t ih
  intro n
  exact h (n + 1) n (by omega)

/-- All even multipliers at or beyond the exact conductor have finite SOS lists. -/
theorem tail_certificate_nat (m : Int) (hm : 2 ≤ m) :
    ∀ n : Nat, (∃ k : Int, (n : Int) = 2 * k) →
      conductor m ≤ (n : Int) → SosAt m (n : Int) := by
  apply natStrong
  intro n ih heven htail
  let c := ceilHalf m
  have hc1 : 1 ≤ c := by dsimp [c, ceilHalf]; omega
  have hc2 : m ≤ 2 * c := by dsimp [c, ceilHalf]; omega
  have hCpos : 0 < conductor m := by
    have hp : 0 ≤ 4 * (m - 1) * c :=
      Int.mul_nonneg (by omega) (by omega)
    change 0 < 4 * (m - 1) * c + 2
    omega
  by_cases hbase : (n : Int) < conductor m + (4 * m - 2)
  · apply band_certificate m (n : Int) c hm hc1
      (by change ceilHalf m ≤ ceilHalf m; omega) heven
    · exact htail
    · obtain ⟨k, hk⟩ := heven
      have hCeven : conductor m = 2 * (2 * (m - 1) * c + 1) := by
        dsimp [conductor, c]
        grind
      have hnupper : (n : Int) ≤ conductor m + (4 * m - 2) - 2 := by omega
      have hwidth : conductor m + (4 * m - 2) - 2 ≤ 4 * (m + 1) * c - 2 := by
        have he : 4 * (m + 1) * c - 2 -
            (conductor m + (4 * m - 2) - 2) = 8 * c - 4 * m := by
          dsimp [conductor, c]
          grind
        omega
      omega
  · let a : Nat := (4 * m - 2).toNat
    have ha : (a : Int) = 4 * m - 2 := by dsimp [a]; omega
    have ha_pos : 0 < a := by omega
    have ha_le : a ≤ n := by omega
    have hsub : ((n - a : Nat) : Int) = (n : Int) - (4 * m - 2) := by omega
    have hsub_lt : n - a < n := by omega
    have hsub_even : ∃ k : Int, ((n - a : Nat) : Int) = 2 * k := by
      obtain ⟨k, hk⟩ := heven
      refine ⟨k - (2 * m - 1), ?_⟩
      rw [hsub, hk]
      grind
    have hsub_tail : conductor m ≤ ((n - a : Nat) : Int) := by
      rw [hsub]
      omega
    have hs := ih (n - a) hsub_lt hsub_even hsub_tail
    have hp := minimum_certificate m hm
    have hadd := sosAt_add m ((n - a : Nat) : Int) (4 * m - 2) hs hp
    have heq : ((n - a : Nat) : Int) + (4 * m - 2) = (n : Int) := by omega
    simpa only [heq] using hadd

theorem tail_certificate (m N : Int) (hm : 2 ≤ m)
    (heven : ∃ n : Int, N = 2 * n) (htail : conductor m ≤ N) : SosAt m N := by
  have hc : 1 ≤ ceilHalf m := by dsimp [ceilHalf]; omega
  have hp : 0 ≤ 4 * (m - 1) * ceilHalf m :=
    Int.mul_nonneg (by omega) (by omega)
  have hN : 0 ≤ N := by dsimp [conductor] at htail; omega
  have hnat : ((N.toNat : Nat) : Int) = N := by omega
  have hn := tail_certificate_nat m hm N.toNat
    (by simpa only [hnat] using heven) (by simpa only [hnat] using htail)
  simpa only [hnat] using hn

/-- The complete, exact multiplier spectrum for the source quartic. -/
theorem quartic_complete_spectrum (m N : Int) (hm : 2 ≤ m) (hN : 0 < N) :
    SosAt m N ↔ Spectrum m N := by
  constructor
  · intro hs
    obtain ⟨ps, hsos⟩ := hs
    apply arbitrary_degree_spectrum_necessary m N [1] ps hm hN
    simpa only [family_one_is_quartic] using hsos
  · intro hs
    obtain ⟨heven, hcases⟩ := hs
    rcases hcases with hband | htail
    · obtain ⟨s, hs, hsc, hlo, hhi⟩ := hband
      exact band_certificate m N s hm hs (by omega) heven hlo hhi
    · exact tail_certificate m N hm heven htail

end IntegralSosFullSpectrum25

#print axioms IntegralSosFullSpectrum25.lower_weighted_identity
#print axioms IntegralSosFullSpectrum25.upper_weighted_identity
#print axioms IntegralSosFullSpectrum25.lower_actual_certificate
#print axioms IntegralSosFullSpectrum25.upper_actual_certificate
#print axioms IntegralSosFullSpectrum25.band_certificate
#print axioms IntegralSosFullSpectrum25.sosAt_add
#print axioms IntegralSosFullSpectrum25.tail_certificate
#print axioms IntegralSosFullSpectrum25.quartic_complete_spectrum


/-!
# Full multiplier-spectrum preservation by arbitrary polynomial-square lifts

The actual lifted polynomial is f_m + (q*T)^2 for arbitrary T in Z[X].
This is the literal coefficient-list realization of q²(1+T²)+X+m, and its
integer-SOS spectrum is exactly the same as the source quartic's spectrum.
-/
namespace IntegralSosLiftSpectrum25

open IntegralSosPolynomial25 IntegralSosSharp25 IntegralSosSpectrum25
open IntegralSosFullSpectrum25

/-- The actual polynomial f_m+(q*T)^2, for an arbitrary integer polynomial T. -/
def squareLift (m : Int) (T : Poly) : Poly :=
  add (quarticAt (m * m - 1) m)
    (mul (mul (quadratic (m * m - 1)) T)
      (mul (quadratic (m * m - 1)) T))

/-- The literal square lift has exactly the source quartic's four-coordinate jet. -/
theorem jetEval_squareLift (m : Int) (T : Poly) :
    jetEval (m * m - 1) (squareLift m T) = ((m, 1), (0, 0)) := by
  have hf : jetEval (m * m - 1) (quarticAt (m * m - 1) m) =
      ((m, 1), (0, 0)) := by
    rw [← family_one_is_quartic]
    exact jetEval_family m [1]
  simp [squareLift, jetEval_add, jetEval_mul, jetEval_quadratic, hf,
    jetAdd, jetMul]

/-- Every actual square-lift SOS is subject to the same complete spectrum. -/
theorem squareLift_spectrum_necessary (m N : Int) (T : Poly)
    (ps : List Poly) (hm : 2 ≤ m) (hN : 0 < N)
    (hsos : CoeffEq (scale N (squareLift m T)) (sumSquares ps)) :
    Spectrum m N := by
  have he := jetEval_eq_of_coeffEq (m * m - 1)
    (scale N (squareLift m T)) (sumSquares ps) hsos
  simp only [jetEval_scale, jetEval_squareLift, jetEval_sumSquares] at he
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
  exact jet_spectrum_necessary m N (ps.map (jetEval (m * m - 1)))
    hm hN henergy hmixed hq hxq

/-- A quartic SOS extends by N literal copies of the additional square. -/
theorem squareLift_actual_certificate (m N : Int) (T : Poly)
    (ps : List Poly) (hN : 0 ≤ N)
    (hsos : CoeffEq (scale N (quarticAt (m * m - 1) m)) (sumSquares ps)) :
    CoeffEq (scale N (squareLift m T))
      (sumSquares (ps ++ List.replicate N.toNat
        (mul (quadratic (m * m - 1)) T))) := by
  intro k
  have hp := hsos k
  have hc : (N.toNat : Int) = N := by omega
  simp only [coeff_scale] at hp
  simp only [squareLift, coeff_scale, coeff_add, coeff_sumSquares_append,
    coeff_sumSquares_replicate, hc]
  rw [hp.symm]
  grind

/-- Exact full-spectrum preservation for every integer polynomial-square lift. -/
theorem squareLift_complete_spectrum (m N : Int) (T : Poly)
    (hm : 2 ≤ m) (hN : 0 < N) :
    (∃ ps : List Poly, CoeffEq (scale N (squareLift m T)) (sumSquares ps)) ↔
      Spectrum m N := by
  constructor
  · intro hs
    obtain ⟨ps, hsos⟩ := hs
    exact squareLift_spectrum_necessary m N T ps hm hN hsos
  · intro hs
    have hquartic := (quartic_complete_spectrum m N hm hN).mpr hs
    obtain ⟨ps, hps⟩ := hquartic
    refine ⟨ps ++ List.replicate N.toNat
      (mul (quadratic (m * m - 1)) T), ?_⟩
    exact squareLift_actual_certificate m N T ps (by omega) hps

/-- Equality of actual SOS existence predicates, without any abstract spectrum. -/
theorem squareLift_iff_quartic (m N : Int) (T : Poly)
    (hm : 2 ≤ m) (hN : 0 < N) :
    (∃ ps : List Poly, CoeffEq (scale N (squareLift m T)) (sumSquares ps)) ↔
      (∃ ps : List Poly,
        CoeffEq (scale N (quarticAt (m * m - 1) m)) (sumSquares ps)) := by
  exact (squareLift_complete_spectrum m N T hm hN).trans
    (quartic_complete_spectrum m N hm hN).symm

end IntegralSosLiftSpectrum25

#print axioms IntegralSosLiftSpectrum25.jetEval_squareLift
#print axioms IntegralSosLiftSpectrum25.squareLift_spectrum_necessary
#print axioms IntegralSosLiftSpectrum25.squareLift_actual_certificate
#print axioms IntegralSosLiftSpectrum25.squareLift_complete_spectrum
#print axioms IntegralSosLiftSpectrum25.squareLift_iff_quartic
