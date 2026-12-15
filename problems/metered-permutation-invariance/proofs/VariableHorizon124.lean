import Std

namespace MeteredVariable124

/-- A statewise return bank certifies a single subeigenfunction.  The abstract
    `scale` is order preserving (e.g. multiplication by a positive rational).
    The maximum is specified by its domination and attainment properties. -/
theorem variable_horizon {S : Type} (M : (S → Int) → S → Int)
    (scale : Int → Int)
    (mono : ∀ f g : S → Int, (∀ x, f x ≤ g x) → ∀ x, M f x ≤ M g x)
    (sm : ∀ a b : Int, a ≤ b → scale a ≤ scale b)
    (H : Nat) (u : Nat → S → Int) (g : S → Int)
    (dom : ∀ j, j < H → ∀ x, u j x ≤ g x)
    (attain : ∀ x, ∃ j, j < H ∧ g x = u j x)
    (step : ∀ j, j < H → ∀ x, scale (u (j+1) x) ≤ M (u j) x)
    (cover : ∀ x, ∃ j, 0 < j ∧ j ≤ H ∧ u 0 x ≤ u j x) :
    ∀ x, scale (g x) ≤ M g x := by
  intro x
  obtain ⟨j, hj, heq⟩ := attain x
  by_cases hz : j = 0
  · subst j
    obtain ⟨k, hk, hH, hc⟩ := cover x
    have hp : k-1 < H := by omega
    have hs : k-1+1 = k := by omega
    calc
      scale (g x) = scale (u 0 x) := congrArg scale heq
      _ ≤ scale (u k x) := sm _ _ hc
      _ ≤ M (u (k-1)) x := by simpa [hs] using step (k-1) hp x
      _ ≤ M g x := mono _ _ (dom (k-1) hp) x
  · have hp : j-1 < H := by omega
    have hs : j-1+1 = j := by omega
    calc
      scale (g x) = scale (u j x) := congrArg scale heq
      _ ≤ M (u (j-1)) x := by simpa [hs] using step (j-1) hp x
      _ ≤ M g x := mono _ _ (dom (j-1) hp) x

/-- Monotone tail and antitone bridge cover every integer at or above start. -/
theorem geometric_tail_union (inc dec : Nat → Prop) (start cross : Nat)
    (hsc : start ≤ cross)
    (up : ∀ i j, i ≤ j → inc i → inc j)
    (down : ∀ i j, i ≤ j → dec j → dec i)
    (hinc : inc cross)
    (hbridge : start < cross → dec (cross-1)) :
    ∀ m, start ≤ m → inc m ∨ dec m := by
  intro m hm
  by_cases h : cross ≤ m
  · exact Or.inl (up cross m h hinc)
  · have hlt : start < cross := by omega
    have hle : m ≤ cross-1 := by omega
    exact Or.inr (down m (cross-1) hle (hbridge hlt))

/-- For positive scores, choosing the coefficient from below is sound. -/
theorem positive_round (x b d a c : Int) (hx : 0 ≤ x)
    (h : a*c ≤ b*d) : a*c*x ≤ b*d*x :=
  Int.mul_le_mul_of_nonneg_right h hx

/-- For negative scores, choosing the coefficient from above is sound. -/
theorem negative_round (x b d a c : Int) (hx : x ≤ 0)
    (h : b*d ≤ a*c) : a*c*x ≤ b*d*x :=
  Int.mul_le_mul_of_nonpos_right h hx

#print axioms variable_horizon
#print axioms geometric_tail_union
#print axioms positive_round
#print axioms negative_round
end MeteredVariable124
