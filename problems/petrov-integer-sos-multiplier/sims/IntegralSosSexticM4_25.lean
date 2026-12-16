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



/-! Degree bounds derived from actual polynomial SOS identities. -/
namespace IntegralSosDegree25
open IntegralSosPolynomial25

def Bound (p : Poly) (d : Nat) : Prop := ∀ n : Nat, d < n → coeff p n = 0

def AllBound : List Poly → Nat → Prop
  | [], _ => True
  | p :: ps, d => Bound p d ∧ AllBound ps d

def AllZeroAt : List Poly → Nat → Prop
  | [], _ => True
  | p :: ps, d => coeff p d = 0 ∧ AllZeroAt ps d

def topSquares (d : Nat) : List Poly → Int
  | [] => 0
  | p :: ps => coeff p d * coeff p d + topSquares d ps

def lengthBudget : List Poly → Nat
  | [] => 0
  | p :: ps => p.length + lengthBudget ps

theorem coeff_zero_after_length (p : Poly) (n : Nat) (h : p.length ≤ n) :
    coeff p n = 0 := by
  induction p generalizing n with
  | nil => rfl
  | cons a p ih =>
    cases n with
    | zero => simp at h
    | succ n =>
      change coeff p n = 0
      exact ih n (by simpa using h)

theorem allBound_mono (ps : List Poly) (a b : Nat) (hab : a ≤ b) :
    AllBound ps a → AllBound ps b := by
  induction ps with
  | nil => intro _; trivial
  | cons p ps ih =>
    intro h
    constructor
    · intro n hn
      exact h.1 n (by omega)
    · exact ih h.2

theorem allBound_lengthBudget (ps : List Poly) : AllBound ps (lengthBudget ps) := by
  induction ps with
  | nil => trivial
  | cons p ps ih =>
    constructor
    · intro n hn
      apply coeff_zero_after_length
      change p.length + lengthBudget ps < n at hn
      omega
    · apply allBound_mono ps (lengthBudget ps) (p.length + lengthBudget ps) (by omega)
      exact ih

theorem cauchy_zero_left (p q : Poly) (n : Nat)
    (hp : ∀ k : Nat, coeff p k = 0) : cauchyCoeff p q n = 0 := by
  induction p generalizing n with
  | nil => rfl
  | cons a p ih =>
    have ha : a = 0 := hp 0
    have ht : ∀ k : Nat, coeff p k = 0 := fun k => hp (k + 1)
    cases n with
    | zero => simp [cauchyCoeff, ha]
    | succ n => simp [cauchyCoeff, ha, ih n ht]

theorem cauchy_top (d e : Nat) (p q : Poly)
    (hp : Bound p d) (hq : Bound q e) :
    cauchyCoeff p q (d + e) = coeff p d * coeff q e := by
  induction d generalizing p with
  | zero =>
    cases p with
    | nil => simp [cauchyCoeff, coeff]
    | cons a p =>
      have ht : ∀ k : Nat, coeff p k = 0 := by
        intro k
        exact hp (k + 1) (by omega)
      cases e with
      | zero => rfl
      | succ e =>
        have hz := cauchy_zero_left p q e ht
        simp [cauchyCoeff, coeff, hz]
  | succ d ih =>
    cases p with
    | nil => simp [cauchyCoeff, coeff]
    | cons a p =>
      have ht : Bound p d := by
        intro k hk
        exact hp (k + 1) (by omega)
      have hqz : coeff q (d + e + 1) = 0 := hq (d + e + 1) (by omega)
      have hi := ih p ht
      have he : d + 1 + e = (d + e) + 1 := by omega
      rw [he]
      simp only [cauchyCoeff, coeff]
      rw [hqz, hi]
      simp

theorem coeff_sumSquares_top (ps : List Poly) (d : Nat)
    (hb : AllBound ps d) :
    coeff (sumSquares ps) (d + d) = topSquares d ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [sumSquares, coeff_add, coeff_mul, topSquares]
    rw [cauchy_top d d p p hb.1 hb.1, ih hb.2]

theorem topSquares_nonnegative (d : Nat) (ps : List Poly) :
    0 ≤ topSquares d ps := by
  induction ps with
  | nil => simp [topSquares]
  | cons p ps ih =>
    have hp := IntegralSosObstruction130.square_nonnegative (coeff p d)
    change 0 ≤ coeff p d * coeff p d + topSquares d ps
    omega

theorem allZeroAt_of_topSquares_zero (d : Nat) (ps : List Poly)
    (hz : topSquares d ps = 0) : AllZeroAt ps d := by
  induction ps with
  | nil => trivial
  | cons p ps ih =>
    have hp := IntegralSosObstruction130.square_nonnegative (coeff p d)
    have ht := topSquares_nonnegative d ps
    change coeff p d * coeff p d + topSquares d ps = 0 at hz
    have hpz : coeff p d = 0 := by
      by_cases h : coeff p d = 0
      · exact h
      · have hp1 := IntegralSosObstruction130.square_at_least_one (coeff p d) h
        omega
    have htz : topSquares d ps = 0 := by omega
    exact ⟨hpz, ih htz⟩

theorem lower_allBound (ps : List Poly) (d : Nat)
    (hb : AllBound ps (d + 1)) (hz : AllZeroAt ps (d + 1)) : AllBound ps d := by
  induction ps with
  | nil => trivial
  | cons p ps ih =>
    constructor
    · intro n hn
      by_cases h : d + 1 < n
      · exact hb.1 n h
      · have heq : n = d + 1 := by omega
        rw [heq]
        exact hz.1
    · exact ih hb.2 hz.2

/-- No cancellation of the highest coefficients of integer polynomial squares. -/
theorem sos_degree_bound (ps : List Poly) (d : Nat)
    (hs : Bound (sumSquares ps) (d + d)) : AllBound ps d := by
  have descend : ∀ b : Nat, AllBound ps b → AllBound ps d := by
    intro b
    induction b with
    | zero =>
      intro hb
      exact allBound_mono ps 0 d (by omega) hb
    | succ b ih =>
      intro hb
      by_cases hbd : b + 1 ≤ d
      · exact allBound_mono ps (b + 1) d hbd hb
      · have hs0 : coeff (sumSquares ps) ((b + 1) + (b + 1)) = 0 :=
          hs ((b + 1) + (b + 1)) (by omega)
        have ht := coeff_sumSquares_top ps (b + 1) hb
        have hz := allZeroAt_of_topSquares_zero (b + 1) ps (ht.symm.trans hs0)
        exact ih (lower_allBound ps b hb hz)
  exact descend (lengthBudget ps) (allBound_lengthBudget ps)

/-- Any literal degree-at-most-2d polynomial SOS has degree-at-most-d summands. -/
theorem sos_degree_bound_of_identity (F : Poly) (ps : List Poly) (N : Int)
    (d : Nat) (hF : Bound F (d + d))
    (hsos : CoeffEq (scale N F) (sumSquares ps)) : AllBound ps d := by
  apply sos_degree_bound ps d
  intro n hn
  have he := hsos n
  rw [coeff_scale, hF n hn] at he
  simpa using he.symm

