import Lean
import Std

/-! Rational channel algebra and abstract injectivity/character checks.
    No real-logarithm, Fourier-analysis or entropy-DPI formalization is claimed. -/
namespace QuotientProjectionCritic

theorem projection_mix_comp (s t f g : Rat) :
    (1-t)*((1-s)*f+s*g)+t*g =
      (1-(s+t-s*t))*f+(s+t-s*t)*g := by grind

theorem projection_degradation (s t v f g : Rat)
    (h : s+(1-s)*v=t) :
    (1-v)*((1-s)*f+s*g)+v*g = (1-t)*f+t*g := by grind

theorem degradation_interval (s t v : Rat) (hs : s < 1)
    (hst : s ≤ t) (ht : t ≤ 1) (h : (1-s)*v=t-s) :
    0 ≤ v ∧ v ≤ 1 := by
  constructor
  · by_cases hv : 0 ≤ v
    · exact hv
    · have hlt : v < 0 := by grind
      have hm := Rat.mul_lt_mul_of_pos_left hlt (show 0 < 1-s by grind)
      grind
  · by_cases hv : v ≤ 1
    · exact hv
    · have hlt : 1 < v := by grind
      have hm := Rat.mul_lt_mul_of_pos_left hlt (show 0 < 1-s by grind)
      grind

theorem binary_block (p : Rat) :
    (1-2*p)+(2*p)/2=1-p ∧ (2*p)/2=p := by grind

theorem ternary_balanced_block (p : Rat) :
    (1-3*p*(1-p))+(3*p*(1-p))/3=(1-p)^2+p^2 ∧
      (3*p*(1-p))/3=p*(1-p) := by grind

theorem quintic_balanced_block (p : Rat) :
    1-((1-p)^5+p^5)=5*p*(1-p)*(1-p*(1-p)) := by grind

theorem commute_injective_nonfixed {S : Type} (A C : S → S)
    (hinj : Function.Injective C) (hcomm : ∀ x, A (C x) = C (A x))
    {d : S} (hd : A d ≠ d) : A (C d) ≠ C d := by
  intro h
  exact hd (hinj ((hcomm d).symm.trans h))

theorem mix_nonfixed (s x y : Rat) (hs : s < 1) (h : x ≠ y) :
    (1-s)*x+s*y ≠ y := by
  intro he
  have hz : (1-s)*(x-y)=0 := by grind
  rcases Rat.mul_eq_zero.mp hz with hz | hz <;> grind

theorem mul_nonpos_r (a b : Rat) (ha : a ≤ 0) (hb : 0 ≤ b) : a*b ≤ 0 := by
  have h := Rat.mul_le_mul_of_nonneg_right ha hb
  simpa using h

theorem mul_nonpos_l (a b : Rat) (ha : 0 ≤ a) (hb : b ≤ 0) : a*b ≤ 0 := by
  have h := Rat.mul_le_mul_of_nonneg_left hb ha
  simpa using h

theorem two_coordinate_chain_sign (hxx hxy hyy hx hy a b c d : Rat)
    (h1 : hxx ≤ 0) (h2 : hxy ≤ 0) (h3 : hyy ≤ 0)
    (h4 : 0 ≤ hx) (h5 : 0 ≤ hy) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hc : c ≤ 0) (hd : d ≤ 0) :
    hxx*a*a+2*hxy*a*b+hyy*b*b+hx*c+hy*d ≤ 0 := by
  have m1 := mul_nonpos_r _ _ h1 ha
  have m2 := mul_nonpos_r _ _ m1 ha
  have m3 := mul_nonpos_l _ _ (by decide : (0:Rat) ≤ 2) h2
  have m4 := mul_nonpos_r _ _ m3 ha
  have m5 := mul_nonpos_r _ _ m4 hb
  have m6 := mul_nonpos_r _ _ h3 hb
  have m7 := mul_nonpos_r _ _ m6 hb
  have m8 := mul_nonpos_l _ _ h4 hc
  have m9 := mul_nonpos_l _ _ h5 hd
  grind

-- A dual character with exactly one nontrivial evaluation is unique at that
-- coordinate whenever evaluations on the given generator list are injective.
theorem weight_one_character_unique {C I : Type} (eval : C → I → Bool)
    (hinj : Function.Injective eval) (i : I) (c d : C)
    (hc : ∀ j, eval c j = true ↔ j=i)
    (hd : ∀ j, eval d j = true ↔ j=i) : c=d := by
  apply hinj
  funext j
  cases h1 : eval c j <;> cases h2 : eval d j
  · rfl
  · have hh := (hc j).mpr ((hd j).mp h2)
    simp [h1] at hh
  · have hh := (hd j).mpr ((hc j).mp h1)
    simp [h2] at hh
  · rfl

-- Algebra behind the Markov-chain conditional mutual-information loss.
theorem conditional_loss_identity (hb hx hy hbx hby hxy hbxy : Rat)
    (markov : hbxy=hbx+hxy-hx) :
    (hb+hx-hbx)-(hb+hy-hby) = (hxy-hy)-(hbxy-hby) := by grind

-- Deleting an occurrence that maps to zero cannot remove a nonzero image.
theorem nonzero_image_unchanged {A B : Type} (f : A → B)
    (keep : A → Bool) (nonzero : B → Bool)
    (h : ∀ x, keep x = false → nonzero (f x) = false) (xs : List A) :
    ((xs.filter keep).map f).filter nonzero = (xs.map f).filter nonzero := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hk : keep a
    · have hz := h a hk
      simp [hk, hz, ih]
    · cases hz : nonzero (f a) <;> simp [hk, hz, ih]

#print axioms projection_mix_comp
#print axioms projection_degradation
#print axioms degradation_interval
#print axioms binary_block
#print axioms ternary_balanced_block
#print axioms quintic_balanced_block
#print axioms commute_injective_nonfixed
#print axioms mix_nonfixed
#print axioms mul_nonpos_r
#print axioms mul_nonpos_l
#print axioms two_coordinate_chain_sign
#print axioms weight_one_character_unique
#print axioms conditional_loss_identity
#print axioms nonzero_image_unchanged
end QuotientProjectionCritic
