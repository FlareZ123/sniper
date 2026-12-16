import Std

/-! Arithmetic lemmas used by Agent 14's mixed-odd cutoff shortcuts.
These are supporting scalar statements, not a formalization of the finite
abelian group conjecture or the entire branch certificate. -/
namespace MixedOddCutoff14

theorem credit_mono (q h a z zp : Int) (ha : a ≤ h) (hz : z ≤ zp) :
    q*a+(h-a)*z ≤ q*a+(h-a)*zp := by
  have hmul := Int.mul_le_mul_of_nonneg_left hz (show 0 ≤ h-a by omega)
  omega

theorem extraction_mono (D L Lp t : Int) (ht : 0 ≤ t) (hL : L ≤ Lp)
    (h : D ≤ t*(L-t)) : D ≤ t*(Lp-t) := by
  have hmul := Int.mul_le_mul_of_nonneg_left
    (show L-t ≤ Lp-t by omega) ht
  omega

theorem five_bin_credit (m q z f : Int)
    (hF : 4*f ≤ m*m+2*m+5)
    (hZ : m*m+2*m-4 ≤ 20*z) :
    q ≤ z ∨ f ≤ 3*q+2*z := by
  omega

theorem faithful_scalar (c t r alpha : Int) (hc : 0 < c) (ht : 0 < t)
    (hr : 0 ≤ r) (hrc : r < c)
    (hbound : (c*t+r)*(c*t+1-r) ≤ c*t*(t+1)*alpha) :
    (c-alpha)*t ≤ c := by
  have hrc' : r ≤ c := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hrc' hr
  have h2 := Int.mul_le_mul_of_nonneg_left hrc' (show 0 ≤ c by omega)
  have hsq : r*r ≤ c*c := by omega
  have hct := Int.mul_nonneg (show 0 ≤ c by omega) (show 0 ≤ t by omega)
  have hid : (c*t+r)*(c*t+1-r) = c*c*t*t+c*t+r-r*r := by grind
  have hid2 : c*c*(t*t-1) = c*c*t*t-c*c := by grind
  have hlo : c*c*(t*t-1) ≤ (c*t+r)*(c*t+1-r) := by omega
  by_cases hh : (c-alpha)*t ≤ c
  · exact hh
  · have hh' : c < (c-alpha)*t := by omega
    have hp : 0 < c*(t+1) := Int.mul_pos hc (by omega)
    have hm := Int.mul_lt_mul_of_pos_right hh' hp
    have hsum : c*t*(t+1)*alpha+((c-alpha)*t)*(c*(t+1)) = c*c*t*(t+1) := by grind
    have hdif : c*c*t*(t+1)-c*(c*(t+1)) = c*c*(t*t-1) := by grind
    omega

theorem faithful_minus12 (c t r alpha : Int) (hc : 277 ≤ c) (ht : 0 < t)
    (hr : 0 ≤ r) (hrc : r < c)
    (hb : c*c < 12*(c*t+r))
    (hbound : (c*t+r)*(c*t+1-r) ≤ c*t*(t+1)*alpha) :
    c-12 ≤ alpha := by
  have hc' : 0 < c := by omega
  have hscalar := faithful_scalar c t r alpha hc' ht hr hrc hbound
  have hid : c*(t+1) = c*t+c := by grind
  have hsize : c*t+r < c*(t+1) := by omega
  have hc12 : c < 12*(t+1) := by
    by_cases h : c < 12*(t+1)
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left
        (show 12*(t+1) ≤ c by omega) (show 0 ≤ c by omega)
      have hmulid : c*(12*(t+1)) = 12*(c*(t+1)) := by grind
      omega
  have hc13 : c < 13*t := by omega
  by_cases h : c-12 ≤ alpha
  · exact h
  · have hmul := Int.mul_le_mul_of_nonneg_right
      (show 13 ≤ c-alpha by omega) (show 0 ≤ t by omega)
    omega

theorem faithful_minus14 (c t r alpha : Int) (hc : 68 ≤ c) (ht : 0 < t)
    (hr : 0 ≤ r) (hrc : r < c)
    (hb : c*c < 12*(c*t+r))
    (hbound : (c*t+r)*(c*t+1-r) ≤ c*t*(t+1)*alpha) :
    c-14 ≤ alpha := by
  have hc' : 0 < c := by omega
  have hscalar := faithful_scalar c t r alpha hc' ht hr hrc hbound
  have hid : c*(t+1) = c*t+c := by grind
  have hsize : c*t+r < c*(t+1) := by omega
  have hc12 : c < 12*(t+1) := by
    by_cases h : c < 12*(t+1)
    · exact h
    · have hmul := Int.mul_le_mul_of_nonneg_left
        (show 12*(t+1) ≤ c by omega) (show 0 ≤ c by omega)
      have hmulid : c*(12*(t+1)) = 12*(c*(t+1)) := by grind
      omega
  have hc15 : c < 15*t := by omega
  by_cases h : c-14 ≤ alpha
  · exact h
  · have hmul := Int.mul_le_mul_of_nonneg_right
      (show 15 ≤ c-alpha by omega) (show 0 ≤ t by omega)
    omega

theorem integer_branch (f : Int) : f ≤ 0 ∨ 1 ≤ f := by omega

theorem farkas_nonpositive (rows : List (Int × Int))
    (h : ∀ p ∈ rows, 0 ≤ p.1 ∧ p.2 ≤ 0) :
    (rows.map (fun p => p.1*p.2)).sum ≤ 0 := by
  induction rows with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ u ∈ ps, 0 ≤ u.1 ∧ u.2 ≤ 0 := by
      intro u hu
      exact h u (by simp [hu])
    have hmul := Int.mul_nonpos_of_nonneg_of_nonpos hp.1 hp.2
    have hs := ih hps
    change p.1*p.2+(ps.map (fun u => u.1*u.2)).sum ≤ 0
    omega

#print axioms credit_mono
#print axioms extraction_mono
#print axioms five_bin_credit
#print axioms faithful_scalar
#print axioms faithful_minus12
#print axioms faithful_minus14
#print axioms integer_branch
#print axioms farkas_nonpositive
end MixedOddCutoff14