end IntegralSosDegree25

#print axioms IntegralSosDegree25.cauchy_top
#print axioms IntegralSosDegree25.sos_degree_bound
#print axioms IntegralSosDegree25.sos_degree_bound_of_identity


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
# Jet-to-scalar bridge for the sextic bounds

Append this source after IntegralSosSharp25.lean and SexticArithmetic25.lean.
It uses their actual finite-list definitions and proved Cauchy theorem.
The final theorem here takes four jet-coordinate equations. The separate
polynomial source derives all four from the unrestricted SOS identity.
-/

namespace IntegralSosSextic25

open IntegralSosSharp25

def aSquares : List Jet → Int
  | [] => 0
  | e :: es => e.2.1 * e.2.1 + aSquares es

def uSquares : List Jet → Int
  | [] => 0
  | e :: es => e.1.1 * e.1.1 + uSquares es

def auSum : List Jet → Int
  | [] => 0
  | e :: es => e.2.1 * e.1.1 + auSum es

def auPairs : List Jet → List (Int × Int)
  | [] => []
  | e :: es => (e.2.1, e.1.1) :: auPairs es

def upperDeviation (m : Int) : List Jet → Int
  | [] => 0
  | e :: es =>
      (e.1.1 - (m + 1) * e.1.2) * (e.1.1 - (m + 1) * e.1.2) +
        upperDeviation m es

theorem aSquares_nonnegative (es : List Jet) : 0 ≤ aSquares es := by
  induction es with
  | nil => simp [aSquares]
  | cons e es ih =>
    have ha := IntegralSosSexticArithmetic25.square_nonnegative e.2.1
    change 0 ≤ e.2.1 * e.2.1 + aSquares es
    omega

theorem auSum_zero_of_aSquares_zero (es : List Jet) :
    aSquares es = 0 → auSum es = 0 := by
  induction es with
  | nil =>
    intro _
    rfl
  | cons e es ih =>
    intro h
    have ha0 := IntegralSosSexticArithmetic25.square_nonnegative e.2.1
    have ht0 := aSquares_nonnegative es
    change e.2.1 * e.2.1 + aSquares es = 0 at h
    have ha : e.2.1 = 0 := by
      by_cases he : e.2.1 = 0
      · exact he
      · have hp := IntegralSosObstruction130.square_at_least_one e.2.1 he
        omega
    have ht : aSquares es = 0 := by omega
    have htail := ih ht
    simp [auSum, ha, htail]

theorem normFst_auPairs (es : List Jet) :
    IntegralSosSexticArithmetic25.normFst (auPairs es) = aSquares es := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [auPairs, IntegralSosSexticArithmetic25.normFst, aSquares, ih]

theorem normSnd_auPairs (es : List Jet) :
    IntegralSosSexticArithmetic25.normSnd (auPairs es) = uSquares es := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [auPairs, IntegralSosSexticArithmetic25.normSnd, uSquares, ih]

theorem dot_auPairs (es : List Jet) :
    IntegralSosSexticArithmetic25.dot (auPairs es) = auSum es := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [auPairs, IntegralSosSexticArithmetic25.dot, auSum, ih]

theorem energy_identity (D : Int) (es : List Jet) :
    energy D es = uSquares es + D * vSquares es := by
  induction es with
  | nil => simp [energy, uSquares, vSquares]
  | cons e es ih =>
    simp only [energy, uSquares, vSquares]
    rw [ih]
    grind

theorem qCoefficient_identity (D : Int) (es : List Jet) :
    qCoefficient D es = vSquares es + 2 * auSum es + 2 * D * bvSum es := by
  induction es with
  | nil => simp [qCoefficient, vSquares, auSum, bvSum]
  | cons e es ih =>
    simp only [qCoefficient, vSquares, auSum, bvSum]
    rw [ih]
    grind

theorem upperDeviation_nonnegative (m : Int) (es : List Jet) :
    0 ≤ upperDeviation m es := by
  induction es with
  | nil => simp [upperDeviation]
  | cons e es ih =>
    have hu := IntegralSosSexticArithmetic25.square_nonnegative
      (e.1.1 - (m + 1) * e.1.2)
    change 0 ≤
      (e.1.1 - (m + 1) * e.1.2) * (e.1.1 - (m + 1) * e.1.2) +
        upperDeviation m es
    omega

theorem upperDeviation_identity (m : Int) (es : List Jet) :
    upperDeviation m es = energy (m * m - 1) es - (m + 1) * mixed es +
      2 * (m + 1) * vSquares es := by
  induction es with
  | nil => simp [upperDeviation, energy, mixed, vSquares]
  | cons e es ih =>
    simp only [upperDeviation, energy, mixed, vSquares]
    rw [ih]
    grind

/-- Four derived jet equations imply both universal sextic multiplier bounds. -/
theorem jet_sextic_bounds (m N : Int) (es : List Jet)
    (hm : 2 ≤ m) (hN : 0 < N)
    (hE : energy (m * m - 1) es = N * m)
    (hM : mixed es = N)
    (hQ : qCoefficient (m * m - 1) es = 0)
    (hT : aSquares es + 2 * bvSum es = 0) :
    m * m * m ≤ 2 * N ∧
      2 * (m * m - 1) * (m * m - 1) < (3 * m + 1) * N := by
  let D := m * m - 1
  have hS0 := vSquares_nonnegative es
  have hSpos : 0 < vSquares es := by
    by_cases hz : vSquares es = 0
    · have hzero := mixed_zero_of_vSquares_zero es hz
      omega
    · omega
  have hSeven : vSquares es + 2 * qHalfSum D es = 0 := by
    exact (qCoefficient_parity D es).symm.trans hQ
  have hStwo : 2 ≤ vSquares es := by omega
  have hQexpanded :
      vSquares es + 2 * auSum es + 2 * D * bvSum es = 0 := by
    exact (qCoefficient_identity D es).symm.trans hQ
  have hTscaled := congrArg (fun z : Int => D * z) hT
  have hlinear : 2 * auSum es = D * aSquares es - vSquares es := by
    grind
  have hT0 := aSquares_nonnegative es
  have hTpos : 0 < aSquares es := by
    by_cases hz : aSquares es = 0
    · have hzero := auSum_zero_of_aSquares_zero es hz
      rw [hz, hzero] at hlinear
      omega
    · omega
  have hTtwo : 2 ≤ aSquares es := by omega
  have henergy : uSquares es + D * vSquares es = N * m := by
    exact (energy_identity D es).symm.trans hE
  have hpairLinear :
      2 * IntegralSosSexticArithmetic25.dot (auPairs es) =
        D * IntegralSosSexticArithmetic25.normFst (auPairs es) - vSquares es := by
    simpa only [dot_auPairs, normFst_auPairs] using hlinear
  have hpairEnergy :
      IntegralSosSexticArithmetic25.normSnd (auPairs es) + D * vSquares es = N * m := by
    simpa only [normSnd_auPairs] using henergy
  have hCSraw := IntegralSosSexticArithmetic25.coefficient_cauchy
    D N m (vSquares es) (auPairs es) hpairLinear hpairEnergy
  have hCS :
      (D * aSquares es + vSquares es) * (D * aSquares es + vSquares es) ≤
        4 * N * m * aSquares es := by
    simpa only [normFst_auPairs] using hCSraw
  have hupper := upperDeviation_nonnegative m es
  have hupperIdentity : upperDeviation m es = 2 * (m + 1) * vSquares es - N := by
    rw [upperDeviation_identity, hE, hM]
    grind
  have hw : 0 ≤ 2 * (m + 1) * vSquares es - N := by omega
  constructor
  · exact IntegralSosSexticArithmetic25.cubic_bound m N (aSquares es) (vSquares es)
      hm hN hTtwo hStwo hCS
  · exact IntegralSosSexticArithmetic25.rational_bound m N (aSquares es) (vSquares es)
      hm hN hTtwo hStwo hCS hw

