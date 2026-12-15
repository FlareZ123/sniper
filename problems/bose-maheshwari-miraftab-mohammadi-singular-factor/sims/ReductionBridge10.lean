import SingularCompletion10
import MatrixBridge

namespace ReductionBridge10
open SingularCompletion10

abbrev W (X E : Type) := Vertex (Left X E) (Right E)
variable {X E : Type}

def sn (a b : E → X) (inc : X → Color → E) :=
  nbr (leftNbr inc) (rightNbr a b)

theorem sn_injective (a b : E → X) (inc : X → Color → E)
    (hi : ∀ x i j, inc x i = inc x j → i = j) (hne : ∀ e, a e ≠ b e)
    (w : W X E) (i j : Color) (h : sn a b inc w i = sn a b inc w j) : i = j := by
  cases w with
  | u u => exact left_injective inc hi u i j (Vertex.v.inj h)
  | v v => exact right_injective a b hne v i j (Vertex.u.inj h)
  | l c => exact Vertex.r.inj h
  | r c => exact Vertex.l.inj h

theorem sn_irrefl (a b : E → X) (inc : X → Color → E) (w : W X E) (i : Color) :
    sn a b inc w i ≠ w := by cases w <;> simp [sn, nbr]

theorem sn_reciprocal (a b : E → X) (inc : X → Color → E)
    (hex : ∀ x e, (∃ i, inc x i = e) ↔ x = a e ∨ x = b e)
    (w z : W X E) : (∃ i, sn a b inc w i = z) ↔ ∃ j, sn a b inc z j = w := by
  cases w <;> cases z <;> simp [sn, nbr]
  · exact reciprocal_incidence a b inc hex _ _
  · exact (reciprocal_incidence a b inc hex _ _).symm

def B [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E) (w z : W X E) : Nat :=
  MatrixBridge.BEntry (sn a b inc w 0) (sn a b inc w 1) (sn a b inc w 2) z

theorem B_one [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E) (w z : W X E) :
    B a b inc w z = 1 ↔ ∃ i, sn a b inc w i = z := by
  unfold B MatrixBridge.BEntry
  constructor
  · intro h
    split at h
    · rename_i hd
      rcases hd with hd | hd | hd
      · exact ⟨0,hd.symm⟩
      · exact ⟨1,hd.symm⟩
      · exact ⟨2,hd.symm⟩
    · omega
  · rintro ⟨i,h⟩
    rcases fin3_cases i with rfl | rfl | rfl <;> simp [h]

theorem B_adj [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E)
    (hex : ∀ x e, (∃ i, inc x i = e) ↔ x = a e ∨ x = b e) : Adj (B a b inc) := by
  have hle (w z : W X E) : B a b inc w z ≤ 1 := by
    unfold B MatrixBridge.BEntry; split <;> omega
  refine ⟨hle, ?_, ?_⟩
  · intro w z
    have he := (B_one a b inc w z).trans ((sn_reciprocal a b inc hex w z).trans (B_one a b inc z w).symm)
    have h1 := hle w z
    have h2 := hle z w
    omega
  · intro w
    have he : B a b inc w w ≠ 1 := by
      intro h
      obtain ⟨i,hi⟩ := (B_one a b inc w w).1 h
      exact sn_irrefl a b inc w i hi
    have h := hle w w
    omega

theorem target_adj : Adj (target (U := Left X E) (V := Right E)) := by
  refine ⟨?_,?_,?_⟩
  · intro w z; cases w <;> cases z <;> simp [target]
  · intro w z; cases w <;> cases z <;> rfl
  · intro w; cases w <;> rfl

-- The two columns are identical and indexed by distinct vertices; hence
-- for any finite enumeration the ordinary real/integer matrix is singular.
theorem B_equal_columns [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E)
    (w : W X E) : B a b inc w (.l 0) = B a b inc w (.l 1) := by
  cases w <;> simp [B, MatrixBridge.BEntry, sn, nbr]

theorem distinct_columns : (Vertex.l (U := Left X E) (V := Right E) 0) ≠ .l 1 := by
  intro h; exact (by decide : (0 : Color) ≠ 1) (Vertex.l.inj h)

def FullCompletion [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E) (l : List (W X E)) : Prop :=
  ∃ C : W X E → W X E → Nat, Adj C ∧
    ∀ w z, (l.map (fun v => B a b inc w v * C v z)).sum = target w z

theorem matrix_entry [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E)
    (hi : ∀ x i j, inc x i = inc x j → i = j) (hne : ∀ e, a e ≠ b e)
    (l : List (W X E)) (nd : l.Nodup) (cover : ∀ w, w ∈ l)
    (C : W X E → W X E → Nat) (w z : W X E) :
    (l.map (fun v => B a b inc w v * C v z)).sum = rowProduct (leftNbr inc) (rightNbr a b) C w z := by
  have inj := sn_injective a b inc hi hne w
  have h01 : sn a b inc w 0 ≠ sn a b inc w 1 := fun h => (by decide : (0 : Color) ≠ 1) (inj 0 1 h)
  have h02 : sn a b inc w 0 ≠ sn a b inc w 2 := fun h => (by decide : (0 : Color) ≠ 2) (inj 0 2 h)
  have h12 : sn a b inc w 1 ≠ sn a b inc w 2 := fun h => (by decide : (1 : Color) ≠ 2) (inj 1 2 h)
  exact MatrixBridge.full_product_eq l nd _ _ _ h01 h02 h12 (cover _) (cover _) (cover _) (fun v => C v z)

-- Fully ordinary matrix-product statement over a finite vertex enumeration.
-- Brooks' theorem supplies gamma; Holyer supplies NP-hardness externally.
theorem full_reduction_iff [DecidableEq (W X E)] (a b : E → X) (inc : X → Color → E)
    (hi : ∀ x i j, inc x i = inc x j → i = j) (hne : ∀ e, a e ≠ b e)
    (l : List (W X E)) (nd : l.Nodup) (cover : ∀ w, w ∈ l)
    (gamma : X → Color) (proper : ∀ e, gamma (a e) ≠ gamma (b e)) :
    FullCompletion a b inc l ↔ ∃ c : E → Color, EdgeRainbow inc c := by
  have bridge : FullCompletion a b inc l ↔ Completion (leftNbr inc) (rightNbr a b) := by
    unfold FullCompletion Completion
    simp only [matrix_entry a b inc hi hne l nd cover]
  exact bridge.trans (incidence_reduction_iff a b inc gamma proper)

#print axioms B_adj
#print axioms B_equal_columns
#print axioms target_adj
#print axioms distinct_columns
#print axioms matrix_entry
#print axioms full_reduction_iff
end ReductionBridge10
