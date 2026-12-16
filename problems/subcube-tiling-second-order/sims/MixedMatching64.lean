import Std

/-! Finite combinatorial and arithmetic obligations in the weighted mixed
    matching companion. The probability/entropy analysis is not formalized. -/
namespace MixedMatching64

/-- The exact final membership after trimming R and adjoining A. -/
def final {E : Type} (M R A : E → Prop) (e : E) : Prop :=
  (M e ∧ ¬ R e) ∨ A e

/-- Removed labels are part of the old matching; new labels are disjoint from it.
    Keeping the final matching and both changed sets recovers the old matching. -/
theorem recover {E : Type} (M R A : E → Prop)
    (hR : ∀ e, R e → M e) (hA : ∀ e, A e → ¬ M e) (e : E) :
    M e ↔ (final M R A e ∧ ¬ A e) ∨ R e := by
  constructor
  · intro hm
    by_cases hr : R e
    · exact Or.inr hr
    · exact Or.inl ⟨Or.inl ⟨hm, hr⟩, fun ha => hA e ha hm⟩
  · intro h
    rcases h with ⟨hf, hna⟩ | hr
    · rcases hf with ⟨hm, _⟩ | ha
      · exact hm
      · exact False.elim (hna ha)
    · exact hR e hr

/-- The map (old matching, addition) -> (final matching, addition, removal)
    is injective on the original matching when the recorded sets are fixed. -/
theorem recover_injective {E : Type} (M₁ M₂ R₁ R₂ A₁ A₂ : E → Prop)
    (hr₁ : ∀ e, R₁ e → M₁ e) (ha₁ : ∀ e, A₁ e → ¬ M₁ e)
    (hr₂ : ∀ e, R₂ e → M₂ e) (ha₂ : ∀ e, A₂ e → ¬ M₂ e)
    (hf : ∀ e, final M₁ R₁ A₁ e ↔ final M₂ R₂ A₂ e)
    (hr : ∀ e, R₁ e ↔ R₂ e) (ha : ∀ e, A₁ e ↔ A₂ e) :
    ∀ e, M₁ e ↔ M₂ e := by
  intro e
  rw [recover M₁ R₁ A₁ hr₁ ha₁ e, recover M₂ R₂ A₂ hr₂ ha₂ e]
  rw [hf e, hr e, ha e]

/-- The pair weight is the final matching weight times the removed weight. -/
theorem pair_weight (retained removed added : Nat) :
    (retained * removed) * added = (retained * added) * removed := by
  ac_rfl

/-- Pool dilution: m(r-1) <= rm-1 for every positive pool size and count.
    This is the division-free form of (r-1)/(rm-1) <= 1/m. -/
theorem pool_pair_charge (r m : Nat) (hr : 1 ≤ r) (hm : 1 ≤ m) :
    m * (r - 1) ≤ r * m - 1 := by
  have h : r = (r - 1) + 1 := by omega
  have hm' : (r - 1) * m + m = r * m := by
    calc
      (r - 1) * m + m = (r - 1) * m + 1 * m := by rw [Nat.one_mul]
      _ = ((r - 1) + 1) * m := (Nat.add_mul ..).symm
      _ = r * m := congrArg (fun z => z * m) h.symm
  calc
    m * (r - 1) = (r - 1) * m := Nat.mul_comm ..
    _ ≤ (r - 1) * m + m - 1 := by omega
    _ = r * m - 1 := by rw [hm']

/-- Charge argument for weighted pruning. If all charge before the final
    deletion is within the initial excess, the last deletion costs at most C. -/
theorem prune_charge (prior last excess C : Nat)
    (hp : prior ≤ excess) (hl : last ≤ C) : prior + last ≤ excess + C := by
  omega

/-- A residual weight at least twice the reserve stays above the reserve
    after losing at most one reserve. -/
theorem reserve_after_loss (weight loss reserve : Nat)
    (hw : reserve + reserve ≤ weight) (hl : loss ≤ reserve) :
    reserve ≤ weight - loss := by omega

/-- The worst-case exponent arithmetic for c=1/(8K^2), delta=eps^(3c).
    All inequalities are written after clearing positive denominators. -/
theorem exponent_slack (K : Nat) (hK : 2 ≤ K) :
    K + 10 ≤ 4 * (K * K) ∧ 11 ≤ 8 * (K * K) ∧
    K ≤ 8 * (K * K) ∧ K + 2 < 8 * (K * K) := by
  have hmul : 2 * K ≤ K * K := Nat.mul_le_mul_right K hK
  omega

#print axioms recover
#print axioms recover_injective
#print axioms pair_weight
#print axioms pool_pair_charge
#print axioms prune_charge
#print axioms reserve_after_loss
#print axioms exponent_slack

end MixedMatching64