#print axioms jet_sextic_bounds

end IntegralSosSextic25


/-! Actual unrestricted polynomial identities for the sextic growth barrier. -/
namespace IntegralSosSextic25
open IntegralSosPolynomial25 IntegralSosSharp25 IntegralSosDegree25

def polyTail : Poly → Poly
  | [] => []
  | _ :: p => p

theorem coeff_polyTail (p : Poly) (n : Nat) :
    coeff (polyTail p) n = coeff p (n + 1) := by
  cases p <;> rfl

theorem cauchy_zero (p q : Poly) : cauchyCoeff p q 0 = coeff p 0 * coeff q 0 := by
  cases p <;> simp [cauchyCoeff, coeff]

theorem cauchy_succ (p q : Poly) (n : Nat) :
    cauchyCoeff p q (n + 1) =
      coeff p 0 * coeff q (n + 1) + cauchyCoeff (polyTail p) q n := by
  cases p <;> simp [cauchyCoeff, coeff, polyTail]

theorem square_coeff_four (p : Poly) (hp : Bound p 3) :
    coeff (mul p p) 4 = coeff p 2 * coeff p 2 + 2 * coeff p 1 * coeff p 3 := by
  have h4 : coeff p 4 = 0 := hp 4 (by omega)
  rw [coeff_mul]
  simp only [cauchy_succ, cauchy_zero, coeff_polyTail, h4]
  grind

theorem square_coeff_six (p : Poly) (hp : Bound p 3) :
    coeff (mul p p) 6 = coeff p 3 * coeff p 3 := by
  have h4 : coeff p 4 = 0 := hp 4 (by omega)
  have h5 : coeff p 5 = 0 := hp 5 (by omega)
  have h6 : coeff p 6 = 0 := hp 6 (by omega)
  rw [coeff_mul]
  simp only [cauchy_succ, cauchy_zero, coeff_polyTail, h4, h5, h6]
  grind

theorem cubic_truncation (p : Poly) (hp : Bound p 3) :
    CoeffEq p [coeff p 0, coeff p 1, coeff p 2, coeff p 3] := by
  intro n
  cases n with
  | zero => rfl
  | succ n =>
    cases n with
    | zero => rfl
    | succ n =>
      cases n with
      | zero => rfl
      | succ n =>
        cases n with
        | zero => rfl
        | succ n =>
          exact hp (n + 4) (by omega)

theorem jetEval_cubic_coefficients (D : Int) (p : Poly) (hp : Bound p 3) :
    jetEval D p =
      ((coeff p 0 + D * coeff p 2, coeff p 1 + D * coeff p 3),
       (coeff p 2, coeff p 3)) := by
  have he := jetEval_eq_of_coeffEq D p
    [coeff p 0, coeff p 1, coeff p 2, coeff p 3] (cubic_truncation p hp)
  rw [he]
  simp [jetEval]

def bSquares : List Jet → Int
  | [] => 0
  | e :: es => e.2.2 * e.2.2 + bSquares es

theorem cubic_sos_six (D : Int) (ps : List Poly) (hp : AllBound ps 3) :
    coeff (sumSquares ps) 6 = bSquares (ps.map (jetEval D)) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [sumSquares, coeff_add, List.map_cons, bSquares]
    rw [square_coeff_six p hp.1, ih hp.2, jetEval_cubic_coefficients D p hp.1]

theorem cubic_sos_four (D : Int) (ps : List Poly) (hp : AllBound ps 3) :
    coeff (sumSquares ps) 4 = aSquares (ps.map (jetEval D))
      + 2 * bvSum (ps.map (jetEval D)) - 2 * D * bSquares (ps.map (jetEval D)) := by
  induction ps with
  | nil => simp [sumSquares, coeff, aSquares, bvSum, bSquares]
  | cons p ps ih =>
    simp only [sumSquares, coeff_add, List.map_cons, aSquares, bvSum, bSquares]
    rw [square_coeff_four p hp.1, ih hp.2, jetEval_cubic_coefficients D p hp.1]
    grind

/-- The literal monic sextic X²(X²-(m²-1))²+X+m. -/
def sextic (m : Int) : Poly :=
  [m, 1, (m * m - 1) * (m * m - 1), 0, -(2 * (m * m - 1)), 0, 1]

theorem sextic_is_family (m : Int) : sextic m = family m [0, 0, 1] := by
  simp [sextic, family, quadratic, mul, add, scale, shift] <;> grind

theorem sextic_monic_degree_six (m : Int) :
    coeff (sextic m) 6 = 1 ∧ Bound (sextic m) 6 := by
  constructor
  · rfl
  · intro n hn
    apply coeff_zero_after_length
    have hl : (sextic m).length = 7 := rfl
    rw [hl]
    omega

/-- The actual polynomial identity, without any input degree restriction,
    forces both the cubic and the strict rational multiplier barriers. -/
