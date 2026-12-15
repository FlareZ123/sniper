import Std

/-! Finite signed-moment analogue of the one-sign-change Laplace lemma.
The real integral/differentiation step is analytic, not formalized here. -/
namespace MittagJet38

def mass (l : List (Rat × Rat)) : Rat := (l.map Prod.snd).sum
def moment (l : List (Rat × Rat)) : Rat := (l.map fun p => p.1 * p.2).sum
def gap (s : Rat) (l : List (Rat × Rat)) : Rat :=
  (l.map fun p => (s - p.1) * p.2).sum

theorem mass_gap (s : Rat) (l : List (Rat × Rat)) :
    gap s l = s * mass l - moment l := by
  induction l with
  | nil => simp [gap,mass,moment,Rat.sub_eq_add_neg]; grind
  | cons p l ih =>
    simp [gap,mass,moment,List.sum_cons] at ih ⊢
    rw [ih]
    grind

theorem sum_nonneg (l : List Rat) (h : ∀ x ∈ l, 0 ≤ x) : 0 ≤ l.sum := by
  induction l with
  | nil => decide
  | cons a l ih =>
    rw [List.sum_cons]
    exact Rat.add_nonneg (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem sum_pos (l : List Rat) (h : ∀ x ∈ l, 0 ≤ x)
    (hs : ∃ x ∈ l, 0 < x) : 0 < l.sum := by
  induction l with
  | nil => simp at hs
  | cons a l ih =>
    rw [List.sum_cons]
    have ha := h a (by simp)
    have hl := sum_nonneg l (fun x hx => h x (by simp [hx]))
    obtain ⟨x,hx,hxp⟩ := hs
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · grind
    · have hp := ih (fun x hx => h x (by simp [hx])) ⟨x,hx,hxp⟩
      grind

/-- A nonzero sign-separated weighted measure with zero mass has strictly
negative first moment when positive below and negative above s. -/
theorem one_sign_change (s : Rat) (l : List (Rat × Rat))
    (h : ∀ p ∈ l, 0 ≤ (s-p.1)*p.2)
    (hs : ∃ p ∈ l, 0 < (s-p.1)*p.2)
    (hzero : mass l = 0) : moment l < 0 := by
  have hp : 0 < gap s l := by
    apply sum_pos
    · intro x hx
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
      exact h p hp
    · obtain ⟨p,hp,hpos⟩ := hs
      exact ⟨_,List.mem_map.mpr ⟨p,hp,rfl⟩,hpos⟩
  rw [mass_gap,hzero,Rat.mul_zero] at hp
  grind

/-- Fourth-order vanishing of G forces double vanishing of J=G''+w² G. -/
theorem fourth_zero_forces_double (w g0 g1 g2 g3 : Rat)
    (h0 : g0 = 0) (h1 : g1 = 0) (h2 : g2 = 0) (h3 : g3 = 0) :
    g2 + w*w*g0 = 0 ∧ g3 + w*w*g1 = 0 := by
  simp [h0,h1,h2,h3,Rat.mul_zero]; grind

/-- At a zero through second derivative, the third derivative equals J'. -/
theorem triple_orientation (w g1 g3 : Rat) (h1 : g1 = 0) :
    g3 + w*w*g1 = g3 := by simp [h1,Rat.mul_zero]; grind

#print axioms mass_gap
#print axioms sum_nonneg
#print axioms sum_pos
#print axioms one_sign_change
#print axioms fourth_zero_forces_double
#print axioms triple_orientation
end MittagJet38
