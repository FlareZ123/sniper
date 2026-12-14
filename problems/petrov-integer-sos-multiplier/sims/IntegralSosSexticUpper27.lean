import Std

set_option maxHeartbeats 2000000
set_option linter.unusedSimpArgs false

/-!
# Explicit cubic-order integer SOS multiplier for the Petrov sextic

Agent 27, 2026-12-14. Agent 25 introduced the sextic X^2*q^2+X+m and
proved its cubic lower barrier. This file supplies an explicit multiplier
4*m*(m^2-1) for every m>=2, as a literal finite list of integer squares.
Polynomial definitions, coefficient lemmas and repeated-square conversion
adapt Agent 25's checked module (blob 82d6795f63b1d60319259002b6b93ca952a680d5).
Every final coefficient equality is unrestricted and zero-padded.
-/

namespace IntegralSosSexticUpper27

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


def D (m : Int) : Int := m * m - 1
def q (m : Int) : Poly := [-D m, 0, 1]
def P (m : Int) : Poly := [0, -D m, 0, 1]
def sextic (m : Int) : Poly := [m, 1, D m * D m, 0, -(2 * D m), 0, 1]
def multiplier (m : Int) : Int := 4 * m * D m
def firstSquare (m : Int) : Poly := [-m, -(m * m), 0, 1]
def secondSquare (m : Int) : Poly := [1, -m * D m, 0, m]

theorem P_is_Xq (m : Int) : P m = mul [0, 1] (q m) := by
  simp [P, q, mul, add, scale, shift]

/-- The target is literally X^2*(X^2-(m^2-1))^2+X+m. -/
theorem sextic_polynomial_semantics (m : Int) :
    sextic m = add (mul (mul [0, 1] (q m)) (mul [0, 1] (q m))) [m, 1] := by
  simp [sextic, q, mul, add, scale, shift] <;> grind

def weighted (m : Int) : Poly :=
  add (mul (firstSquare m) (firstSquare m))
    (add (mul (secondSquare m) (secondSquare m))
      (add (scale (2 * D m - 1) (mul [m, 1] [m, 1]))
        (add (scale (2 * D m - 1) (mul [1] [1]))
          (add (scale (multiplier m - m * m - 1) (mul (P m) (P m)))
            (scale 2 (mul (q m) (q m)))))))

/-- Universal polynomial identity; all expressions are actual coefficient lists. -/
theorem weighted_identity (m : Int) :
    scale (multiplier m) (sextic m) = weighted m := by
  simp [weighted, multiplier, sextic, D, P, q, firstSquare, secondSquare,
    mul, add, scale, shift] <;> grind

theorem radicand_lower (m : Int) (hm : 2 ≤ m) : 3 ≤ D m := by
  have hp := Int.mul_le_mul_of_nonneg_left hm (show 0 ≤ m by omega)
  simp only [D]
  omega

theorem multiplier_positive (m : Int) (hm : 2 ≤ m) : 0 < multiplier m := by
  have hD := radicand_lower m hm
  exact Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)

theorem last_weight_identity (m : Int) :
    multiplier m - m * m - 1 = (m - 2) * (4 * m * m + 7 * m + 10) + 19 := by
  simp [multiplier, D] <;> grind

theorem weights_nonnegative (m : Int) (hm : 2 ≤ m) :
    0 ≤ 2 * D m - 1 ∧ 0 ≤ multiplier m - m * m - 1 := by
  have hD := radicand_lower m hm
  have hmm : 0 ≤ m * m := Int.mul_nonneg (by omega) (by omega)
  have hc : 0 ≤ 4 * m * m + 7 * m + 10 := by
    simp only [Int.mul_assoc]
    omega
  have hp := Int.mul_nonneg (show 0 ≤ m - 2 by omega) hc
  constructor
  · omega
  · rw [last_weight_identity]
    omega

theorem coeff_sumSquares_replicate (p : Poly) (k n : Nat) :
    coeff (sumSquares (List.replicate k p)) n =
      (k : Int) * coeff (mul p p) n := by
  induction k with
  | zero => simp [List.replicate, sumSquares, coeff]
  | succ k ih =>
    have hk : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    simp [List.replicate, sumSquares, coeff_add, ih, hk,
      Int.add_mul, Int.add_comm]

theorem coeff_sumSquares_append (ps qs : List Poly) (n : Nat) :
    coeff (sumSquares (ps ++ qs)) n =
      coeff (sumSquares ps) n + coeff (sumSquares qs) n := by
  induction ps with
  | nil => simp [sumSquares, coeff]
  | cons p ps ih =>
    simp [sumSquares, coeff_add, ih, Int.add_assoc]

/-- The explicit finite list, with every nonnegative weight replaced by repetition. -/
def witness (m : Int) : List Poly :=
  [firstSquare m, secondSquare m] ++
    List.replicate (2 * D m - 1).toNat [m, 1] ++
      List.replicate (2 * D m - 1).toNat [1] ++
        List.replicate (multiplier m - m * m - 1).toNat (P m) ++
          List.replicate 2 (q m)