theorem sextic_multiplier_bounds (m N : Int) (ps : List Poly)
    (hm : 2 ≤ m) (hN : 0 < N)
    (hsos : CoeffEq (scale N (sextic m)) (sumSquares ps)) :
    (∃ n : Int, N = 2 * n) ∧ m * m * m ≤ 2 * N ∧
      2 * (m * m - 1) * (m * m - 1) < (3 * m + 1) * N := by
  have hdegree : AllBound ps 3 := sos_degree_bound_of_identity
    (sextic m) ps N 3 (sextic_monic_degree_six m).2 hsos
  let es := ps.map (jetEval (m * m - 1))
  have h6 := hsos 6
  have hf6 : coeff (sextic m) 6 = 1 := rfl
  rw [coeff_scale, hf6, cubic_sos_six (m * m - 1) ps hdegree] at h6
  have hB : bSquares es = N := by dsimp [es]; simpa using h6.symm
  have h4 := hsos 4
  have hf4 : coeff (sextic m) 4 = -(2 * (m * m - 1)) := rfl
  rw [coeff_scale, hf4, cubic_sos_four (m * m - 1) ps hdegree] at h4
  have hT : aSquares es + 2 * bvSum es = 0 := by
    change N * -(2 * (m * m - 1)) =
      aSquares es + 2 * bvSum es - 2 * (m * m - 1) * bSquares es at h4
    rw [hB] at h4
    grind
  have he := jetEval_eq_of_coeffEq (m * m - 1)
    (scale N (sextic m)) (sumSquares ps) hsos
  simp only [jetEval_scale, sextic_is_family, jetEval_family, jetEval_sumSquares] at he
  have hE : energy (m * m - 1) es = N * m := by
    have hh := congrArg (fun x : Jet => x.1.1) he
    simpa [jetScale, es] using hh.symm
  have hM : mixed es = N := by
    have hh := congrArg (fun x : Jet => x.1.2) he
    simpa [jetScale, es] using hh.symm
  have hQ : qCoefficient (m * m - 1) es = 0 := by
    have hh := congrArg (fun x : Jet => x.2.1) he
    simpa [jetScale, es] using hh.symm
  have hparity : N = 2 * crossSum es := hM.symm.trans (mixed_even es)
  have hb := jet_sextic_bounds m N es hm hN hE hM hQ hT
  exact ⟨⟨crossSum es, hparity⟩, hb.1, hb.2⟩

/-- For m>=3 the quartic's least multiplier never represents this sextic. -/
theorem sextic_excludes_quartic_minimum (m : Int) (hm : 3 ≤ m)
    (ps : List Poly) :
    ¬ CoeffEq (scale (4 * m - 2) (sextic m)) (sumSquares ps) := by
  intro hsos
  have hb := sextic_multiplier_bounds m (4 * m - 2) ps (by omega) (by omega) hsos
  have hbound := hb.2.1
  have hp := Int.mul_nonneg (by omega : 0 ≤ m - 3) (by omega : 0 ≤ m + 3)
  have hm2 : 9 ≤ m * m := by grind
  have hc := Int.mul_le_mul_of_nonneg_left hm2 (by omega : 0 ≤ m)
  have he : m * (m * m) = m * m * m := by grind
  rw [he] at hc
  omega

def sexticTwoWitness : List Poly :=
  [[0, -6, 0, 2], [0, -3, 0, 1], [-1, -4, 0, 1],
   [-1, 1, 1], [1], [-3, 0, 1]]

theorem sextic_two_literal_certificate :
    scale 6 (sextic 2) = sumSquares sexticTwoWitness := by decide

theorem sextic_two_exact_least_multiplier :
    (∃ ps : List Poly, CoeffEq (scale 6 (sextic 2)) (sumSquares ps)) ∧
    ∀ (N : Int), 0 < N → ∀ ps : List Poly,
      CoeffEq (scale N (sextic 2)) (sumSquares ps) → 6 ≤ N := by
  constructor
  · refine ⟨sexticTwoWitness, ?_⟩
    intro n
    rw [sextic_two_literal_certificate]
  · intro N hN ps hsos
    have hf : CoeffEq (scale N (family 2 [0, 0, 1])) (sumSquares ps) := by
      simpa only [← sextic_is_family] using hsos
    have hb := arbitrary_degree_sharp_lower_bound 2 N [0, 0, 1] ps (by omega) hN hf
    omega

end IntegralSosSextic25

#print axioms IntegralSosSextic25.sextic_monic_degree_six
#print axioms IntegralSosSextic25.sextic_multiplier_bounds
#print axioms IntegralSosSextic25.sextic_excludes_quartic_minimum
#print axioms IntegralSosSextic25.sextic_two_literal_certificate
#print axioms IntegralSosSextic25.sextic_two_exact_least_multiplier

/-! Finite-jet obstruction for the exact m=3 sextic endpoint. -/

namespace IntegralSosSextic25

open IntegralSosSharp25 IntegralSosSexticArithmetic25

def abSum : List Jet → Int
  | [] => 0
  | e :: es => e.2.1 * e.2.2 + abSum es

def avSum : List Jet → Int
  | [] => 0
  | e :: es => e.2.1 * e.1.2 + avSum es

def lin3 (a u v : Int) (e : Jet) : Int := a * e.2.1 + u * e.1.1 + v * e.1.2

def linNorm3 (a u v : Int) : List Jet → Int
  | [] => 0
  | e :: es => lin3 a u v e * lin3 a u v e + linNorm3 a u v es

def linDot3 (a u v b w z : Int) : List Jet → Int
  | [] => 0
  | e :: es => lin3 a u v e * lin3 b w z e + linDot3 a u v b w z es

def linPairs3 (a u v b w z : Int) : List Jet → List (Int × Int)
  | [] => []
  | e :: es => (lin3 a u v e, lin3 b w z e) :: linPairs3 a u v b w z es

theorem linNorm3_nonnegative (a u v : Int) (es : List Jet) :
    0 ≤ linNorm3 a u v es := by
  induction es with
  | nil => simp [linNorm3]
  | cons e es ih =>
    have hs := square_nonnegative (lin3 a u v e)
    change 0 ≤ lin3 a u v e * lin3 a u v e + linNorm3 a u v es
    omega

theorem linNorm3_identity (a u v : Int) (es : List Jet) :
    linNorm3 a u v es = a * a * aSquares es + u * u * uSquares es +
      v * v * vSquares es + 2 * a * u * auSum es + 2 * a * v * avSum es +
      2 * u * v * crossSum es := by
  induction es with
  | nil => simp [linNorm3, aSquares, uSquares, vSquares, auSum, avSum, crossSum]
  | cons e es ih =>
    simp only [linNorm3, aSquares, uSquares, vSquares, auSum, avSum, crossSum, lin3]
    rw [ih]
    grind

theorem linDot3_identity (a u v b w z : Int) (es : List Jet) :
    linDot3 a u v b w z es = a * b * aSquares es + u * w * uSquares es +
      v * z * vSquares es + (a * w + u * b) * auSum es +
      (a * z + v * b) * avSum es + (u * z + v * w) * crossSum es := by
  induction es with
  | nil => simp [linDot3, aSquares, uSquares, vSquares, auSum, avSum, crossSum]
  | cons e es ih =>
    simp only [linDot3, aSquares, uSquares, vSquares, auSum, avSum, crossSum, lin3]
    rw [ih]
    grind

