import Std

set_option maxHeartbeats 2000000
set_option linter.unusedSimpArgs false

/-!
# Literal polynomial first-order quotient identities for integer SOS

Agent 27. Polynomial coefficient conventions follow Agent 130's corrected
`IntegralSosPolynomial130.lean` (blob e6375f23adc54dbe1d0427f29bd5d8a6731490d0).
This standalone file adds the four-coordinate quotient by (X^2-D)^2.

All polynomial inputs and all SOS summands are arbitrary finite lists of
integer coefficients in ascending order. `CoeffEq` means equality at EVERY
zero-padded coefficient, and `polyMul` is actual Cauchy multiplication.
The final theorem derives the necessary full interval spectrum from a literal
polynomial SOS equality for (X^2-(m^2-1))^2 R+X+m, with arbitrary R.
It first proves the four exact quotient identities and then repairs the two
vanishing-norm endpoints into neighboring open intervals. The constructive
converse is treated in the companion mathematical argument.
No summand-degree restriction or quotient identity is assumed.
-/

namespace IntegralSosJet27

theorem twice_left (z : Int) : 2 * z = z + z := by omega
theorem twice_right (z : Int) : z * 2 = z + z := by omega
theorem four_left (z : Int) : 4 * z = z + z + z + z := by omega
theorem four_right (z : Int) : z * 4 = z + z + z + z := by omega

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

/-- Coordinates of u+vX+(X^2-D)(a+bX), modulo (X^2-D)^2. -/
abbrev Jet := (Int × Int) × (Int × Int)

def U (p : Jet) : Int := p.1.1
def V (p : Jet) : Int := p.1.2
def A (p : Jet) : Int := p.2.1
def B (p : Jet) : Int := p.2.2

def jetAdd (p q : Jet) : Jet :=
  ((U p + U q, V p + V q), (A p + A q, B p + B q))

def jetScale (a : Int) (p : Jet) : Jet :=
  ((a * U p, a * V p), (a * A p, a * B p))

def jetShift (D : Int) (p : Jet) : Jet :=
  ((D * V p, U p), (V p + D * B p, A p))

def jetMul (D : Int) (p q : Jet) : Jet :=
  ((U p * U q + D * (V p * V q), U p * V q + V p * U q),
   (V p * V q + U p * A q + D * (V p * B q) + A p * U q + D * (B p * V q),
    U p * B q + V p * A q + A p * V q + B p * U q))

/-- Horner evaluation at the residue class of X in Z[X]/(X^2-D)^2. -/
def jet (D : Int) : Coeffs → Jet
  | [] => ((0, 0), (0, 0))
  | a :: p =>
    let r := jet D p
    ((a + D * V r, U r), (V r + D * B r, A r))

theorem jet_zero_of_coefficients_zero (D : Int) (p : Coeffs) :
    (∀ n, coefficient p n = 0) → jet D p = ((0, 0), (0, 0)) := by
  induction p with
  | nil => intro _; rfl
  | cons a p ih =>
    intro hz
    have ha : a = 0 := hz 0
    have hp : ∀ n, coefficient p n = 0 := fun n => hz (n + 1)
    have hr := ih hp
    simp [jet, U, V, A, B, ha, hr]

theorem jet_congr (D : Int) (p q : Coeffs) :
    CoeffEq p q → jet D p = jet D q := by
  induction p generalizing q with
  | nil =>
    intro h
    symm
    apply jet_zero_of_coefficients_zero
    intro n
    exact (h n).symm
  | cons a p ih =>
    intro h
    cases q with
    | nil =>
      apply jet_zero_of_coefficients_zero
      intro n
      exact h n
    | cons b q =>
      have hab : a = b := h 0
      have ht : CoeffEq p q := fun n => h (n + 1)
      have hr := ih q ht
      simp [jet, hab, hr]