theorem sextic_upper_certificate (m : Int) (hm : 2 ≤ m) :
    CoeffEq (sumSquares (witness m)) (scale (multiplier m) (sextic m)) := by
  obtain ⟨ha, hb⟩ := weights_nonnegative m hm
  have haNat : ((2 * D m - 1).toNat : Int) = 2 * D m - 1 := by omega
  have hbNat : ((multiplier m - m * m - 1).toNat : Int) =
      multiplier m - m * m - 1 := by omega
  intro n
  rw [weighted_identity]
  simp only [weighted, witness, coeff_sumSquares_append, coeff_sumSquares_replicate,
    sumSquares, coeff_add, coeff_scale, coeff, haNat, hbNat, Int.add_assoc,
    Int.add_zero, Int.zero_add] <;> omega

/-- Every m>=2 has a positive integer SOS multiplier, explicitly 4m(m^2-1).
The equality is at every coefficient of arbitrary finite integer lists. -/
theorem sextic_positive_multiplier_exists (m : Int) (hm : 2 ≤ m) :
    ∃ N : Int, 0 < N ∧ N = 4 * m * (m * m - 1) ∧
      ∃ ps : List Poly,
        CoeffEq (sumSquares ps)
          (scale N (add
            (mul (mul [0, 1] [-(m * m - 1), 0, 1])
                 (mul [0, 1] [-(m * m - 1), 0, 1]))
            [m, 1])) := by
  refine ⟨multiplier m, multiplier_positive m hm, rfl, witness m, ?_⟩
  have h := sextic_upper_certificate m hm
  rw [sextic_polynomial_semantics] at h
  exact h

/-- Seven explicit squares at the sharper multiplier 20 for m=3. -/
def m3Witness : List Poly :=
  [[-5, 1, 1], [-5, 1, 1], [2, 1], [2, 9, 0, -1],
   [1, -24, 0, 3], [-1, -24, 0, 3], [0, -8, 0, 1]]

theorem m3_seven_square_certificate :
    m3Witness.length = 7 ∧
      CoeffEq (sumSquares m3Witness) (scale 20 (sextic 3)) := by
  constructor
  · rfl
  · have h : sumSquares m3Witness = scale 20 (sextic 3) := by decide
    intro n
    rw [h]

/-! ## Optimized parametric family: the sharp cubic asymptotic upper barrier -/

def paramA (m c : Int) : Int := 2 * m * m - 4 * c * m - 2 * c * c - 3
def paramK (m c : Int) : Int := m * m - 4 * c * c - 2
def paramN (m c : Int) : Int := 4 * c * (1 + c * m) + 2 * paramA m c * m
def paramFirst (m c : Int) : Poly := [-2 * c, -(m * m), 0, 1]
def paramSecond (m c : Int) : Poly := [c * m - D m, c, 1]

def paramWeighted (m c : Int) : Poly :=
  add (mul (paramFirst m c) (paramFirst m c))
    (add (scale 2 (mul (paramSecond m c) (paramSecond m c)))
      (add (scale (paramA m c) (mul [m, 1] [m, 1]))
        (add (scale (paramK m c) (mul [1] [1]))
          (scale (paramN m c - 1) (mul (P m) (P m))))))

theorem parametric_weighted_identity (m c : Int) :
    scale (paramN m c) (sextic m) = paramWeighted m c := by
  simp [paramWeighted, paramFirst, paramSecond, paramA, paramK, paramN,
    sextic, D, P, mul, add, scale, shift] <;> grind

theorem parametric_multiplier_formula (m c : Int) :
    paramN m c = 4 * m * m * m - 8 * c * m * m - 6 * m + 4 * c := by
  simp [paramN, paramA] <;> grind

/-- The square-root choice's upper-square inequality already forces 2c<=m. -/
theorem parametric_range (m c : Int) (hm : 2 ≤ m) (hc : 0 ≤ c)
    (hq : (m + c) * (m + c) ≤ 2 * m * m - 2) :
    2 * c ≤ m := by
  by_cases hn : 2 * c ≤ m
  · exact hn
  · have hmc : m + 1 ≤ 2 * c := by omega
    have hp := Int.mul_le_mul_of_nonneg_left hmc (show 0 ≤ m by omega)
    have hcc : 0 ≤ c * c := Int.mul_nonneg hc hc
    have heq : (m + c) * (m + c) = m * m + 2 * m * c + c * c := by grind
    have heq2 : m * (m + 1) = m * m + m := by grind
    have heq3 : m * (2 * c) = 2 * m * c := by grind
    rw [heq] at hq
    rw [heq2, heq3] at hp
    simp only [Int.mul_assoc] at hq hp
    omega