theorem linPairs3_coordinates (a u v b w z : Int) (es : List Jet) :
    normFst (linPairs3 a u v b w z es) = linNorm3 a u v es ∧
    normSnd (linPairs3 a u v b w z es) = linNorm3 b w z es ∧
    dot (linPairs3 a u v b w z es) = linDot3 a u v b w z es := by
  induction es with
  | nil => simp [linPairs3, normFst, normSnd, dot, linNorm3, linDot3]
  | cons e es ih =>
    rcases ih with ⟨h1, h2, h3⟩
    simp [linPairs3, normFst, normSnd, dot, linNorm3, linDot3, h1, h2, h3]

theorem lin3_cauchy (a u v b w z : Int) (es : List Jet) :
    linDot3 a u v b w z es * linDot3 a u v b w z es ≤
      linNorm3 a u v es * linNorm3 b w z es := by
  have hc := cauchy (linPairs3 a u v b w z es)
  obtain ⟨h1, h2, h3⟩ := linPairs3_coordinates a u v b w z es
  simpa only [h1, h2, h3] using hc

def amvBPairs : List Jet → List (Int × Int)
  | [] => []
  | e :: es => (e.2.1 - e.1.2, e.2.2) :: amvBPairs es

theorem amvBPairs_coordinates (es : List Jet) :
    normFst (amvBPairs es) = aSquares es + vSquares es - 2 * avSum es ∧
    normSnd (amvBPairs es) = bSquares es ∧
    dot (amvBPairs es) = abSum es - bvSum es := by
  induction es with
  | nil => simp [amvBPairs, normFst, normSnd, dot, aSquares, vSquares, avSum,
      bSquares, abSum, bvSum]
  | cons e es ih =>
    rcases ih with ⟨h1, h2, h3⟩
    simp only [amvBPairs, normFst, normSnd, dot, aSquares, vSquares, avSum,
      bSquares, abSum, bvSum]
    rw [h1, h2, h3]
    constructor
    · grind
    constructor
    · rfl
    · grind

theorem av_cauchy (es : List Jet) :
    avSum es * avSum es ≤ aSquares es * vSquares es := by
  have hc := lin3_cauchy 1 0 0 0 0 1 es
  simpa [linDot3_identity, linNorm3_identity] using hc

theorem uv_cauchy (es : List Jet) :
    crossSum es * crossSum es ≤ uSquares es * vSquares es := by
  have hc := lin3_cauchy 0 1 0 0 0 1 es
  simpa [linDot3_identity, linNorm3_identity] using hc

theorem le_two_of_square_le_eight (z : Int) (h : z * z ≤ 8) : z ≤ 2 := by
  by_cases hz : z ≤ 2
  · exact hz
  · have hthree : 3 ≤ z := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hthree (by omega : 0 ≤ z)
    omega

theorem m3_jet_lower_bound (N : Int) (es : List Jet)
    (hN : 0 < N)
    (hE : energy 8 es = 3 * N)
    (hM : mixed es = N)
    (hQ : qCoefficient 8 es = 0)
    (hT : aSquares es + 2 * bvSum es = 0)
    (hB : bSquares es = N)
    (hAB : abSum es = 0) : 20 ≤ N := by
  have hNparity : N = 2 * crossSum es := hM.symm.trans (mixed_even es)
  have hS0 := vSquares_nonnegative es
  have hSpos : 0 < vSquares es := by
    by_cases hz : vSquares es = 0
    · have hzero := mixed_zero_of_vSquares_zero es hz
      omega
    · omega
  have hSeven : vSquares es + 2 * qHalfSum 8 es = 0 :=
    (qCoefficient_parity 8 es).symm.trans hQ
  have hStwo : 2 ≤ vSquares es := by omega
  have hQexpanded : vSquares es + 2 * auSum es + 16 * bvSum es = 0 := by
    have h := (qCoefficient_identity 8 es).symm.trans hQ
    simpa using h
  have hlinear : 2 * auSum es = 8 * aSquares es - vSquares es := by omega
  have hT0 := aSquares_nonnegative es
  have hTpos : 0 < aSquares es := by
    by_cases hz : aSquares es = 0
    · have hzero := auSum_zero_of_aSquares_zero es hz
      omega
    · omega
  have hTtwo : 2 ≤ aSquares es := by omega
  have henergy : uSquares es + 8 * vSquares es = N * 3 := by
    have h := (energy_identity 8 es).symm.trans hE
    omega
  have hpairLinear : 2 * dot (auPairs es) = 8 * normFst (auPairs es) - vSquares es := by
    simpa only [dot_auPairs, normFst_auPairs] using hlinear
  have hpairEnergy : normSnd (auPairs es) + 8 * vSquares es = N * 3 := by
    simpa only [normSnd_auPairs] using henergy
  have hCSraw := coefficient_cauchy 8 N 3 (vSquares es) (auPairs es) hpairLinear hpairEnergy
  have hCS : (8 * aSquares es + vSquares es) * (8 * aSquares es + vSquares es) ≤
      12 * N * aSquares es := by
    rw [normFst_auPairs] at hCSraw
    grind
  have hcubic : 27 ≤ 2 * N := by
    have h := cubic_bound 3 N (aSquares es) (vSquares es) (by decide) hN hTtwo hStwo
      (by grind)
    simpa using h
  by_cases hgoal : 20 ≤ N
  · exact hgoal
  · have hN18 : N ≤ 18 := by omega
    have hSprod := Int.mul_nonneg (by omega : 0 ≤ vSquares es)
      (by omega : 0 ≤ 16 * aSquares es + vSquares es)
    have hNscale := Int.mul_le_mul_of_nonneg_left hN18
      (by omega : 0 ≤ 12 * aSquares es)
    have hTprod : aSquares es * (64 * aSquares es - 216) ≤ 0 := by
      grind
    have hTupper := nonpositive_of_positive_mul (aSquares es)
      (64 * aSquares es - 216) hTpos hTprod
    have hT2 : aSquares es = 2 := by omega
    have hBV : bvSum es = -1 := by omega
    have hSsquare := Int.mul_le_mul_of_nonneg_left hStwo (by omega : 0 ≤ vSquares es)
    have hSexpanded : vSquares es * vSquares es + 32 * vSquares es + 256 ≤ 24 * N := by
      rw [hT2] at hCS
      grind
    have hScases : vSquares es = 2 ∨ vSquares es = 4 := by omega
    have hNcases : N = 14 ∨ N = 16 ∨ N = 18 := by omega
    rcases hNcases with h14 | h16 | h18
    · have hS2 : vSquares es = 2 := by rcases hScases with h | h <;> omega
      have hU : uSquares es = 26 := by omega
      have hAU : auSum es = 7 := by omega
      have hUV : crossSum es = 7 := by omega
      have hav := av_cauchy es
      rw [hT2, hS2] at hav
      have havUpper : avSum es ≤ 2 := le_two_of_square_le_eight (avSum es) (by omega)
      have hn := linNorm3_nonnegative (-2) 1 (-2) es
      have hni : linNorm3 (-2) 1 (-2) es = 8 * avSum es - 14 := by
        rw [linNorm3_identity]
        grind
      have hAV : avSum es = 2 := by omega
      have hc := cauchy (amvBPairs es)
      obtain ⟨h1, h2, h3⟩ := amvBPairs_coordinates es
      rw [h1, h2, h3] at hc
      grind
    · have hS2 : vSquares es = 2 := by rcases hScases with h | h <;> omega
      have hU : uSquares es = 32 := by omega
      have hAU : auSum es = 7 := by omega
      have hUV : crossSum es = 8 := by omega
      have hc := lin3_cauchy 1 0 0 0 1 (-4) es
      simp only [linDot3_identity, linNorm3_identity] at hc
      have hbad : (7 - 4 * avSum es) * (7 - 4 * avSum es) ≤ 0 := by grind
      have hne : 7 - 4 * avSum es ≠ 0 := by omega
      have hp := IntegralSosObstruction130.square_at_least_one (7 - 4 * avSum es) hne
      omega
    · have hS4 : vSquares es = 4 := by
        rcases hScases with hS2 | hS4
        · have hU : uSquares es = 38 := by omega
          have hUV : crossSum es = 9 := by omega
          have hc := uv_cauchy es
          grind
        · exact hS4
      have hU : uSquares es = 22 := by omega
      have hAU : auSum es = 6 := by omega
      have hUV : crossSum es = 9 := by omega
      have hav := av_cauchy es
      rw [hT2, hS4] at hav
      have havUpper : avSum es ≤ 2 := le_two_of_square_le_eight (avSum es) (by omega)
      have hn := linNorm3_nonnegative (-3) 1 (-1) es
      have hni : linNorm3 (-3) 1 (-1) es = -10 + 6 * avSum es := by
        rw [linNorm3_identity]
        grind
      have hAV : avSum es = 2 := by omega
      have hc := lin3_cauchy (-3) 1 0 (-1) 0 1 es
      simp only [linDot3_identity, linNorm3_identity] at hc
      grind

