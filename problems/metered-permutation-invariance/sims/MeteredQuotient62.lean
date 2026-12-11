import Std

namespace MeteredQuotient62

/-- Weighted finite row; all weights are nonnegative naturals. -/
def wsum (v : List (Nat × Int)) : Int :=
  v.foldr (fun p s => (p.1 : Int) * p.2 + s) 0

theorem weighted_mono (w : List Nat) (f g : List Int)
    (hf : f.length = w.length) (hg : g.length = w.length)
    (h : ∀ i (hi : i < w.length), f[i]'(by omega) ≤ g[i]'(by omega)) :
    wsum (w.zip f) ≤ wsum (w.zip g) := by
  induction w generalizing f g with
  | nil => simp [wsum]
  | cons a w ih =>
    cases f with
    | nil => simp at hf
    | cons x f =>
      cases g with
      | nil => simp at hg
      | cons y g =>
        simp only [List.length_cons] at hf hg
        have hxy : x ≤ y := h 0 (by simp)
        have ht : wsum (w.zip f) ≤ wsum (w.zip g) := by
          apply ih f g (by omega) (by omega)
          intro i hi
          exact h (i+1) (by simp; omega)
        simp only [List.zip_cons_cons, wsum, List.foldr_cons] at ht ⊢
        have hm : (a : Int)*x ≤ (a : Int)*y := Int.mul_le_mul_of_nonneg_left hxy (by omega)
        omega

/-- The same hidden reveal is used in all terms of a row. A minimum over
    all reveal choices is sound for every physical completion. -/
def minimum (x : Int) (xs : List Int) : Int := xs.foldl min x

theorem minimum_le_head (x : Int) (xs : List Int) : minimum x xs ≤ x := by
  induction xs generalizing x with
  | nil => exact Int.le_refl x
  | cons y ys ih =>
    change minimum (min x y) ys ≤ x
    exact Int.le_trans (ih (min x y)) (Int.min_le_left x y)

theorem minimum_le_mem (x : Int) (xs : List Int) (y : Int)
    (hy : y ∈ x :: xs) : minimum x xs ≤ y := by
  induction xs generalizing x with
  | nil => simp at hy; subst y; exact Int.le_refl x
  | cons z zs ih =>
    simp only [List.mem_cons] at hy
    rcases hy with h | h | h
    · subst y; exact minimum_le_head x (z::zs)
    · subst y; exact Int.le_trans (minimum_le_head (min x z) zs) (Int.min_le_right x z)
    · exact ih (min x z) (List.mem_cons_of_mem _ h)

/-- Endpoint rule for a shared unknown last-gap multiplicity. -/
theorem affine_endpoints (A B C l u d : Int) (hl : l ≤ d) (hu : d ≤ u) :
    min (l*A+(C-l)*B) (u*A+(C-u)*B) ≤ d*A+(C-d)*B := by
  by_cases hab : B ≤ A
  · apply Int.le_trans (Int.min_le_left _ _)
    have hp := Int.mul_nonneg (show 0 ≤ d-l by omega) (show 0 ≤ A-B by omega)
    rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at hp
    simp only [Int.sub_mul]
    omega
  · apply Int.le_trans (Int.min_le_right _ _)
    have hp := Int.mul_nonneg (show 0 ≤ u-d by omega) (show 0 ≤ B-A by omega)
    rw [Int.mul_sub, Int.sub_mul, Int.sub_mul] at hp
    simp only [Int.sub_mul]
    omega

/-- A one-step oldest-L reveal, with exact chronological concatenation. -/
theorem take_reveal (w y : Nat) (xs ws : List Nat) :
    (xs ++ (w :: ws ++ [y])).take (xs.length+1) = xs ++ [w] := by
  rw [List.take_length_add_append]
  simp

theorem drop_reveal (w y : Nat) (xs ws : List Nat) :
    (xs ++ (w :: ws ++ [y])).drop (xs.length+1) = ws ++ [y] := by
  rw [List.drop_append]
  simp

theorem hidden_membership (w y z : Nat) (ws : List Nat) (hn : w ∉ ws) ( _hwy : w ≠ y) :
    z ∈ ws ++ [y] ↔ (z ∈ w :: ws ∧ z ≠ w) ∨ z = y := by
  simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · intro h
    rcases h with hz | hz
    · left; exact ⟨Or.inr hz, fun he => hn (he ▸ hz)⟩
    · exact Or.inr hz
  · intro h
    rcases h with ⟨hz, hne⟩ | he
    · rcases hz with he | hm
      · exact False.elim (hne he)
      · exact Or.inl hm
    · exact Or.inr he

/-- Lower-rounding with a positive divisor: no floating sign inference. -/
theorem floor_sound (v d : Int) (hd : 0 < d) : (v / d) * d ≤ v := by
  exact Int.ediv_mul_le v (by omega)

/-- A finite minimum over admissible reveals preserves a strict positivity cone. -/
theorem minimum_pos (x : Int) (xs : List Int) (hx : 0 < x)
    (h : ∀ y ∈ xs, 0 < y) : 0 < minimum x xs := by
  induction xs generalizing x with
  | nil => exact hx
  | cons z zs ih =>
    change 0 < minimum (min x z) zs
    apply ih
    · have hz := h z (by simp)
      omega
    · intro y hy
      exact h y (by simp [hy])

#print axioms weighted_mono
#print axioms minimum_le_head
#print axioms minimum_le_mem
#print axioms affine_endpoints
#print axioms take_reveal
#print axioms drop_reveal
#print axioms hidden_membership
#print axioms floor_sound
#print axioms minimum_pos
end MeteredQuotient62
