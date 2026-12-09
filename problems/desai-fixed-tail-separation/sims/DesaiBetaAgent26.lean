import Std

/-! Agent26, beta-adjoint transform arithmetic. This checks exact rational
factorial integration weights and the positive-moment parity obstruction,
not the character interpretation, calculus, or field-degree argument. -/
namespace DesaiBetaAgent26
set_option maxHeartbeats 1000000

def fac : Nat → Rat
  | 0 => 1
  | t+1 => ((t:Rat)+1)*fac t

theorem fac_pos (t : Nat) : 0<fac t := by
  induction t with
  | zero => decide
  | succ t ih => exact Rat.mul_pos (by grind) ih

def beta (a b : Nat) : Rat := fac a * fac b / fac (a+b+1)

-- Exact factorial integration-by-parts recurrence for the monomial weight.
theorem beta_raise (a b : Nat) :
    ((a:Rat)+(b:Rat)+2)*beta (a+1) b = ((a:Rat)+1)*beta a b := by
  unfold beta
  rw [show (a+1)+b+1=(a+b+1)+1 by omega]
  rw [show fac (a+1)=((a:Rat)+1)*fac a from rfl,
      show fac ((a+b+1)+1)=(((a+b+1:Nat):Rat)+1)*fac (a+b+1) from rfl]
  have he : (((a+b+1:Nat):Rat)+1)=(a:Rat)+(b:Rat)+2 := by grind
  rw [he]
  have h1 := Rat.ne_of_gt (fac_pos (a+b+1))
  have h2 : (a:Rat)+(b:Rat)+2 ≠ 0 := by grind
  grind [Rat.div_def]

-- D has eigenvalue d on x^d(1-x)^e; D* acts on x^j as
-- (d+e+j+2)x^(j+1)-(j+1)x^j. Their beta pairing agrees exactly.
theorem beta_adjoint_monomial (d e j : Nat) :
    ((d:Rat)+(e:Rat)+(j:Rat)+2)*beta (d+j+1) e-
      ((j:Rat)+1)*beta (d+j) e = (d:Rat)*beta (d+j) e := by
  have h := beta_raise (d+j) e
  have he : ((d+j:Nat):Rat)=(d:Rat)+(j:Rat) := by grind
  rw [he] at h
  grind

-- A positive half-interval moment decreases under adding two powers.
def hm (xs : List (Nat × Rat)) (j : Nat) : Rat :=
  match xs with
  | [] => 0
  | (a,w)::ys => w/((a:Rat)+(j:Rat)+1)+hm ys j

theorem one_gap_nonneg (a j : Nat) (w : Rat) (hw : 0 ≤ w) :
    0 ≤ w/((a:Rat)+(j:Rat)+1)-w/((a:Rat)+(j:Rat)+3) := by
  have ha : 0 < (a:Rat)+(j:Rat)+1 := by grind
  have hb : 0 < (a:Rat)+(j:Rat)+3 := by grind
  have h1 := Rat.ne_of_gt ha
  have h2 := Rat.ne_of_gt hb
  have he : w/((a:Rat)+(j:Rat)+1)-w/((a:Rat)+(j:Rat)+3)=
      2*w*((a:Rat)+(j:Rat)+1)⁻¹*((a:Rat)+(j:Rat)+3)⁻¹ := by
    grind [Rat.div_def]
  rw [he]
  have hi : 0 < ((a:Rat)+(j:Rat)+1)⁻¹ := Rat.inv_pos.mpr ha
  have hj : 0 < ((a:Rat)+(j:Rat)+3)⁻¹ := Rat.inv_pos.mpr hb
  exact Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)≤2) hw) (Rat.le_of_lt hi)) (Rat.le_of_lt hj)

theorem one_gap_pos (a j : Nat) (w : Rat) (hw : 0 < w) :
    0 < w/((a:Rat)+(j:Rat)+1)-w/((a:Rat)+(j:Rat)+3) := by
  have ha : 0 < (a:Rat)+(j:Rat)+1 := by grind
  have hb : 0 < (a:Rat)+(j:Rat)+3 := by grind
  have h1 := Rat.ne_of_gt ha
  have h2 := Rat.ne_of_gt hb
  have he : w/((a:Rat)+(j:Rat)+1)-w/((a:Rat)+(j:Rat)+3)=
      2*w*((a:Rat)+(j:Rat)+1)⁻¹*((a:Rat)+(j:Rat)+3)⁻¹ := by
    grind [Rat.div_def]
  rw [he]
  have hi : 0 < ((a:Rat)+(j:Rat)+1)⁻¹ := Rat.inv_pos.mpr ha
  have hj : 0 < ((a:Rat)+(j:Rat)+3)⁻¹ := Rat.inv_pos.mpr hb
  exact Rat.mul_pos (Rat.mul_pos (Rat.mul_pos (by decide : (0:Rat)<2) hw) hi) hj

theorem hm_decrease (xs : List (Nat × Rat)) (j : Nat)
    (h : ∀ p ∈ xs, 0 ≤ p.2) : hm xs (j+2) ≤ hm xs j := by
  induction xs with
  | nil => simp [hm]
  | cons p ys ih =>
    rcases p with ⟨a,w⟩
    have hw := h (a,w) (by simp)
    have hy : ∀ q ∈ ys, 0 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    have hz := ih hy
    have hg := one_gap_nonneg a j w hw
    simp only [hm]
    have he : ((j+2:Nat):Rat)=(j:Rat)+2 := by grind
    rw [he]
    grind

theorem hm_strict_decrease (xs : List (Nat × Rat)) (j : Nat)
    (h : ∀ p ∈ xs, 0 ≤ p.2) (hp : ∃ p ∈ xs, 0 < p.2) : hm xs (j+2) < hm xs j := by
  induction xs with
  | nil => simp at hp
  | cons p ys ih =>
    rcases p with ⟨a,w⟩
    have hw := h (a,w) (by simp)
    have hy : ∀ q ∈ ys, 0 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    simp only [hm]
    have he : ((j+2:Nat):Rat)=(j:Rat)+2 := by grind
    rw [he]
    by_cases hwpos : 0 < w
    · have htail := hm_decrease ys j hy
      have hg := one_gap_pos a j w hwpos
      grind
    · have ht : ∃ q ∈ ys, 0 < q.2 := by
        obtain ⟨q,hq,hqpos⟩ := hp
        rcases List.mem_cons.mp hq with hq|hq
        · subst q; contradiction
        · exact ⟨q,hq,hqpos⟩
      have hz := ih hy ht
      have hg := one_gap_nonneg a j w hw
      grind

-- The f_3 gap between the parity-opposite equal-f_2 involution classes.
theorem involution_gap (n c : Rat) (h1 : n-1 ≠ 0) (h2 : n-2 ≠ 0)
    (h3 : c+1 ≠ 0) (h4 : c+3 ≠ 0) :
    (n+1)/((n-1)*(n-2))*
       ((3*n-6)/(4*(c+1))-(n+2)/(4*(c+3))-(n-4)/(2*(c+1))) =
       (n+1)*(n+2)/(2*(n-1)*(n-2)*(c+1)*(c+3)) := by
  simp only [Rat.div_def, Rat.inv_mul_rev]
  grind

#print axioms beta_raise
#print axioms beta_adjoint_monomial
#print axioms one_gap_nonneg
#print axioms one_gap_pos
#print axioms hm_decrease
#print axioms hm_strict_decrease
#print axioms involution_gap
end DesaiBetaAgent26