theorem jet_add (D : Int) (p q : Coeffs) :
    jet D (polyAdd p q) = jetAdd (jet D p) (jet D q) := by
  induction p generalizing q with
  | nil => simp [polyAdd, jet, jetAdd, U, V, A, B]
  | cons a p ih =>
    cases q with
    | nil => simp [polyAdd, jet, jetAdd, U, V, A, B]
    | cons b q =>
      apply Prod.ext <;> apply Prod.ext <;>
        simp only [polyAdd, jet, ih, jetAdd, U, V, A, B, Int.mul_add] <;>
        omega

theorem jet_scale (D a : Int) (p : Coeffs) :
    jet D (polyScale a p) = jetScale a (jet D p) := by
  induction p with
  | nil => simp [polyScale, jet, jetScale, U, V, A, B]
  | cons b p ih =>
    apply Prod.ext <;> apply Prod.ext <;>
      simp [polyScale, jet, ih, jetScale, U, V, A, B,
        Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm,
        Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right, Int.add_assoc, Int.add_comm, Int.add_left_comm]

theorem jet_mul_horner (D a : Int) (p q : Jet) :
    jetMul D ((a + D * V p, U p), (V p + D * B p, A p)) q =
      jetAdd (jetScale a q) (jetShift D (jetMul D p q)) := by
  apply Prod.ext <;> apply Prod.ext <;>
    simp [jetMul, jetAdd, jetScale, jetShift, U, V, A, B,
      Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm,
      Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right, Int.add_assoc, Int.add_comm, Int.add_left_comm]

/-- The four-coordinate remainder respects literal Cauchy multiplication. -/
theorem jet_mul (D : Int) (p q : Coeffs) :
    jet D (polyMul p q) = jetMul D (jet D p) (jet D q) := by
  induction p with
  | nil => simp [polyMul, jet, jetMul, U, V, A, B]
  | cons a p ih =>
    calc
      jet D (polyMul (a :: p) q) =
          jetAdd (jetScale a (jet D q))
            (jetShift D (jetMul D (jet D p) (jet D q))) := by
        simp [polyMul, jet_add, jet_scale, jet, ih, jetShift, U, V, A, B]
      _ = jetMul D (jet D (a :: p)) (jet D q) := by
        simpa only [jet] using (jet_mul_horner D a (jet D p) (jet D q)).symm

def sumJet (f : Jet → Int) : List Jet → Int
  | [] => 0
  | p :: ps => f p + sumJet f ps

def normU (ps : List Jet) : Int := sumJet (fun p => U p * U p) ps
def normV (ps : List Jet) : Int := sumJet (fun p => V p * V p) ps
def dotUV (ps : List Jet) : Int := sumJet (fun p => U p * V p) ps
def dotUA (ps : List Jet) : Int := sumJet (fun p => U p * A p) ps
def dotVB (ps : List Jet) : Int := sumJet (fun p => V p * B p) ps
def dotUB (ps : List Jet) : Int := sumJet (fun p => U p * B p) ps
def dotVA (ps : List Jet) : Int := sumJet (fun p => V p * A p) ps

/-- The exact four coefficients of an arbitrary finite polynomial SOS. -/
theorem jet_sos (D : Int) (ps : List Coeffs) :
    let js := ps.map (jet D)
    jet D (polySos ps) =
      ((normU js + D * normV js, 2 * dotUV js),
       (normV js + 2 * (dotUA js + D * dotVB js),
        2 * (dotUB js + dotVA js))) := by
  induction ps with
  | nil => simp [polySos, jet, normU, normV, dotUV, dotUA, dotVB, dotUB, dotVA, sumJet]
  | cons p ps ih =>
    apply Prod.ext <;> apply Prod.ext <;>
      simp only [polySos, jet_add, jet_mul, ih, List.map,
        jetAdd, jetMul, normU, normV, dotUV, dotUA, dotVB, dotUB, dotVA,
        sumJet, U, V, A, B, Int.mul_add, Int.add_mul,
        Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right] <;> omega

def quadratic (D : Int) : Coeffs := [-D, 0, 1]

