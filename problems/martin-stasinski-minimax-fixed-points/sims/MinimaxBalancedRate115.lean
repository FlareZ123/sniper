import Std

/-! Exact algebra and function composition used in the balanced inverse-disk
smoothing theorem. Complex analytic inverse/positivity and asymptotic tail
estimates are proved in the accompanying manuscript, not assumed here. -/
namespace MinimaxBalancedRate115

def geometric (p z : Rat) : Rat := p*z/(1-(1-p)*z)

def target (r t : Rat) : Rat := (t-1)*r/(t-r)

theorem target_gt_pole_iff (r t : Rat) (h : r<t) :
    t < target r t ↔ t*t < r*(2*t-1) := by
  have hp : 0<t-r := by grind
  have hn : t-r ≠ 0 := by grind
  have he : target r t * (t-r) = (t-1)*r := by
    unfold target
    exact Rat.div_mul_cancel hn
  constructor
  · intro ht
    have hlt : t*(t-r) < target r t*(t-r) := Rat.mul_lt_mul_of_pos_right ht hp
    rw [he] at hlt
    grind
  · intro hr
    have hlt : t*(t-r) < (t-1)*r := by grind
    rw [← he] at hlt
    exact Rat.lt_of_mul_lt_mul_right hlt (by grind)

/-- The squared-modulus identity for u=(1-z)/(1-z/t^2).
    x and y are the real and imaginary parts of z. -/
theorem balanced_circle (t x y : Rat) (ht : t≠0) :
    (1-x)^2+y^2 - t^2*((1-x/t^2)^2+(y/t^2)^2) =
      (1-1/t^2)*(x^2+y^2-t^2) := by
  have ht2 : t^2 ≠ 0 := by grind
  have h1 : (1/t^2)*t^2=1 := Rat.div_mul_cancel ht2
  have hx : (x/t^2)*t^2=x := Rat.div_mul_cancel ht2
  have hy : (y/t^2)*t^2=y := Rat.div_mul_cancel ht2
  grind

theorem balanced_parameter (t : Rat) (ht : 1<t) :
    0 < 1-1/t^2 ∧ 1-1/t^2 < 1 ∧
    0 < t/(t+1) ∧ t/(t+1)<1 ∧
    (1-1/t^2)*(t/(t+1))=1-1/t := by
  have ht0 : 0<t := by grind
  have ht2 : 0<t^2 := by
    rw [Rat.pow_succ,Rat.pow_one]
    exact Rat.mul_pos ht0 ht0
  have ht21 : 1<t^2 := by
    have he := Rat.mul_lt_mul_of_pos_right ht ht0
    rw [Rat.one_mul] at he
    rw [Rat.pow_succ,Rat.pow_one]
    grind
  have hplus : 0<t+1 := by grind
  have htne : t≠0 := by grind
  have ht2ne : t^2≠0 := by grind
  have hpne : t+1≠0 := by grind
  have h1 : 0<1/t^2 := by
    rw [Rat.div_def]
    exact Rat.mul_pos (by decide) (Rat.inv_pos.mpr ht2)
  have h2 : (1/t^2)*t^2=1 := Rat.div_mul_cancel ht2ne
  have h3 : 0<t/(t+1) := by
    rw [Rat.div_def]
    exact Rat.mul_pos ht0 (Rat.inv_pos.mpr hplus)
  have h4 : (t/(t+1))*(t+1)=t := Rat.div_mul_cancel hpne
  have h5 : (1/t)*t=1 := Rat.div_mul_cancel htne
  have hsmall : 1/t^2 < 1 := by
    apply Rat.lt_of_mul_lt_mul_right (c := t^2)
    · rw [h2,Rat.one_mul]
      exact ht21
    · exact Rat.le_of_lt ht2
  have hqsmall : t/(t+1) < 1 := by
    apply Rat.lt_of_mul_lt_mul_right (c := t+1)
    · rw [h4,Rat.one_mul]
      grind
    · exact Rat.le_of_lt hplus
  grind

/-- Actual involution of the composed map; no involution of the final G
    is assumed. The analytic proof establishes that H and F are PGFs. -/
theorem dual_conjugation {α : Type} (D H I K : α → α)
    (hD : ∀ x, D (D x)=x)
    (hIH : ∀ x, I (H x)=x)
    (hHI : ∀ x, H (I x)=x)
    (hK : ∀ x, K (D (K (D x)))=x) :
    let G := fun x => H (K (D (I (D x))))
    ∀ x, D (G (D (G x)))=x := by
  dsimp
  intro x
  simp only [hD,hIH,hK,hHI]

#print axioms target_gt_pole_iff
#print axioms balanced_circle
#print axioms balanced_parameter
#print axioms dual_conjugation
end MinimaxBalancedRate115