theorem parametric_weights (m c : Int) (hm : 2 ≤ m) (hc : 0 ≤ c)
    (hq : (m + c) * (m + c) ≤ 2 * m * m - 2) :
    1 ≤ paramA m c ∧ 0 ≤ paramK m c ∧
      2 * m ≤ paramN m c ∧ 0 ≤ paramN m c - 1 := by
  have hr := parametric_range m c hm hc hq
  let gap := 2 * m * m - 2 - (m + c) * (m + c)
  have hg : 0 ≤ gap := by dsimp [gap]; omega
  have hAeq : paramA m c = 2 * gap + 1 := by dsimp [paramA, gap]; grind
  have hKeq : paramK m c = gap + c * (2 * m - 3 * c) := by
    dsimp [paramK, gap]
    grind
  have hA : 1 ≤ paramA m c := by rw [hAeq]; omega
  have hprod := Int.mul_nonneg hc (show 0 ≤ 2 * m - 3 * c by omega)
  have hK : 0 ≤ paramK m c := by rw [hKeq]; omega
  have hcm : 0 ≤ c * m := Int.mul_nonneg hc (by omega)
  have hp : 0 ≤ 4 * c * (1 + c * m) :=
    Int.mul_nonneg (by omega) (by omega)
  have hAm := Int.mul_le_mul_of_nonneg_left hA (show 0 ≤ 2 * m by omega)
  have hNeq : paramN m c = 4 * c * (1 + c * m) + (2 * m) * paramA m c := by
    dsimp [paramN]
    grind
  have hN : 2 * m ≤ paramN m c := by
    rw [hNeq]
    simp only [Int.mul_one] at hAm
    omega
  exact ⟨hA, hK, hN, by omega⟩

def paramWitness (m c : Int) : List Poly :=
  [paramFirst m c] ++ List.replicate 2 (paramSecond m c) ++
    List.replicate (paramA m c).toNat [m, 1] ++
      List.replicate (paramK m c).toNat [1] ++
        List.replicate (paramN m c - 1).toNat (P m)

theorem parametric_certificate (m c : Int) (hm : 2 ≤ m) (hc : 0 ≤ c)
    (hq : (m + c) * (m + c) ≤ 2 * m * m - 2) :
    CoeffEq (sumSquares (paramWitness m c)) (scale (paramN m c) (sextic m)) := by
  obtain ⟨hA, hK, hN, hN1⟩ := parametric_weights m c hm hc hq
  have haNat : ((paramA m c).toNat : Int) = paramA m c := by omega
  have hkNat : ((paramK m c).toNat : Int) = paramK m c := by omega
  have hnNat : ((paramN m c - 1).toNat : Int) = paramN m c - 1 := by omega
  intro n
  rw [parametric_weighted_identity]
  simp only [paramWeighted, paramWitness, coeff_sumSquares_append,
    coeff_sumSquares_replicate, sumSquares, coeff_add, coeff_scale, coeff,
    haNat, hkNat, hnNat, Int.add_assoc, Int.add_zero, Int.zero_add] <;> omega

/-- The actual finite integer-polynomial SOS for every admissible integer c.
Choosing c=floor(sqrt(2m^2-2))-m is justified in the analytic companion;
its upper-square and nonnegativity conditions are exactly the hypotheses here. -/
theorem parametric_positive_multiplier_exists (m c : Int) (hm : 2 ≤ m) (hc : 0 ≤ c)
    (hq : (m + c) * (m + c) ≤ 2 * m * m - 2) :
    ∃ N : Int, 0 < N ∧
      N = 4 * m * m * m - 8 * c * m * m - 6 * m + 4 * c ∧
        ∃ ps : List Poly, CoeffEq (sumSquares ps)
          (scale N (add
            (mul (mul [0, 1] [-(m * m - 1), 0, 1])
                 (mul [0, 1] [-(m * m - 1), 0, 1])) [m, 1])) := by
  obtain ⟨hA, hK, hN, hN1⟩ := parametric_weights m c hm hc hq
  refine ⟨paramN m c, by omega, parametric_multiplier_formula m c, paramWitness m c, ?_⟩
  have h := parametric_certificate m c hm hc hq
  rw [sextic_polynomial_semantics] at h
  exact h

end IntegralSosSexticUpper27

#print axioms IntegralSosSexticUpper27.coeff_mul
#print axioms IntegralSosSexticUpper27.P_is_Xq
#print axioms IntegralSosSexticUpper27.sextic_polynomial_semantics
#print axioms IntegralSosSexticUpper27.weighted_identity
#print axioms IntegralSosSexticUpper27.multiplier_positive
#print axioms IntegralSosSexticUpper27.weights_nonnegative
#print axioms IntegralSosSexticUpper27.coeff_sumSquares_replicate
#print axioms IntegralSosSexticUpper27.sextic_upper_certificate
#print axioms IntegralSosSexticUpper27.sextic_positive_multiplier_exists
#print axioms IntegralSosSexticUpper27.m3_seven_square_certificate
#print axioms IntegralSosSexticUpper27.parametric_weighted_identity
#print axioms IntegralSosSexticUpper27.parametric_multiplier_formula
#print axioms IntegralSosSexticUpper27.parametric_range
#print axioms IntegralSosSexticUpper27.parametric_weights
#print axioms IntegralSosSexticUpper27.parametric_certificate
#print axioms IntegralSosSexticUpper27.parametric_positive_multiplier_exists