/-- Actual coefficients of (X^2-D)^2 R+X+m. -/
def family (D m : Int) (R : Coeffs) : Coeffs :=
  polyAdd (polyMul (polyMul (quadratic D) (quadratic D)) R) [m, 1]

theorem jet_quadratic (D : Int) :
    jet D (quadratic D) = ((0, 0), (1, 0)) := by
  apply Prod.ext <;> apply Prod.ext <;>
    simp [quadratic, jet, U, V, A, B] <;> omega

/-- Every polynomial multiple of (X^2-D)^2 disappears in the literal jet. -/
theorem jet_squared_modulus_multiple (D : Int) (R : Coeffs) :
    jet D (polyMul (polyMul (quadratic D) (quadratic D)) R) =
      ((0, 0), (0, 0)) := by
  simp [jet_mul, jet_quadratic, jetMul, U, V, A, B]

theorem jet_family (D m : Int) (R : Coeffs) :
    jet D (family D m R) = ((m, 1), (0, 0)) := by
  simp [family, jet_add, jet_squared_modulus_multiple, jet, jetAdd, U, V, A, B]

/-- The four first-order quotient identities follow from genuine polynomial
SOS equality, for every integer R and arbitrary degrees/number of summands. -/
theorem polynomial_sos_constraints (D m N : Int) (R : Coeffs)
    (ps : List Coeffs)
    (hsos : CoeffEq (polySos ps) (polyScale N (family D m R))) :
    let js := ps.map (jet D)
    normU js + D * normV js = N * m ∧
    2 * dotUV js = N ∧
    normV js + 2 * (dotUA js + D * dotVB js) = 0 ∧
    dotUB js + dotVA js = 0 := by
  have hr := jet_congr D (polySos ps) (polyScale N (family D m R)) hsos
  rw [jet_sos, jet_scale, jet_family] at hr
  have h0 := congrArg (fun p : Jet => p.1.1) hr
  have h1 := congrArg (fun p : Jet => p.1.2) hr
  have h2 := congrArg (fun p : Jet => p.2.1) hr
  have h3 := congrArg (fun p : Jet => p.2.2) hr
  simp only [jetScale, U, V, A, B, Int.mul_one, Int.mul_zero] at h0 h1 h2 h3
  exact ⟨h0, h1, h2, by omega⟩

/-- Both parities are consequences, rather than assumptions, of a polynomial SOS. -/
theorem polynomial_sos_parities (D m N : Int) (R : Coeffs)
    (ps : List Coeffs)
    (hsos : CoeffEq (polySos ps) (polyScale N (family D m R))) :
    ∃ n s : Int, N = 2 * n ∧ normV (ps.map (jet D)) = 2 * s := by
  obtain ⟨h0, h1, h2, h3⟩ := polynomial_sos_constraints D m N R ps hsos
  refine ⟨dotUV (ps.map (jet D)),
    -(dotUA (ps.map (jet D)) + D * dotVB (ps.map (jet D))), ?_, ?_⟩
  · omega
  · omega

/-! ## Integer norms and the full necessary multiplier spectrum -/

theorem square_nonnegative (z : Int) : 0 ≤ z * z := by
  by_cases hz : 0 ≤ z
  · exact Int.mul_nonneg hz hz
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem square_zero (z : Int) (h : z * z = 0) : z = 0 := by
  by_cases hz : z = 0
  · exact hz
  · by_cases hp : 0 < z
    · have hpos := Int.mul_pos hp hp
      omega
    · have hpos := Int.mul_pos_of_neg_of_neg (show z < 0 by omega) (show z < 0 by omega)
      omega

theorem sumJet_nonnegative (f : Jet → Int) (hf : ∀ p, 0 ≤ f p)
    (ps : List Jet) : 0 ≤ sumJet f ps := by
  induction ps with
  | nil => simp [sumJet]
  | cons p ps ih =>
    have hp := hf p
    change 0 ≤ f p + sumJet f ps
    omega

theorem normV_nonnegative (ps : List Jet) : 0 ≤ normV ps := by
  exact sumJet_nonnegative _ (fun p => square_nonnegative (V p)) ps

