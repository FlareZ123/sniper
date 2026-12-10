import Std

/-! Independent algebraic core of the two-factor oblique-section lemma.
The real-analytic passage from Cantorval endpoints to gaps is in the manuscript.
The statements below are exact rational analogues; no real topology is claimed. -/
namespace ObliqueCantorval68

def cut (A B : Rat → Prop) (s x : Rat) : Prop := A x ∧ B (x-s)

/-- Oppositely facing gaps produce an isolated point in the intersection. -/
theorem oppositeGap (A B : Rat → Prop) (a b c d : Rat)
    (hab : a < b) (hcd : c < d) (hb : A b) (hc : B c)
    (hA : ∀ x : Rat, a < x → x < b → ¬ A x)
    (hB : ∀ x : Rat, c < x → x < d → ¬ B x) :
    cut A B (b-c) b ∧
      a < b ∧ b < b+(d-c) ∧
      ∀ x : Rat, a < x → x < b+(d-c) → cut A B (b-c) x → x = b := by
  refine ⟨⟨hb, ?_⟩, hab, by grind, ?_⟩
  · have h : b-(b-c)=c := by grind
    simpa only [h] using hc
  · intro x hl hr hx
    by_cases h : x < b
    · exact False.elim (hA x hl h hx.1)
    · by_cases h' : b < x
      · exact False.elim (hB (x-(b-c)) (by grind) (by grind) hx.2)
      · grind

/-- Uniform nondegenerate interval when the two left endpoints nearly coincide. -/
theorem robustOverlap (A B : Rat → Prop) (u v L s : Rat)
    (hL : 0 < L) (hl : u-L/4 < v+s) (hr : v+s < u+L/4)
    (hA : ∀ x : Rat, u ≤ x → x ≤ u+L → A x)
    (hB : ∀ x : Rat, v ≤ x → x ≤ v+L → B x) :
    u+L/4 < u+3*L/4 ∧
      ∀ x : Rat, u+L/4 ≤ x → x ≤ u+3*L/4 → cut A B s x := by
  refine ⟨by grind, ?_⟩
  intro x hx1 hx2
  exact ⟨hA x (by grind) (by grind), hB (x-s) (by grind) (by grind)⟩

/-- The gap alignment parameter meets the overlap hypothesis if both endpoints
are sufficiently close to the starts of the selected intervals. -/
theorem alignment (u v b c L : Rat)
    (hb1 : u-L/8 < b) (hb2 : b < u)
    (hc1 : v-L/8 < c) (hc2 : c < v) :
    u-L/4 < v+(b-c) ∧ v+(b-c) < u+L/4 := by grind

/-- Gap endpoint alignment is injective when the second endpoint stays fixed. -/
theorem alignmentInjective (b₁ b₂ c : Rat) (h : b₁-c = b₂-c) : b₁=b₂ := by grind

/-- An invertible 2x2 matrix with neither row mixing the coordinates is monomial. -/
theorem nonmixingMonomial (a b c d : Rat) (hdet : a*d-b*c ≠ 0)
    (h1 : a=0 ∨ b=0) (h2 : c=0 ∨ d=0) :
    (b=0 ∧ c=0 ∧ a≠0 ∧ d≠0) ∨ (a=0 ∧ d=0 ∧ b≠0 ∧ c≠0) := by
  rcases h1 with ha | hb <;> rcases h2 with hc | hd <;> grind

/-- The exact scalar-coordinate description of a line section.  Use scaled
sets A = alpha*M and B = (-beta)*N; no division is needed for the converse. -/
def scaled (A : Rat → Prop) (a z : Rat) : Prop := ∃ x, A x ∧ a*x=z

theorem exactSection (M N : Rat → Prop) (α β s z : Rat) :
    (∃ x y, M x ∧ N y ∧ α*x+β*y=s ∧ α*x=z) ↔
    cut (scaled M α) (scaled N (-β)) s z := by
  constructor
  · rintro ⟨x,y,hx,hy,hline,hz⟩
    exact ⟨⟨x,hx,hz⟩, ⟨y,hy,by grind⟩⟩
  · rintro ⟨⟨x,hx,hz⟩,⟨y,hy,hyz⟩⟩
    exact ⟨x,y,hx,hy,by grind,hz⟩

/-- A nonzero scalar coordinate determines a point of the line uniquely. -/
theorem sectionInjective (α β s x₁ x₂ y₁ y₂ : Rat)
    (ha : α≠0) (hb : β≠0)
    (h₁ : α*x₁+β*y₁=s) (h₂ : α*x₂+β*y₂=s)
    (hz : α*x₁=α*x₂) : x₁=x₂ ∧ y₁=y₂ := by
  constructor <;> grind

#print axioms oppositeGap
#print axioms robustOverlap
#print axioms alignment
#print axioms alignmentInjective
#print axioms nonmixingMonomial
#print axioms exactSection
#print axioms sectionInjective
end ObliqueCantorval68
