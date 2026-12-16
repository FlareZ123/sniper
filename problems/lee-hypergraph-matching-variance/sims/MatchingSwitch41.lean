import Std

namespace MatchingSwitch41

def swapAt {S T : Type} [DecidableEq S] (f : S → T) (a b : S) (x : S) : T :=
  if x = a then f b else if x = b then f a else f x

theorem swapAt_left {S T : Type} [DecidableEq S] (f : S → T) (a b : S) :
    swapAt f a b a = f b := by simp [swapAt]

theorem swapAt_right {S T : Type} [DecidableEq S] (f : S → T) (a b : S) :
    swapAt f a b b = f a := by
  by_cases h : a = b
  · subst b; simp [swapAt]
  · simp [swapAt, Ne.symm h]

theorem swapAt_other {S T : Type} [DecidableEq S] (f : S → T) (a b x : S)
    (ha : x ≠ a) (hb : x ≠ b) : swapAt f a b x = f x := by
  simp [swapAt, ha, hb]

theorem swapAt_involutive {S T : Type} [DecidableEq S] (f : S → T) (a b : S) :
    swapAt (swapAt f a b) a b = f := by
  funext x
  by_cases ha : x = a
  · subst x; rw [swapAt_left, swapAt_right]
  · by_cases hb : x = b
    · subst x; rw [swapAt_right, swapAt_left]
    · rw [swapAt_other _ _ _ _ ha hb, swapAt_other _ _ _ _ ha hb]

def switchConfig {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) (i : I) : S → T :=
  if i = first then f i else swapAt (f i) a (b i)

theorem switch_first {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) :
    switchConfig first f a b first = f first := by simp [switchConfig]

theorem switch_involutive {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) :
    switchConfig first (switchConfig first f a b) a b = f := by
  funext i
  by_cases h : i = first
  · simp [switchConfig, h]
  · simp [switchConfig, h, swapAt_involutive]

theorem switch_central {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) (i : I) (h : i ≠ first) :
    switchConfig first f a b i a = f i (b i) := by
  simp [switchConfig, h, swapAt]

theorem switch_peripheral {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) (i : I) (h : i ≠ first) :
    switchConfig first f a b i (b i) = f i a := by
  simp [switchConfig, h, swapAt_right]

theorem switch_untouched {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) (x : S) (ha : x ≠ a)
    (hb : ∀ i, i ≠ first → x ≠ b i) (i : I) :
    switchConfig first f a b i x = f i x := by
  by_cases h : i = first
  · simp [switchConfig, h]
  · simp [switchConfig, h, swapAt_other _ _ _ _ ha (hb i h)]

-- Coordinates of a previously marked matching are unchanged. This isolates
-- the finite functional core; the counting and asymptotic arguments are prose.
theorem old_matching_preserved {I S T : Type} [DecidableEq I] [DecidableEq S]
    (first : I) (f : I → S → T) (a : S) (b : I → S) (M : S → Prop)
    (ha : ¬ M a) (hb : ∀ i, i ≠ first → ¬ M (b i)) :
    ∀ x, M x → ∀ i, switchConfig first f a b i x = f i x := by
  intro x hx i
  apply switch_untouched first f a b x
  · intro h; exact ha (h ▸ hx)
  · intro j hj h; exact hb j hj (h ▸ hx)

#print axioms swapAt_left
#print axioms swapAt_right
#print axioms swapAt_other
#print axioms swapAt_involutive
#print axioms switch_first
#print axioms switch_involutive
#print axioms switch_central
#print axioms switch_peripheral
#print axioms switch_untouched
#print axioms old_matching_preserved
end MatchingSwitch41
