import Std
namespace ForestQuiverConnector22

def cutExponent (l m : Int) : Int := 1089 * l - m

theorem same_leaf_cut_exponent_decreases
    (l m₁ m₂ : Int) (hm : 0 < m₂ - m₁) :
    cutExponent l m₂ < cutExponent l m₁ := by
  unfold cutExponent
  omega

theorem new_leaf_cut_exponent_increases
    (l₁ l₂ m₁ m₂ : Int)
    (hl : l₁ < l₂)
    (hm : 0 < m₂ - m₁)
    (hmBound : m₂ - m₁ ≤ 726) :
    cutExponent l₁ m₁ < cutExponent l₂ m₂ := by
  unfold cutExponent
  omega

theorem no_six_strict_leaf_jumps
    (l₀ l₁ l₂ l₃ l₄ l₅ l₆ : Int)
    (h₀ : 0 ≤ l₀) (h₆ : l₆ ≤ 5)
    (h₀₁ : l₀ < l₁) (h₁₂ : l₁ < l₂) (h₂₃ : l₂ < l₃)
    (h₃₄ : l₃ < l₄) (h₄₅ : l₄ < l₅) (h₅₆ : l₅ < l₆) : False := by
  omega

theorem complementary_tail_exponent (l m : Int) :
    1089 * (5 - l) - (726 - m) = 4719 - cutExponent l m := by
  unfold cutExponent
  omega

theorem connector_staircase_local
    (l₁ l₂ m₁ m₂ : Int)
    (hmPos : 0 < m₂ - m₁) (hmBound : m₂ - m₁ ≤ 726) :
    (l₁ = l₂ → cutExponent l₂ m₂ < cutExponent l₁ m₁) ∧
    (l₁ < l₂ → cutExponent l₁ m₁ < cutExponent l₂ m₂) := by
  constructor
  · intro h
    simpa [h] using same_leaf_cut_exponent_decreases l₁ m₁ m₂ hmPos
  · intro h
    exact new_leaf_cut_exponent_increases l₁ l₂ m₁ m₂ h hmPos hmBound

#print axioms same_leaf_cut_exponent_decreases
#print axioms new_leaf_cut_exponent_increases
#print axioms no_six_strict_leaf_jumps
#print axioms complementary_tail_exponent
#print axioms connector_staircase_local
end ForestQuiverConnector22
