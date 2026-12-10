import Std

namespace PlantedLinearity41

/-- Swap the images at two domain points. -/
def swapAt {S T : Type} [DecidableEq S] (f : S → T) (a z : S) (x : S) : T :=
  if x = a then f z else if x = z then f a else f x

theorem swap_left {S T : Type} [DecidableEq S] (f : S → T) (a z : S) :
    swapAt f a z a = f z := by simp [swapAt]

theorem swap_right {S T : Type} [DecidableEq S] (f : S → T) (a z : S) :
    swapAt f a z z = f a := by
  by_cases h : a = z
  · subst z; simp [swapAt]
  · simp [swapAt, Ne.symm h]

theorem swap_other {S T : Type} [DecidableEq S] (f : S → T) (a z x : S)
    (ha : x ≠ a) (hz : x ≠ z) : swapAt f a z x = f x := by
  simp [swapAt, ha, hz]

theorem swap_involution {S T : Type} [DecidableEq S] (f : S → T) (a z : S) :
    swapAt (swapAt f a z) a z = f := by
  funext x
  by_cases ha : x = a
  · subst x; rw [swap_left, swap_right]
  · by_cases hz : x = z
    · subst x; rw [swap_right, swap_left]
    · rw [swap_other _ _ _ _ ha hz, swap_other _ _ _ _ ha hz]

/-- The displaced position is uniquely determined by the forced image. -/
theorem unique_displaced {S T : Type} (f : S → T)
    (hinj : ∀ ⦃x y : S⦄, f x = f y → x = y) (b : T) (z w : S)
    (hz : f z = b) (hw : f w = b) : z = w := by
  apply hinj
  exact hz.trans hw.symm

/-- In a reverse unforcing swap, an assignment disjoint from both the
forced domain and forced image cannot have been newly created. -/
theorem unforce_disjoint_assignment {S T : Type} [DecidableEq S]
    (f : S → T) (a z x : S) (b y : T) (fixed : f a = b)
    (hd : x ≠ a) (hr : y ≠ b) (hnew : swapAt f a z x = y) : f x = y := by
  by_cases hz : x = z
  · subst x
    rw [swap_right, fixed] at hnew
    exact False.elim (hr hnew.symm)
  · rw [swap_other f a z x hd hz] at hnew
    exact hnew

/-- Hence an entire canonical event disjoint in domain and image from
one unforced assignment cannot appear for the first time. -/
theorem unforce_disjoint_event {I S T : Type} [DecidableEq S]
    (f : S → T) (a z : S) (b : T) (dom : I → S) (img : I → T)
    (fixed : f a = b) (hd : ∀ i, dom i ≠ a) (hr : ∀ i, img i ≠ b)
    (hnew : ∀ i, swapAt f a z (dom i) = img i) :
    ∀ i, f (dom i) = img i := by
  intro i
  exact unforce_disjoint_assignment f a z (dom i) b (img i) fixed (hd i) (hr i) (hnew i)

/-- Forward forcing followed by the corresponding inverse unforcing. -/
theorem force_unforce {S T : Type} [DecidableEq S] (f : S → T)
    (a z : S) (b : T) (hz : f z = b) :
    swapAt f a z a = b ∧ swapAt (swapAt f a z) a z = f := by
  constructor
  · rw [swap_left, hz]
  · exact swap_involution f a z

#print axioms swap_left
#print axioms swap_right
#print axioms swap_other
#print axioms swap_involution
#print axioms unique_displaced
#print axioms unforce_disjoint_assignment
#print axioms unforce_disjoint_event
#print axioms force_unforce
end PlantedLinearity41
