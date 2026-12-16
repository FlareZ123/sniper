/-- Generic kernel-checked positivity bridge for exact nonnegative-coefficient certificates.
This file formalizes the final implication used by the A123 scalar certificate:
a positive coefficient on one monomial forces strict positivity when every
variable is positive. It does NOT encode or independently certify the concrete
SymPy coefficient tables in cone_class_connected123.py. -/
structure ConeTerm where
  coeff : Nat
  aExp : Nat
  bExp : Nat
  cExp : Nat
  hExp : Nat
  deriving DecidableEq, Repr

def coneMonomial (t : ConeTerm) (a b c h : Nat) : Nat :=
  a ^ t.aExp * b ^ t.bExp * c ^ t.cExp * h ^ t.hExp

def coneTermValue (t : ConeTerm) (a b c h : Nat) : Nat :=
  t.coeff * coneMonomial t a b c h

def conePolyEval (terms : List ConeTerm) (a b c h : Nat) : Nat :=
  match terms with
  | [] => 0
  | t :: ts => coneTermValue t a b c h + conePolyEval ts a b c h

theorem coneMonomial_pos (t : ConeTerm) (a b c h : Nat)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hh : 0 < h) :
    0 < coneMonomial t a b c h := by
  unfold coneMonomial
  have h1 : 0 < a ^ t.aExp := Nat.pow_pos ha
  have h2 : 0 < b ^ t.bExp := Nat.pow_pos hb
  have h3 : 0 < c ^ t.cExp := Nat.pow_pos hc
  have h4 : 0 < h ^ t.hExp := Nat.pow_pos hh
  exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos h1 h2) h3) h4

theorem coneTermValue_pos (t : ConeTerm) (a b c h : Nat)
    (ht : 0 < t.coeff)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hh : 0 < h) :
    0 < coneTermValue t a b c h := by
  unfold coneTermValue
  exact Nat.mul_pos ht (coneMonomial_pos t a b c h ha hb hc hh)

theorem conePolyEval_pos_of_mem (terms : List ConeTerm) (t : ConeTerm)
    (a b c h : Nat) (hmem : t ∈ terms)
    (ht : 0 < coneTermValue t a b c h) :
    0 < conePolyEval terms a b c h := by
  induction terms with
  | nil => simp at hmem
  | cons u us ih =>
      simp only [List.mem_cons] at hmem
      simp [conePolyEval]
      cases hmem with
      | inl heq => subst t; omega
      | inr htail =>
          have htailpos := ih htail
          omega

theorem coneCertificate_strict (terms : List ConeTerm) (t : ConeTerm)
    (a b c h : Nat) (hmem : t ∈ terms) (hcoeff : 0 < t.coeff)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hh : 0 < h) :
    0 < conePolyEval terms a b c h := by
  apply conePolyEval_pos_of_mem terms t a b c h hmem
  exact coneTermValue_pos t a b c h hcoeff ha hb hc hh


/-- The A123 Schur gate forces an explicit positive lower bound on every
nonconstant Laplacian Rayleigh quotient. This theorem records the equivalent
cross-multiplied rational inequality, avoiding division in the formal core. -/
theorem cone_spectral_gap_crossmul
    (A U L c gamma : Rat)
    (_hU : 0 < U) (_hL : 0 < L) (hc : 0 < c) (hgamma : 0 ≤ gamma)
    (hden : 0 < L - c * gamma)
    (hgate : 1 ≤ (A + U * gamma) * (L - c * gamma)) :
    1 - A * L ≤ U * gamma * L := by
  let S : Rat := A + U * gamma
  have hSpos : 0 < S := by
    by_cases hS : 0 < S
    · exact hS
    · have hSle : S ≤ 0 := (Rat.not_lt).1 hS
      have hprodle : S * (L - c * gamma) ≤ 0 := by
        calc
          S * (L - c * gamma) ≤ 0 * (L - c * gamma) :=
            Rat.mul_le_mul_of_nonneg_right hSle (Rat.le_of_lt hden)
          _ = 0 := by simp
      have hgate' : 1 ≤ S * (L - c * gamma) := by simpa [S] using hgate
      have hbad : (1 : Rat) ≤ 0 := Rat.le_trans hgate' hprodle
      have h01 : (0 : Rat) < 1 := by decide
      exact False.elim ((Rat.not_lt).2 hbad h01)
  have hcgam : 0 ≤ c * gamma := Rat.mul_nonneg (Rat.le_of_lt hc) hgamma
  have hneg : -(c * gamma) ≤ 0 := by
    have h := Rat.neg_le_neg hcgam
    simpa using h
  have hdenle : L - c * gamma ≤ L := by
    have h : L + -(c * gamma) ≤ L + 0 := (Rat.add_le_add_left).2 hneg
    rw [Rat.add_zero] at h
    simpa [Rat.sub_eq_add_neg] using h
  have hmono : S * (L - c * gamma) ≤ S * L :=
    Rat.mul_le_mul_of_nonneg_left hdenle (Rat.le_of_lt hSpos)
  have hgate' : 1 ≤ S * (L - c * gamma) := by simpa [S] using hgate
  have hSL : 1 ≤ S * L := Rat.le_trans hgate' hmono
  have hExpand : S * L = A * L + U * gamma * L := by
    dsimp [S]
    rw [Rat.add_mul]
  have hsum : 1 ≤ A * L + U * gamma * L := by
    calc
      1 ≤ S * L := hSL
      _ = A * L + U * gamma * L := hExpand
  have hfinal : -(A * L) + 1 ≤ -(A * L) + (A * L + U * gamma * L) :=
    (Rat.add_le_add_left).2 hsum
  calc
    1 - A * L = -(A * L) + 1 := by rw [Rat.sub_eq_add_neg, Rat.add_comm]
    _ ≤ -(A * L) + (A * L + U * gamma * L) := hfinal
    _ = U * gamma * L := by
      rw [← Rat.add_assoc, Rat.neg_add_cancel, Rat.zero_add]

#print axioms cone_spectral_gap_crossmul
