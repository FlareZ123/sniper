import Std

/-!
# Literal polynomial first-order quotient identities for integer SOS

Agent 27. Polynomial coefficient conventions follow Agent 130's corrected
`IntegralSosPolynomial130.lean` (blob e6375f23adc54dbe1d0427f29bd5d8a6731490d0).
This standalone file adds the four-coordinate quotient by (X^2-D)^2.

All polynomial inputs and all SOS summands are arbitrary finite lists of
integer coefficients in ascending order. `CoeffEq` means equality at EVERY
zero-padded coefficient, and `polyMul` is actual Cauchy multiplication.
The final theorem obtains the four necessary arithmetic identities from a
literal polynomial SOS equality for (X^2-D)^2 R+X+m, with arbitrary R.
No summand-degree restriction or quotient identity is assumed.
-/

namespace IntegralSosJet27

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
        Int.mul_left_comm, Int.add_assoc, Int.add_comm, Int.add_left_comm]

theorem jet_mul_horner (D a : Int) (p q : Jet) :
    jetMul D ((a + D * V p, U p), (V p + D * B p, A p)) q =
      jetAdd (jetScale a q) (jetShift D (jetMul D p q)) := by
  apply Prod.ext <;> apply Prod.ext <;>
    simp [jetMul, jetAdd, jetScale, jetShift, U, V, A, B,
      Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_comm,
      Int.mul_left_comm, Int.add_assoc, Int.add_comm, Int.add_left_comm]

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
      simp [polySos, jet_add, jet_mul, ih, List.map,
        jetAdd, jetMul, normU, normV, dotUV, dotUA, dotVB, dotUB, dotVA,
        sumJet, U, V, A, B, Int.mul_add, Int.add_mul, Int.two_mul,
        Int.mul_assoc, Int.mul_comm, Int.mul_left_comm,
        Int.add_assoc, Int.add_comm, Int.add_left_comm] <;> omega

def quadratic (D : Int) : Coeffs := [-D, 0, 1]

/-- Actual coefficients of (X^2-D)^2 R+X+m. -/
def family (D m : Int) (R : Coeffs) : Coeffs :=
  polyAdd (polyMul (polyMul (quadratic D) (quadratic D)) R) [m, 1]

theorem jet_quadratic (D : Int) :
    jet D (quadratic D) = ((0, 0), (1, 0)) := by
  apply Prod.ext <;> apply Prod.ext <;>
    simp [quadratic, jet, U, V, A, B]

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
