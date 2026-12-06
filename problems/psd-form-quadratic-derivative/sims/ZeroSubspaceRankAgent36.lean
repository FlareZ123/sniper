import Std

/-! Exact rational algebra for the zero-subspace support theorem.  The
Gaussian integration by parts and matrix compactness arguments are in the
manuscript; the first result checks the radial identity on every monomial. -/
namespace ZeroSubspaceRankAgent36

def normalMoment : Nat → Rat
  | 0 => 1
  | 1 => 0
  | n+2 => (n+1 : Nat) * normalMoment n

def productMoment : List Nat → Rat
  | [] => 1
  | a::as => normalMoment a * productMoment as

def shiftedMoment : List Nat → Rat
  | [] => 0
  | a::as => normalMoment (a+2) * productMoment as + normalMoment a * shiftedMoment as

/-- E[||Z||² Z^alpha]=(k+|alpha|) E[Z^alpha] for arbitrary length
and exponents, including odd exponents where both sides vanish. -/
theorem radial_monomial (as : List Nat) :
    shiftedMoment as = (as.length + as.sum : Nat) * productMoment as := by
  induction as with
  | nil => simp [shiftedMoment, productMoment]
  | cons a as ih =>
    simp only [shiftedMoment, productMoment, normalMoment, ih, List.length_cons, List.sum_cons]
    push_cast
    grind

/-- The uniform regularizer loss: for a>=1, (a-1)/a²<=1/4. -/
theorem inverse_loss (a : Rat) : 4*(a-1) ≤ a*a := by
  have h : 0 ≤ (a-2)*(a-2) := by
    by_cases h : 0 ≤ a-2
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(a-2) := by grind
      have hp := Rat.mul_nonneg h' h'
      grind
  grind

/-- Cross-multiplied inverse-loss form avoiding division in the certificate. -/
theorem inverse_loss_scaled (a b : Rat) (ha : 1 ≤ a) (hb : b*a*a = a-1) :
    4*b ≤ 1 := by
  have hp : 0 < a := by grind
  have hs : 0 < a*a := Rat.mul_pos hp hp
  by_cases h : 4*b ≤ 1
  · exact h
  · have ht := Rat.mul_pos (show 0 < 4*b-1 by grind) hs
    have hl := inverse_loss a
    grind

/-- Sum of the rotational second variation inequalities, independent of
ambient dimension. `m_i` is a shifted Gaussian moment, `h_i` a diagonal
entry on the support. -/
theorem sum_le (ps : List (Rat × Rat)) (h : ∀ p ∈ ps, p.1 ≤ p.2) :
    (ps.map Prod.fst).sum ≤ (ps.map Prod.snd).sum := by
  induction ps with
  | nil => exact Rat.le_refl
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem rotation_trace (ps : List (Rat × Rat)) (k d : Nat) (w : Rat)
    (h : ∀ p ∈ ps, p.1 ≤ p.2)
    (hrad : (ps.map Prod.snd).sum = (k+d : Nat)*w) :
    (ps.map Prod.fst).sum ≤ (k+d : Nat)*w := by
  rw [← hrad]
  exact sum_le ps h

/-- Trace lower bound after imposing the regularizer first-order equations.
The real argument supplies t=sum(a_i-1)/a_i² and u=sum(a_i-1). -/
theorem trace_lower (degree c delta k f t u eps tr : Rat)
    (hd : 0 ≤ degree) (hf : c ≤ f) (hdelta : 0 ≤ delta) (ht : 4*t ≤ k)
    (hu : 0 ≤ u) (he : 0 ≤ eps)
    (htr : tr = degree*f - 2*delta*t + 2*eps*u) :
    2*tr ≥ 2*degree*c - delta*k := by
  have h1 := Rat.mul_nonneg hd (show 0 ≤ f-c by grind)
  have h2 := Rat.mul_nonneg hdelta (show 0 ≤ k-4*t by grind)
  have h3 := Rat.mul_nonneg he hu
  grind

#print axioms radial_monomial
#print axioms inverse_loss
#print axioms inverse_loss_scaled
#print axioms sum_le
#print axioms rotation_trace
#print axioms trace_lower
end ZeroSubspaceRankAgent36