theorem dotUV_zero_of_normV_zero (ps : List Jet) :
    normV ps = 0 → dotUV ps = 0 := by
  induction ps with
  | nil => intro _; rfl
  | cons p ps ih =>
    intro h
    change V p * V p + normV ps = 0 at h
    have hv0 := square_nonnegative (V p)
    have ht0 := normV_nonnegative ps
    have hv : V p = 0 := square_zero (V p) (by omega)
    have ht : normV ps = 0 := by omega
    change U p * V p + dotUV ps = 0
    rw [hv, ih ht]
    simp

def shiftedNorm (c : Int) (ps : List Jet) : Int :=
  sumJet (fun p => (U p - c * V p) * (U p - c * V p)) ps

theorem shiftedNorm_nonnegative (c : Int) (ps : List Jet) :
    0 ≤ shiftedNorm c ps := by
  exact sumJet_nonnegative _ (fun p => square_nonnegative (U p - c * V p)) ps

theorem shiftedNorm_formula (c : Int) (ps : List Jet) :
    shiftedNorm c ps = normU ps - 2 * c * dotUV ps + c * c * normV ps := by
  induction ps with
  | nil => simp [shiftedNorm, normU, normV, dotUV, sumJet]
  | cons p ps ih =>
    change (U p - c * V p) * (U p - c * V p) + shiftedNorm c ps =
      (U p * U p + normU ps) - 2 * c * (U p * V p + dotUV ps) +
        c * c * (V p * V p + normV ps)
    rw [ih]
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
      Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
    omega

theorem shiftedNorm_zero_dots (c : Int) (ps : List Jet) :
    shiftedNorm c ps = 0 →
      dotUA ps = c * dotVA ps ∧ dotUB ps = c * dotVB ps := by
  induction ps with
  | nil => intro _; simp [dotUA, dotVA, dotUB, dotVB, sumJet]
  | cons p ps ih =>
    intro h
    change (U p - c * V p) * (U p - c * V p) + shiftedNorm c ps = 0 at h
    have hp0 := square_nonnegative (U p - c * V p)
    have ht0 := shiftedNorm_nonnegative c ps
    have hpz := square_zero (U p - c * V p) (by omega)
    have hp : U p = c * V p := by omega
    have htz : shiftedNorm c ps = 0 := by omega
    obtain ⟨ha, hb⟩ := ih htz
    constructor
    · change U p * A p + dotUA ps = c * (V p * A p + dotVA ps)
      rw [hp, ha]
      simp [Int.mul_add, Int.mul_assoc]
    · change U p * B p + dotUB ps = c * (V p * B p + dotVB ps)
      rw [hp, hb]
      simp [Int.mul_add, Int.mul_assoc]

theorem lower_shiftedNorm (m N : Int) (ps : List Jet)
    (he : normU ps + (m * m - 1) * normV ps = N * m)
    (hx : 2 * dotUV ps = N) :
    shiftedNorm (m - 1) ps = N - 2 * (m - 1) * normV ps := by
  have hu : normU ps = N * m - (m * m - 1) * normV ps := by omega
  rw [shiftedNorm_formula, hu, ← hx]
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
    Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
  omega

theorem upper_shiftedNorm (m N : Int) (ps : List Jet)
    (he : normU ps + (m * m - 1) * normV ps = N * m)
    (hx : 2 * dotUV ps = N) :
    shiftedNorm (m + 1) ps = 2 * (m + 1) * normV ps - N := by
  have hu : normU ps = N * m - (m * m - 1) * normV ps := by omega
  rw [shiftedNorm_formula, hu, ← hx]
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
    Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
  omega