#print axioms lin3_cauchy
#print axioms m3_jet_lower_bound

end IntegralSosSextic25


namespace IntegralSosSextic25
open IntegralSosPolynomial25 IntegralSosSharp25 IntegralSosDegree25

theorem square_coeff_five (p : Poly) (hp : Bound p 3) :
    coeff (mul p p) 5 = 2 * coeff p 2 * coeff p 3 := by
  have h4 : coeff p 4 = 0 := hp 4 (by omega)
  have h5 : coeff p 5 = 0 := hp 5 (by omega)
  rw [coeff_mul]
  simp only [cauchy_succ, cauchy_zero, coeff_polyTail, h4, h5]
  grind

theorem cubic_sos_five (D : Int) (ps : List Poly) (hp : AllBound ps 3) :
    coeff (sumSquares ps) 5 = 2 * abSum (ps.map (jetEval D)) := by
  induction ps with
  | nil => simp [sumSquares, coeff, abSum]
  | cons p ps ih =>
    simp only [sumSquares, coeff_add, List.map_cons, abSum]
    rw [square_coeff_five p hp.1, ih hp.2, jetEval_cubic_coefficients D p hp.1]
    grind

/-- The integer-polynomial sextic at m=3 admits no multiplier below twenty. -/
theorem sextic_three_lower_bound (N : Int) (ps : List Poly) (hN : 0 < N)
    (hsos : CoeffEq (scale N (sextic 3)) (sumSquares ps)) : 20 ≤ N := by
  have hdegree : AllBound ps 3 := sos_degree_bound_of_identity
    (sextic 3) ps N 3 (sextic_monic_degree_six 3).2 hsos
  let es := ps.map (jetEval 8)
  have h6 := hsos 6
  have hf6 : coeff (sextic 3) 6 = 1 := rfl
  rw [coeff_scale, hf6, cubic_sos_six 8 ps hdegree] at h6
  have hB : bSquares es = N := by dsimp [es]; simpa using h6.symm
  have h4 := hsos 4
  have hf4 : coeff (sextic 3) 4 = -16 := rfl
  rw [coeff_scale, hf4, cubic_sos_four 8 ps hdegree] at h4
  have hT : aSquares es + 2 * bvSum es = 0 := by
    change N * (-16) = aSquares es + 2 * bvSum es - 2 * 8 * bSquares es at h4
    rw [hB] at h4
    omega
  have h5 := hsos 5
  have hf5 : coeff (sextic 3) 5 = 0 := rfl
  rw [coeff_scale, hf5, cubic_sos_five 8 ps hdegree] at h5
  have hAB : abSum es = 0 := by dsimp [es]; omega
  have hf : jetEval 8 (sextic 3) = ((3, 1), (0, 0)) := by decide
  have he := jetEval_eq_of_coeffEq 8
    (scale N (sextic 3)) (sumSquares ps) hsos
  simp only [jetEval_scale, hf, jetEval_sumSquares] at he
  have hE : energy 8 es = 3 * N := by
    have hh := congrArg (fun x : Jet => x.1.1) he
    simpa [jetScale, es, Int.mul_comm] using hh.symm
  have hM : mixed es = N := by
    have hh := congrArg (fun x : Jet => x.1.2) he
    simpa [jetScale, es] using hh.symm
  have hQ : qCoefficient 8 es = 0 := by
    have hh := congrArg (fun x : Jet => x.2.1) he
    simpa [jetScale, es] using hh.symm
  exact m3_jet_lower_bound N es hN hE hM hQ hT hB hAB

/-- Twenty-three actual integer polynomials, with nineteen repetitions. -/
def sexticThreeWitness : List Poly :=
  [[-4, 1, 1], [-6, 1, 1], [2, 1], [2, 9, 0, -1]] ++
    List.replicate 19 [0, -8, 0, 1]

theorem sextic_three_witness_length : sexticThreeWitness.length = 23 := by decide

theorem sextic_three_literal_certificate :
    scale 20 (sextic 3) = sumSquares sexticThreeWitness := by decide

/-- The exact least multiplier, with no restriction on alternative SOS lists. -/
theorem sextic_three_exact_least_multiplier :
    (∃ ps : List Poly, CoeffEq (scale 20 (sextic 3)) (sumSquares ps)) ∧
    ∀ (N : Int), 0 < N → ∀ ps : List Poly,
      CoeffEq (scale N (sextic 3)) (sumSquares ps) → 20 ≤ N := by
  constructor
  · refine ⟨sexticThreeWitness, ?_⟩
    intro n
    rw [sextic_three_literal_certificate]
  · intro N hN ps hsos
    exact sextic_three_lower_bound N ps hN hsos

end IntegralSosSextic25

#print axioms IntegralSosSextic25.square_coeff_five
#print axioms IntegralSosSextic25.sextic_three_lower_bound
#print axioms IntegralSosSextic25.sextic_three_literal_certificate
#print axioms IntegralSosSextic25.sextic_three_exact_least_multiplier

