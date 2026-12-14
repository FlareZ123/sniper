import RankTwoRational88Kernel53

/-! Independent semantic bridge from an actual rational two-factor matrix
factorization to the literal minor predicate used by the source certificate.
This file does not formalize the analytic real embedding of the witness. -/
namespace RankTwoFactorization53
open RankTwoRational88

/-- Factorization through a two-dimensional rational coordinate space. -/
def FactorRankLE2 (M : Mat4 Rat) : Prop :=
  ∃ U : Fin 4 → Fin 2 → Rat, ∃ V : Fin 2 → Fin 4 → Rat,
    ∀ i j, M i j = U i 0 * V 0 j + U i 1 * V 1 j

/-- Every matrix with an explicit two-coordinate rational factorization has
all three-by-three minors zero. No rank/minor equivalence is assumed. -/
theorem factorization_implies_minors (M : Mat4 Rat) (h : FactorRankLE2 M) :
    RankLE2 M := by
  obtain ⟨U, V, hUV⟩ := h
  intro i j k a b c
  simp only [det3, hUV]
  grind

/-- The literal rational interval box admits no factorization through two
rational coordinates; this concludes nonexistence for an actual rank witness. -/
theorem no_rational_two_factor_completion (M : Mat4 Rat) (hM : InBox M) :
    ¬ FactorRankLE2 M := by
  intro h
  exact no_rational_completion M hM (factorization_implies_minors M h)

#print axioms factorization_implies_minors
#print axioms no_rational_two_factor_completion
end RankTwoFactorization53
