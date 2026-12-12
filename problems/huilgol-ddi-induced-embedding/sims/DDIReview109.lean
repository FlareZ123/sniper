import Std

namespace DDIReview109

variable {V : Type}

/-- Exact-length walks; a distance-j path is a walk of length j. -/
inductive Walk (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk E x x 0
  | snoc {x w z : V} {n : Nat} : Walk E x w n → E w z → Walk E x z (n+1)

/-- Each edge can increase the layer by at most one. -/
theorem walk_layer_bound (E : V → V → Prop) (ell : V → Nat)
    (step : ∀ x y, E x y → ell y ≤ ell x + 1)
    {x y : V} {n : Nat} (h : Walk E x y n) : ell y ≤ ell x + n := by
  induction h with
  | nil => omega
  | @snoc w z n hwalk hedge ih =>
    have he := step w z hedge
    omega

/-- Exact distance equal to layer forces a near predecessor, and conversely. -/
theorem near_recurrence (E : V → V → Prop) (ell : V → Nat)
    (step : ∀ x y, E x y → ell y ≤ ell x + 1)
    {x z : V} {j : Nat} (hx : ell x = 0) (hz : ell z = j+1) :
    Walk E x z (j+1) ↔ ∃ w, ell w = j ∧ Walk E x w j ∧ E w z := by
  constructor
  · intro h
    cases h with
    | @snoc w _ _ hw he =>
      have hb := walk_layer_bound E ell step hw
      have hs := step w z he
      exact ⟨w, by omega, hw, he⟩
  · rintro ⟨w, _, hw, he⟩
    exact Walk.snoc hw he

theorem zero_walk (E : V → V → Prop) {x y : V} (h : Walk E x y 0) : x = y := by
  cases h
  rfl

/-- Any exact monotone walk to a positive layer preserves the first
    positive-layer label if increasing edges there preserve labels. -/
theorem first_label (E : V → V → Prop) (ell : V → Nat) (label : V → Nat)
    (step : ∀ x y, E x y → ell y ≤ ell x + 1)
    (pres : ∀ x y, E x y → 0 < ell x → ell y = ell x + 1 → label x = label y)
    {x z : V} {n : Nat} (h : Walk E x z n)
    (hx : ell x = 0) (hz : ell z = n) (hn : 0 < n) :
    ∃ w, E x w ∧ ell w = 1 ∧ label w = label z := by
  induction h with
  | nil => omega
  | @snoc v z n hwalk he ih =>
    have hb := walk_layer_bound E ell step hwalk
    have hs := step v z he
    have hv : ell v = n := by omega
    by_cases h0 : n = 0
    · 
      have hvx := zero_walk E (h0 ▸ hwalk)
      exact ⟨z, hvx.symm ▸ he, by omega, rfl⟩
    · have hp : 0 < ell v := by omega
      have hinc : ell z = ell v + 1 := by omega
      obtain ⟨w, hew, hellw, hlw⟩ := ih hv (by omega)
      exact ⟨w, hew, hellw, hlw.trans (pres v z he hp hinc)⟩

/-- At every further layer the near masks are reconstructed deterministically. -/
def nextMask (E : V → V → Prop) (ell : V → Nat) (j : Nat) (S : V → Prop) : V → Prop :=
  fun z => ell z = j+1 ∧ ∃ w, S w ∧ E w z

theorem near_mask_eq (E : V → V → Prop) (ell : V → Nat)
    (step : ∀ x y, E x y → ell y ≤ ell x + 1) {x : V} (hx : ell x = 0) (j : Nat) :
    (fun z => ell z = j+1 ∧ Walk E x z (j+1)) =
      nextMask E ell j (fun w => ell w = j ∧ Walk E x w j) := by
  funext z
  apply propext
  constructor
  · rintro ⟨hz, h⟩
    obtain ⟨w, hw, hwalk, he⟩ := (near_recurrence E ell step hx hz).mp h
    exact ⟨hz, w, ⟨hw,hwalk⟩,he⟩
  · rintro ⟨hz, w, ⟨hw,hwalk⟩,he⟩
    exact ⟨hz, Walk.snoc hwalk he⟩

#print axioms zero_walk
#print axioms walk_layer_bound
#print axioms near_recurrence
#print axioms first_label
#print axioms near_mask_eq
end DDIReview109