/-! Finite-jet obstruction for the exact m=4 sextic endpoint.
Append after the checked exact m=3 source. -/

namespace IntegralSosSextic25

open IntegralSosSharp25 IntegralSosSexticArithmetic25

def buSum : List Jet → Int
  | [] => 0
  | e :: es => e.2.2 * e.1.1 + buSum es

theorem xqCoefficient_identity (es : List Jet) :
    xqCoefficient es = 2 * avSum es + 2 * buSum es := by
  induction es with
  | nil => simp [xqCoefficient, avSum, buSum]
  | cons e es ih =>
    simp only [xqCoefficient, avSum, buSum]
    rw [ih]
    grind

def linBPairs (a u v : Int) : List Jet → List (Int × Int)
  | [] => []
  | e :: es => (lin3 a u v e, e.2.2) :: linBPairs a u v es

theorem linBPairs_coordinates (a u v : Int) (es : List Jet) :
    normFst (linBPairs a u v es) = linNorm3 a u v es ∧
    normSnd (linBPairs a u v es) = bSquares es ∧
    dot (linBPairs a u v es) = a * abSum es + u * buSum es + v * bvSum es := by
  induction es with
  | nil => simp [linBPairs, normFst, normSnd, dot, linNorm3, bSquares, abSum, buSum, bvSum]
  | cons e es ih =>
    rcases ih with ⟨h1, h2, h3⟩
    simp only [linBPairs, normFst, normSnd, dot, linNorm3, bSquares, abSum, buSum, bvSum]
    rw [h1, h2, h3]
    constructor
    · rfl
    · constructor
      · rfl
      · simp only [lin3]
        grind

theorem linB_cauchy (a u v : Int) (es : List Jet) :
    (a * abSum es + u * buSum es + v * bvSum es) *
      (a * abSum es + u * buSum es + v * bvSum es) ≤
        linNorm3 a u v es * bSquares es := by
  have hc := cauchy (linBPairs a u v es)
  obtain ⟨h1, h2, h3⟩ := linBPairs_coordinates a u v es
  simpa only [h1, h2, h3] using hc

theorem le_three_of_square_le_twelve (z : Int) (h : z * z ≤ 12) : z ≤ 3 := by
  by_cases hz : z ≤ 3
  · exact hz
  · have hfour : 4 ≤ z := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hfour (by omega : 0 ≤ z)
    omega

theorem m4_jet_lower_bound (N : Int) (es : List Jet)
    (hN : 0 < N)
    (hE : energy 15 es = 4 * N)
    (hM : mixed es = N)
    (hQ : qCoefficient 15 es = 0)
    (hT : aSquares es + 2 * bvSum es = 0)
    (hB : bSquares es = N)
    (hAB : abSum es = 0)
    (hXq : xqCoefficient es = 0) : 44 ≤ N := by
  have hNparity : N = 2 * crossSum es := hM.symm.trans (mixed_even es)
  have hS0 := vSquares_nonnegative es
  have hSpos : 0 < vSquares es := by
    by_cases hz : vSquares es = 0
    · have hzero := mixed_zero_of_vSquares_zero es hz
      omega
    · omega
  have hSeven : vSquares es + 2 * qHalfSum 15 es = 0 :=
    (qCoefficient_parity 15 es).symm.trans hQ
  have hStwo : 2 ≤ vSquares es := by omega
  have hQexpanded : vSquares es + 2 * auSum es + 30 * bvSum es = 0 := by
    have h := (qCoefficient_identity 15 es).symm.trans hQ
    simpa using h
  have hlinear : 2 * auSum es = 15 * aSquares es - vSquares es := by omega
  have hT0 := aSquares_nonnegative es
  have hTpos : 0 < aSquares es := by
    by_cases hz : aSquares es = 0
    · have hzero := auSum_zero_of_aSquares_zero es hz
      omega
    · omega
  have hTtwo : 2 ≤ aSquares es := by omega
  have henergy : uSquares es + 15 * vSquares es = N * 4 := by
    have h := (energy_identity 15 es).symm.trans hE
    omega
  have hpairLinear : 2 * dot (auPairs es) = 15 * normFst (auPairs es) - vSquares es := by
    simpa only [dot_auPairs, normFst_auPairs] using hlinear
  have hpairEnergy : normSnd (auPairs es) + 15 * vSquares es = N * 4 := by
    simpa only [normSnd_auPairs] using henergy
  have hCSraw := coefficient_cauchy 15 N 4 (vSquares es) (auPairs es) hpairLinear hpairEnergy
  have hCS : (15 * aSquares es + vSquares es) * (15 * aSquares es + vSquares es) ≤
      16 * N * aSquares es := by
    rw [normFst_auPairs] at hCSraw
    grind
  have hbounds := jet_sextic_bounds 4 N es (by decide) hN
    (by change energy 15 es = N * 4; omega) hM hQ hT
  have hrat : 450 < 13 * N := by simpa using hbounds.2
  have hBU : buSum es = -avSum es := by
    have hx := xqCoefficient_identity es
    omega
  by_cases hgoal : 44 ≤ N
  · exact hgoal
  · have hN42 : N ≤ 42 := by omega
    have hSprod := Int.mul_nonneg (by omega : 0 ≤ vSquares es)
      (by omega : 0 ≤ 30 * aSquares es + vSquares es)
    have hNscale := Int.mul_le_mul_of_nonneg_left hN42
      (by omega : 0 ≤ 16 * aSquares es)
    have hTprod : aSquares es * (225 * aSquares es - 672) ≤ 0 := by grind
    have hTupper := nonpositive_of_positive_mul (aSquares es)
      (225 * aSquares es - 672) hTpos hTprod
    have hT2 : aSquares es = 2 := by omega
    have hBV : bvSum es = -1 := by omega
    have hSsquare := Int.mul_le_mul_of_nonneg_left hStwo (by omega : 0 ≤ vSquares es)
    have hSexpanded : vSquares es * vSquares es + 60 * vSquares es + 900 ≤ 32 * N := by
      rw [hT2] at hCS
      grind
    have hScases : vSquares es = 2 ∨ vSquares es = 4 ∨ vSquares es = 6 := by omega
    have hNcases : N = 36 ∨ N = 38 ∨ N = 40 ∨ N = 42 := by omega
    rcases hNcases with h36 | h38 | h40 | h42
    · have hS2 : vSquares es = 2 := by
        rcases hScases with hS2 | hS4 | hS6
        · exact hS2
        · rw [hS4] at hSexpanded
          omega
        · rw [hS6] at hSexpanded
          omega
      have hU : uSquares es = 114 := by omega
      have hUV : crossSum es = 18 := by omega
      have hc := uv_cauchy es
      grind
    · have hS4 : vSquares es = 4 := by
        rcases hScases with hS2 | hS4 | hS6
        · have hU : uSquares es = 122 := by omega
          have hUV : crossSum es = 19 := by omega
          have hc := uv_cauchy es
          grind
        · exact hS4
        · rw [hS6] at hSexpanded
          omega
      have hU : uSquares es = 92 := by omega
      have hAU : auSum es = 13 := by omega
      have hUV : crossSum es = 19 := by omega
      have hav := av_cauchy es
      rw [hT2, hS4] at hav
      have havUpper : avSum es ≤ 2 := le_two_of_square_le_eight (avSum es) (by omega)
      have hc := lin3_cauchy 1 0 0 0 1 (-3) es
      simp only [linDot3_identity, linNorm3_identity] at hc
      have hbad : (13 - 3 * avSum es) * (13 - 3 * avSum es) ≤ 28 := by grind
      have hseven : 7 ≤ 13 - 3 * avSum es := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left hseven (by omega : 0 ≤ 13 - 3 * avSum es)
      omega
    · have hS4 : vSquares es = 4 := by
        rcases hScases with hS2 | hS4 | hS6
        · have hU : uSquares es = 130 := by omega
          have hUV : crossSum es = 20 := by omega
          have hc := uv_cauchy es
          grind
        · exact hS4
        · rw [hS6] at hSexpanded
          omega
      have hU : uSquares es = 100 := by omega
      have hAU : auSum es = 13 := by omega
      have hUV : crossSum es = 20 := by omega
      have hc := lin3_cauchy 1 0 0 0 1 (-5) es
      simp only [linDot3_identity, linNorm3_identity] at hc
      have hbad : (13 - 5 * avSum es) * (13 - 5 * avSum es) ≤ 0 := by grind
      have hne : 13 - 5 * avSum es ≠ 0 := by omega
      have hp := IntegralSosObstruction130.square_at_least_one (13 - 5 * avSum es) hne
      omega
    · have hS6 : vSquares es = 6 := by
        rcases hScases with hS2 | hS4 | hS6
        · have hU : uSquares es = 138 := by omega
          have hUV : crossSum es = 21 := by omega
          have hc := uv_cauchy es
          grind
        · have hU : uSquares es = 108 := by omega
          have hUV : crossSum es = 21 := by omega
          have hc := uv_cauchy es
          grind
        · exact hS6
      have hU : uSquares es = 78 := by omega
      have hAU : auSum es = 12 := by omega
      have hUV : crossSum es = 21 := by omega
      have hav := av_cauchy es
      rw [hT2, hS6] at hav
      have havUpper : avSum es ≤ 3 := le_three_of_square_le_twelve (avSum es) (by omega)
      have hn := linNorm3_nonnegative (-3) 1 (-2) es
      have hni : linNorm3 (-3) 1 (-2) es = 12 * avSum es - 36 := by
        rw [linNorm3_identity]
        grind
      have hAV : avSum es = 3 := by omega
      have hc := linB_cauchy (-3) 1 (-2) es
      grind

