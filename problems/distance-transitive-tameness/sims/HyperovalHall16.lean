import Std

/-! Finite-list core of the saturated Hall rectangle reduction.
The geometric projection bijections and Hall saturation are supplied
by the accompanying proof; this checks the exhaustion and zero-matrix step. -/
namespace HyperovalHall16

theorem equal_length_exhaust {α : Type} (A C : List α)
    (hn : A.Nodup) (hs : A ⊆ C) (hl : A.length = C.length) : C ⊆ A := by
  intro z hz
  classical
  by_cases h : z ∈ A
  · exact h
  have hnd : (z :: A).Nodup := List.nodup_cons.mpr ⟨h, hn⟩
  have hc : z :: A ⊆ C := by
    intro w hw
    rcases List.mem_cons.mp hw with e | e
    · simpa [e] using hz
    · exact hs e
  have he := hnd.length_le_of_subset hc
  simp only [List.length_cons] at he
  omega

theorem projection_exhaust {α β : Type} (p : α → β) (A : List α) (C : List β)
    (hn : (A.map p).Nodup) (hs : A.map p ⊆ C)
    (hl : A.length = C.length) (hi : ∀ x y, p x = p y → x = y)
    (z : α) (hz : p z ∈ C) : z ∈ A := by
  have he : (A.map p).length = C.length := by simpa using hl
  obtain ⟨a, ha, e⟩ := List.mem_map.mp (equal_length_exhaust (A.map p) C hn hs he hz)
  have h := hi a z e
  simpa [h] using ha

/-- A zero-free selected rectangle cannot contain a positive cross-fiber entry.
    Each block projection maps injectively into the corresponding free labels. -/
theorem saturated_cross_zero {X Y U V I J : Type}
    (A : I → List X) (B : J → List Y) (R : List U) (S : List V)
    (p : I → X → V) (r : J → Y → U) (adj : X → Y → Prop)
    (hA : ∀ i, (A i |>.map (p i)).Nodup ∧ (A i |>.map (p i)) ⊆ S ∧
      (A i).length = S.length ∧ (∀ x y, p i x = p i y → x = y))
    (hB : ∀ j, (B j |>.map (r j)).Nodup ∧ (B j |>.map (r j)) ⊆ R ∧
      (B j).length = R.length ∧ (∀ x y, r j x = r j y → x = y))
    (hzero : ∀ i j x y, x ∈ A i → y ∈ B j → ¬ adj x y)
    (i : I) (j : J) (x : X) (y : Y) (hx : p i x ∈ S) (hy : r j y ∈ R) :
    ¬ adj x y := by
  obtain ⟨hAn, hAs, hAl, hAi⟩ := hA i
  obtain ⟨hBn, hBs, hBl, hBi⟩ := hB j
  exact hzero i j x y
    (projection_exhaust (p i) (A i) S hAn hAs hAl hAi x hx)
    (projection_exhaust (r j) (B j) R hBn hBs hBl hBi y hy)

theorem singleton_bound {α : Type} (A : List α) (hn : A.Nodup)
    (a : α) (he : ∀ x ∈ A, x = a) : A.length ≤ 1 := by
  have hs : A ⊆ [a] := by
    intro x hx
    simpa using he x hx
  simpa using hn.length_le_of_subset hs

/-- Zero entries confined to the diagonal cannot make the large, positive
    complementary rectangle required by Hall saturation. -/
theorem diagonal_zero_rectangle {α : Type} (R S : List α)
    (hnR : R.Nodup) (hnS : S.Nodup)
    (hr : R ≠ []) (hs : S ≠ [])
    (hzero : ∀ a ∈ R, ∀ b ∈ S, a = b) : R.length + S.length ≤ 2 := by
  cases R with
  | nil => contradiction
  | cons a R =>
    cases S with
    | nil => contradiction
    | cons b S =>
      have ha : a ∈ a :: R := by simp
      have hb : b ∈ b :: S := by simp
      have hR := singleton_bound (a :: R) hnR b (fun x hx => hzero x hx b hb)
      have hS := singleton_bound (b :: S) hnS a (fun x hx => (hzero a ha x hx).symm)
      omega

#print axioms equal_length_exhaust
#print axioms projection_exhaust
#print axioms saturated_cross_zero
#print axioms singleton_bound
#print axioms diagonal_zero_rectangle
end HyperovalHall16