theorem lower_endpoint_relation (m : Int) (ps : List Jet)
    (hc : normV ps + 2 * (dotUA ps + (m * m - 1) * dotVB ps) = 0)
    (hl : dotUB ps + dotVA ps = 0)
    (hz : shiftedNorm (m - 1) ps = 0) :
    normV ps + 4 * (m - 1) * dotVB ps = 0 := by
  obtain ⟨ha, hb⟩ := shiftedNorm_zero_dots (m - 1) ps hz
  have hva : dotVA ps = -((m - 1) * dotVB ps) := by omega
  rw [ha, hva] at hc
  simp only [Int.mul_neg, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
    Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right] at hc ⊢
  omega

theorem upper_endpoint_relation (m : Int) (ps : List Jet)
    (hc : normV ps + 2 * (dotUA ps + (m * m - 1) * dotVB ps) = 0)
    (hl : dotUB ps + dotVA ps = 0)
    (hz : shiftedNorm (m + 1) ps = 0) :
    normV ps - 4 * (m + 1) * dotVB ps = 0 := by
  obtain ⟨ha, hb⟩ := shiftedNorm_zero_dots (m + 1) ps hz
  have hva : dotVA ps = -((m + 1) * dotVB ps) := by omega
  rw [ha, hva] at hc
  simp only [Int.mul_neg, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
    Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right] at hc ⊢
  omega

/-- Full necessary interval spectrum for arbitrary first-order jets. Both
vanishing-norm endpoints are repaired into neighboring open intervals. -/
theorem jet_constraints_spectrum (m N : Int) (hm : 2 ≤ m) (hN : 0 < N)
    (ps : List Jet)
    (he : normU ps + (m * m - 1) * normV ps = N * m)
    (hx : 2 * dotUV ps = N)
    (hc : normV ps + 2 * (dotUA ps + (m * m - 1) * dotVB ps) = 0)
    (hl : dotUB ps + dotVA ps = 0) :
    ∃ n s : Int, N = 2 * n ∧ 1 ≤ s ∧
      2 * (m - 1) * s + 1 ≤ n ∧ n ≤ 2 * (m + 1) * s - 1 := by
  let n := dotUV ps
  let s := -(dotUA ps + (m * m - 1) * dotVB ps)
  have hn : N = 2 * n := by omega
  have hs : normV ps = 2 * s := by omega
  have hs0 : 0 < normV ps := by
    have hv0 := normV_nonnegative ps
    by_cases hz : normV ps = 0
    · have hd := dotUV_zero_of_normV_zero ps hz
      omega
    · omega
  have hs1 : 1 ≤ s := by omega
  have hln := shiftedNorm_nonnegative (m - 1) ps
  have hun := shiftedNorm_nonnegative (m + 1) ps
  have hlf := lower_shiftedNorm m N ps he hx
  have huf := upper_shiftedNorm m N ps he hx
  by_cases hzero : shiftedNorm (m - 1) ps = 0
  · have hrel := lower_endpoint_relation m ps hc hl hzero
    have hcoef : 0 ≤ 4 * (m - 1) := by omega
    have hb : dotVB ps ≤ -1 := by
      by_cases h : dotVB ps ≤ -1
      · exact h
      · have hb0 : 0 ≤ dotVB ps := by omega
        have hprod := Int.mul_nonneg hcoef hb0
        omega
    have hprod := Int.mul_le_mul_of_nonneg_left hb hcoef
    simp only [Int.mul_neg_one] at hprod
    have hslarge : 2 * (m - 1) ≤ s := by omega
    have hne : n = 2 * (m - 1) * s := by
      rw [hn, hs] at hlf
      simp only [Int.sub_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm,
        Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right, Int.one_mul] at hlf ⊢
      omega
    refine ⟨n, s - 1, hn, by omega, ?_, ?_⟩
    · rw [hne]
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
        Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
      omega
    · rw [hne]
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
        Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
      omega
  · by_cases hzero2 : shiftedNorm (m + 1) ps = 0
    · have hrel := upper_endpoint_relation m ps hc hl hzero2
      have hcoef : 0 ≤ 4 * (m + 1) := by omega
      have hb : 1 ≤ dotVB ps := by
        by_cases h : 1 ≤ dotVB ps
        · exact h
        · have hb0 : dotVB ps ≤ 0 := by omega
          have hprod := Int.mul_nonpos_of_nonneg_of_nonpos hcoef hb0
          omega
      have hprod := Int.mul_le_mul_of_nonneg_left hb hcoef
      simp only [Int.mul_one] at hprod
      have hslarge : 2 * (m + 1) ≤ s := by omega
      have hne : n = 2 * (m + 1) * s := by
        rw [hn, hs] at huf
        simp only [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm,
          Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right, Int.one_mul] at huf ⊢
        omega
      refine ⟨n, s + 1, hn, by omega, ?_, ?_⟩
      · rw [hne]
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
          Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
        omega
      · rw [hne]
        simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.add_mul,
          Int.mul_one, Int.one_mul, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right]
        omega
    · refine ⟨n, s, hn, hs1, ?_, ?_⟩
      · rw [hn, hs] at hlf
        simp only [Int.sub_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm,
          Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right, Int.one_mul] at hlf ⊢
        omega
      · rw [hn, hs] at huf
        simp only [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_comm,
          Int.mul_left_comm, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add,
        twice_left, twice_right, four_left, four_right, Int.one_mul] at huf ⊢
        omega

