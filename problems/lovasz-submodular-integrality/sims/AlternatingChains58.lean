import Std

namespace AlternatingChains58

/-- Integer layer sets for u-v equal to a 0-1 indicator. -/
def upper (u i : Nat) : Prop := i ≤ u
def lower (u i : Nat) (b : Bool) : Prop := i ≤ u - b.toNat

theorem interlace_upper (u i : Nat) (b : Bool) :
    lower u i b → upper u i := by
  cases b <;> simp [upper, lower] <;> omega

theorem interlace_lower (u i : Nat) (b : Bool) :
    upper u (i+1) → lower u i b := by
  cases b <;> simp [upper, lower] <;> omega

theorem layer_difference (u i : Nat) (b : Bool) (hi : 0 < i) :
    (upper u i ∧ ¬lower u i b) ↔ (b = true ∧ u = i) := by
  cases b <;> simp [upper, lower] <;> omega

theorem exact_cover (u : Nat) (b : Bool) (hu : b = true → 0 < u) :
    b = true ↔ ∃ i : Nat, 0 < i ∧ upper u i ∧ ¬lower u i b := by
  constructor
  · intro hb
    exact ⟨u, hu hb, (layer_difference u u b (hu hb)).2 ⟨hb,rfl⟩⟩
  · rintro ⟨i,hi,hd⟩
    exact ((layer_difference u i b hi).1 hd).1

theorem disjoint_layers (u i j : Nat) (b : Bool) (hi : 0 < i) (hj : 0 < j)
    (hdi : upper u i ∧ ¬lower u i b) (hdj : upper u j ∧ ¬lower u j b) : i = j := by
  have h1 := ((layer_difference u i b hi).1 hdi).2
  have h2 := ((layer_difference u j b hj).1 hdj).2
  omega

/-- Pointwise version of the alternating chain on any underlying type. -/
theorem set_chain {J : Type} (u : J → Nat) (a : J → Bool)
    (hu : ∀ x, a x = true → 0 < u x) :
    (∀ x i, lower (u x) i (a x) → upper (u x) i) ∧
    (∀ x i, upper (u x) (i+1) → lower (u x) i (a x)) ∧
    (∀ x, a x = true ↔ ∃ i : Nat, 0 < i ∧ upper (u x) i ∧ ¬lower (u x) i (a x)) := by
  exact ⟨fun x i => interlace_upper (u x) i (a x),
    fun x i => interlace_lower (u x) i (a x),
    fun x => exact_cover (u x) (a x) (hu x)⟩

/-- The gap hypothesis converts an arbitrarily cheap finite certificate into an exact one. -/
theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [List.sum_cons]
    grind

theorem gap_certificate (xs : List Rat) (eps : Rat) (he : 0 < eps)
    (hg : ∀ x ∈ xs, x = 0 ∨ eps ≤ x) (hc : xs.sum < eps) :
    ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have htail : ∀ y ∈ xs, y = 0 ∨ eps ≤ y := fun y hy => hg y (by simp [hy])
    have hn : 0 ≤ xs.sum := sum_nonneg xs (fun y hy => by
      rcases htail y hy with h | h <;> grind)
    have hx := hg x (by simp)
    simp [List.sum_cons] at hc
    have hx0 : x = 0 := by rcases hx with h | h <;> grind
    have ht : xs.sum < eps := by grind
    intro y hy
    simp at hy
    rcases hy with h | h
    · simpa [h] using hx0
    · exact ih htail ht y h

/-- Two consecutive selected layers may be merged without increasing cost. -/
theorem merge_cost (rS rT rU : Rat) (hn : 0 ≤ rT) :
    rS + rU ≤ (rS + rT) + (rT + rU) := by grind

/-- Rounding translates by a unit if the two values differ by an exact unit.
The floor bounds themselves are from the standard rational implementation. -/
theorem round_unit (u v t : Rat) (h : u = v + 1) :
    (u+t).floor = (v+t).floor + 1 := by
  have h' : u+t = (v+t)+1 := by grind
  rw [h', Rat.floor_add_one]

#print axioms interlace_upper
#print axioms interlace_lower
#print axioms layer_difference
#print axioms exact_cover
#print axioms disjoint_layers
#print axioms set_chain
#print axioms gap_certificate
#print axioms merge_cost
#print axioms round_unit

end AlternatingChains58
