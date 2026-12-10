import Std

namespace NBPortResponse2

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

-- An eigenmode of the port response, with nonnegative squared amplitude z.
theorem mode_bounds (t l c z g : Rat) (ht : 0 ≤ t) (hl : 0 ≤ l)
    (hc : l ≤ c) (hz : 0 ≤ z) (hg : (1+t*l)*g=z) :
    0 ≤ g ∧ g ≤ z ∧ z ≤ (1+t*c)*g := by
  have htl := Rat.mul_nonneg ht hl
  have hp : 0 < 1+t*l := by grind
  have h0 : 0*(1+t*l) ≤ g*(1+t*l) := by grind
  have hgn := Rat.le_of_mul_le_mul_right h0 hp
  have h1 := Rat.mul_nonneg htl hgn
  have h2 := Rat.mul_le_mul_of_nonneg_left hc ht
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 hgn
  exact ⟨hgn,by grind,by grind⟩

theorem mode_moment (t l c z g : Rat) (ht : 0 ≤ t) (hl : 0 ≤ l)
    (hc : l ≤ c) (hz : 0 ≤ z) (hg : (1+t*l)*g=z) :
    z-g=t*l*g ∧ z-g ≤ t*l*z ∧ t*l*z ≤ (1+t*c)*(z-g) := by
  obtain ⟨h0,h1,h2⟩ := mode_bounds t l c z g ht hl hc hz hg
  have htl := Rat.mul_nonneg ht hl
  have ha := Rat.mul_le_mul_of_nonneg_left h1 htl
  have hb := Rat.mul_le_mul_of_nonneg_left h2 htl
  exact ⟨by grind,by grind,by grind⟩

theorem mode_equality (t l z g : Rat) (ht : 0 < t) (hl : 0 < l)
    (hg : (1+t*l)*g=z) : g=z ↔ z=0 := by
  have hp := Rat.mul_pos ht hl
  constructor
  · intro h
    rw [h] at hg
    grind
  · intro h
    have hp2 : 0 < 1+t*l := by grind
    have he : (1+t*l)*g=0 := by grind
    have h1 : g*(1+t*l) ≤ 0*(1+t*l) := by grind
    have h2 : 0*(1+t*l) ≤ g*(1+t*l) := by grind
    have ha := Rat.le_of_mul_le_mul_right h1 hp2
    have hb := Rat.le_of_mul_le_mul_right h2 hp2
    grind

-- Aggregate the exact attenuation and first-moment bounds over all modes.
theorem sum_modes {I : Type} (xs : List I) (t c : Rat) (l z g : I → Rat)
    (ht : 0 ≤ t) (h : ∀ i ∈ xs, 0 ≤ l i ∧ l i ≤ c ∧ 0 ≤ z i ∧ (1+t*l i)*g i=z i) :
    sumOn xs g ≤ sumOn xs z ∧ sumOn xs z ≤ (1+t*c)*sumOn xs g ∧
    sumOn xs z-sumOn xs g ≤ t*sumOn xs (fun i => l i*z i) ∧
    t*sumOn xs (fun i => l i*z i) ≤ (1+t*c)*(sumOn xs z-sumOn xs g) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons i xs ih =>
    obtain ⟨h0,h1,h2,h3⟩ := h i (by simp)
    have hb := mode_bounds t (l i) c (z i) (g i) ht h0 h1 h2 h3
    have hm := mode_moment t (l i) c (z i) (g i) ht h0 h1 h2 h3
    have hh := ih (fun j hj => h j (by simp [hj]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Exact Foster harmonic-degree loss; no asymptotic approximation.
theorem share_loss_identity (s t ell : Rat) (h : ell*(1-s*t)=s+t-2*s*t) :
    s+t-ell+(s-t)*(s-t)+s*t*ell=s*s+t*t := by grind

theorem sum_share_loss {I : Type} (xs : List I) (s t ell : I → Rat)
    (h : ∀ i ∈ xs, ell i*(1-s i*t i)=s i+t i-2*s i*t i) :
    sumOn xs (fun i => s i+t i-ell i)+sumOn xs (fun i => (s i-t i)*(s i-t i))+
      sumOn xs (fun i => s i*t i*ell i)=sumOn xs (fun i => s i*s i+t i*t i) := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons i xs ih =>
    have hi := share_loss_identity (s i) (t i) (ell i) (h i (by simp))
    have hh := ih (fun j hj => h j (by simp [hj]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Universal single-base-current approximation when min degree D>=3.
theorem degree_attenuation (D t c v g : Rat) (hD : 2 < D) (htc : (D-2)*(t*c) ≤ 1)
    (hg : 0 ≤ g) (hv : v ≤ (1+t*c)*g) : (D-2)*v ≤ (D-1)*g := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hv (by grind : 0 ≤ D-2)
  have h2 := Rat.mul_le_mul_of_nonneg_right htc hg
  grind

-- Quantitative degree concentration from the reciprocal-degree sum.
theorem harmonic_deficit (D d eps x : Rat) (hD : 0 < D) (_he : 0 ≤ eps)
    (hd : (1+eps)*D ≤ d) (hx : 0 ≤ x) (hrec : d*x=D) :
    (1+eps)*(1-x) ≥ eps := by
  have h := Rat.mul_le_mul_of_nonneg_right hd hx
  have h' : (1+eps)*x*D ≤ 1*D := by grind
  have hh := Rat.le_of_mul_le_mul_right h' hD
  grind

#print axioms mode_bounds
#print axioms mode_moment
#print axioms mode_equality
#print axioms sum_modes
#print axioms share_loss_identity
#print axioms sum_share_loss
#print axioms degree_attenuation
#print axioms harmonic_deficit
end NBPortResponse2