#print axioms linB_cauchy
#print axioms m4_jet_lower_bound

end IntegralSosSextic25


namespace IntegralSosSextic25
open IntegralSosPolynomial25 IntegralSosSharp25 IntegralSosDegree25

/-- The actual sextic at m=4 has no positive multiplier below forty-four. -/
theorem sextic_four_lower_bound (N : Int) (ps : List Poly) (hN : 0 < N)
    (hsos : CoeffEq (scale N (sextic 4)) (sumSquares ps)) : 44 ≤ N := by
  have hdegree : AllBound ps 3 := sos_degree_bound_of_identity
    (sextic 4) ps N 3 (sextic_monic_degree_six 4).2 hsos
  let es := ps.map (jetEval 15)
  have h6 := hsos 6
  have hf6 : coeff (sextic 4) 6 = 1 := rfl
  rw [coeff_scale, hf6, cubic_sos_six 15 ps hdegree] at h6
  have hB : bSquares es = N := by dsimp [es]; simpa using h6.symm
  have h4 := hsos 4
  have hf4 : coeff (sextic 4) 4 = -30 := rfl
  rw [coeff_scale, hf4, cubic_sos_four 15 ps hdegree] at h4
  have hT : aSquares es + 2 * bvSum es = 0 := by
    change N * (-30) = aSquares es + 2 * bvSum es - 2 * 15 * bSquares es at h4
    rw [hB] at h4
    omega
  have h5 := hsos 5
  have hf5 : coeff (sextic 4) 5 = 0 := rfl
  rw [coeff_scale, hf5, cubic_sos_five 15 ps hdegree] at h5
  have hAB : abSum es = 0 := by dsimp [es]; omega
  have hf : jetEval 15 (sextic 4) = ((4, 1), (0, 0)) := by decide
  have he := jetEval_eq_of_coeffEq 15
    (scale N (sextic 4)) (sumSquares ps) hsos
  simp only [jetEval_scale, hf, jetEval_sumSquares] at he
  have hE : energy 15 es = 4 * N := by
    have hh := congrArg (fun x : Jet => x.1.1) he
    simpa [jetScale, es, Int.mul_comm] using hh.symm
  have hM : mixed es = N := by
    have hh := congrArg (fun x : Jet => x.1.2) he
    simpa [jetScale, es] using hh.symm
  have hQ : qCoefficient 15 es = 0 := by
    have hh := congrArg (fun x : Jet => x.2.1) he
    simpa [jetScale, es] using hh.symm
  have hXq : xqCoefficient es = 0 := by
    have hh := congrArg (fun x : Jet => x.2.2) he
    simpa [jetScale, es] using hh.symm
  exact m4_jet_lower_bound N es hN hE hM hQ hT hB hAB hXq

def sexticFourWitness : List Poly :=
  [[-11, 1, 1], [-7, 2, 1], [2, 16, 0, -1], [1], [1, 15, 0, -1]] ++
    List.replicate 42 [0, -15, 0, 1]

theorem sextic_four_witness_length : sexticFourWitness.length = 47 := by decide

theorem sextic_four_literal_certificate :
    scale 44 (sextic 4) = sumSquares sexticFourWitness := by decide

/-- Exact least positive multiplier 44, quantifying all integer-polynomial SOS lists. -/
theorem sextic_four_exact_least_multiplier :
    (∃ ps : List Poly, CoeffEq (scale 44 (sextic 4)) (sumSquares ps)) ∧
    ∀ (N : Int), 0 < N → ∀ ps : List Poly,
      CoeffEq (scale N (sextic 4)) (sumSquares ps) → 44 ≤ N := by
  constructor
  · refine ⟨sexticFourWitness, ?_⟩
    intro n
    rw [sextic_four_literal_certificate]
  · intro N hN ps hsos
    exact sextic_four_lower_bound N ps hN hsos

end IntegralSosSextic25

#print axioms IntegralSosSextic25.sextic_four_lower_bound
#print axioms IntegralSosSextic25.sextic_four_literal_certificate
#print axioms IntegralSosSextic25.sextic_four_exact_least_multiplier
