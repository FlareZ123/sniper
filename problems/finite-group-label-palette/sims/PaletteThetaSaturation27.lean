import Std

namespace ThetaSaturation27

abbrev Z4 := Fin 4
abbrev Point := Z4 × Z4

def plus (u v : Point) : Point := (u.1+v.1,u.2+v.2)
def point (q b : Bool) : Point := (if b then 1 else 0, if b != q then 1 else 0)
def base (q : Bool) : List Point := [point q false, point q true]
def opposite (q b : Bool) : Point := point (!q) b
def rich (q b : Bool) : List Point := opposite q b :: base q
def addSets (U V : List Point) : List Point := U.flatMap (fun u => V.map (plus u))
def three (q : Bool) : List Point := addSets (addSets (base q) (base q)) (base q)
def parity (u : Point) : Nat := (u.1.val + u.2.val) % 2
def quotient (q : Bool) (u : Point) : Z4 := if q then u.1 + u.2 else u.1 - u.2

-- Literal small group calculations. Three equal-sign complementary pairs
-- fill an affine quotient fibre; adding one opposite pair fills the
-- even-sum coset or its translate. No asymptotic search is involved.
theorem line_fibre : ∀ q : Bool, ∀ x y : Z4,
    (x,y) ∈ three q ↔ quotient q (x,y) = (if q then 3 else 0) := by decide

theorem mixed_coset : ∀ q : Bool, ∀ x y : Z4,
    (x,y) ∈ addSets (three q) (base (!q)) ↔ parity (x,y) = 1 := by decide

theorem parity_saturation : ∀ q b : Bool, ∀ x y : Z4,
    (x,y) ∈ addSets (addSets (three q) (base (!q))) (rich q b) := by decide

theorem three_rich_saturation : ∀ q b₁ b₂ b₃ : Bool, ∀ x y : Z4,
    (x,y) ∈ addSets (addSets (addSets (three q) (rich q b₁)) (rich q b₂)) (rich q b₃) := by decide

-- Every translate of the full group is full, so arbitrary additional
-- nonempty summands cannot destroy a saturated terminal cell.
theorem translation_surjective : ∀ v u : Point, ∃ t : Point, plus t v = u := by
  intro ⟨a,b⟩ ⟨c,d⟩
  have h : ∀ a b c d : Z4, ∃ x y : Z4, plus (x,y) (a,b) = (c,d) := by decide
  obtain ⟨x,y,hxy⟩ := h a b c d
  exact ⟨(x,y),hxy⟩

theorem saturated_add (U V : List Point) (hu : ∀ u : Point, u ∈ U) (hv : V ≠ []) :
    ∀ z : Point, z ∈ addSets U V := by
  intro z
  cases V with
  | nil => exact False.elim (hv rfl)
  | cons v vs =>
    obtain ⟨t, ht⟩ := translation_surjective v z
    simp only [addSets, List.mem_flatMap, List.mem_map]
    exact ⟨t,hu t, v, by simp, ht⟩

-- If both terminal offsets have different weights, they are distinct.
-- At a skinny odd-length theta, select all first bits zero, so the
-- proposed final pair is (a,b+n), with n the number of anti-sign paths.
-- If these coincide and there exists an anti-sign path, reverse just one
-- pair; its effect is (+1,-1), yielding a distinct terminal pair.
theorem anti_reversal : ∀ a b n : Z4,
    a ≠ b + n ∨ a + 1 ≠ b + n - 1 := by decide

-- Abstract finite repair induction: choose a missing prescribed path bit,
-- and apply its matched-pair operation. Either the result is globally
-- solved, or the chosen path is repaired and all previously repaired paths
-- remain repaired. This proves termination independently of the size of
-- the finite graph. Cross-path flips are represented by global success.
inductive Steps {S : Type} (step : S → S → Prop) : S → S → Prop where
  | refl (s : S) : Steps step s s
  | cons {s t u : S} : step s t → Steps step t u → Steps step s u

theorem repair_finite {S : Type} (ok : S → Prop) (bad : S → Nat)
    (step : S → S → Prop)
    (repair : ∀ s, ¬ ok s → ∃ t, step s t ∧ (ok t ∨ bad t < bad s)) :
    ∀ s, ∃ t, Steps step s t ∧ ok t := by
  intro s
  suffices h : ∀ n : Nat, ∀ s, bad s = n → ∃ t, Steps step s t ∧ ok t by
    exact h (bad s) s rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro s hn
    by_cases h : ok s
    · exact ⟨s, .refl s, h⟩
    · obtain ⟨t, hst, ht⟩ := repair s h
      cases ht with
      | inl yes => exact ⟨t, .cons hst (.refl t), yes⟩
      | inr decrease =>
        obtain ⟨u, htu, hu⟩ := ih (bad t) (hn ▸ decrease) t rfl
        exact ⟨u, .cons hst htu, hu⟩

#print axioms line_fibre
#print axioms mixed_coset
#print axioms parity_saturation
#print axioms three_rich_saturation
#print axioms saturated_add
#print axioms anti_reversal
#print axioms repair_finite
end ThetaSaturation27