/-- End-to-end NECESSARY spectrum, from literal equality of all polynomial
coefficients. The summands and R have arbitrary finite degree. -/
theorem polynomial_sos_spectrum (m N : Int) (hm : 2 ≤ m) (hN : 0 < N)
    (R : Coeffs) (ps : List Coeffs)
    (hsos : CoeffEq (polySos ps) (polyScale N (family (m * m - 1) m R))) :
    ∃ n s : Int, N = 2 * n ∧ 1 ≤ s ∧
      2 * (m - 1) * s + 1 ≤ n ∧ n ≤ 2 * (m + 1) * s - 1 := by
  obtain ⟨he, hx, hc, hl⟩ := polynomial_sos_constraints (m * m - 1) m N R ps hsos
  exact jet_constraints_spectrum m N hm hN (ps.map (jet (m * m - 1))) he hx hc hl

/-- A degree-free least-multiplier bound follows from the full interval result.
The least-bound/all-degrees observation also appears independently in Agent 25's
`arbitrary-degree-quotient-lift-agent25.md`; full spectrum is the extension here. -/
theorem polynomial_sos_least_bound (m N : Int) (hm : 2 ≤ m) (hN : 0 < N)
    (R : Coeffs) (ps : List Coeffs)
    (hsos : CoeffEq (polySos ps) (polyScale N (family (m * m - 1) m R))) :
    4 * m - 2 ≤ N := by
  obtain ⟨n, s, hn, hs, hlo, hhi⟩ := polynomial_sos_spectrum m N hm hN R ps hsos
  have hp := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ 2 * (m - 1) by omega)
  simp only [Int.mul_one] at hp
  omega

end IntegralSosJet27

#print axioms IntegralSosJet27.jet_congr
#print axioms IntegralSosJet27.jet_add
#print axioms IntegralSosJet27.jet_scale
#print axioms IntegralSosJet27.jet_mul_horner
#print axioms IntegralSosJet27.jet_mul
#print axioms IntegralSosJet27.jet_sos
#print axioms IntegralSosJet27.jet_quadratic
#print axioms IntegralSosJet27.jet_squared_modulus_multiple
#print axioms IntegralSosJet27.jet_family
#print axioms IntegralSosJet27.polynomial_sos_constraints
#print axioms IntegralSosJet27.polynomial_sos_parities
#print axioms IntegralSosJet27.shiftedNorm_formula
#print axioms IntegralSosJet27.shiftedNorm_zero_dots
#print axioms IntegralSosJet27.lower_endpoint_relation
#print axioms IntegralSosJet27.upper_endpoint_relation
#print axioms IntegralSosJet27.jet_constraints_spectrum
#print axioms IntegralSosJet27.polynomial_sos_spectrum
#print axioms IntegralSosJet27.polynomial_sos_least_bound
