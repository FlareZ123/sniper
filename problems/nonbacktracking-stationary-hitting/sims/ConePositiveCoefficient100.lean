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

#print axioms coneCertificate_strict
