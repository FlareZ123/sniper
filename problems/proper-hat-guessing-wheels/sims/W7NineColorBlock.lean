import Std
open Finset

abbrev Color := Fin 8
abbrev Block := Color × Color

/-- Proper extensions of two consecutive rim vertices with fixed boundary colours. -/
def extensions (L R : Color) : Finset Block :=
  Finset.univ.filter (fun p => p.1 ≠ L ∧ p.2 ≠ R ∧ p.1 ≠ p.2)

/-- Extensions on which the first block player guesses correctly. -/
def firstHit (L R : Color) (g : Color → Color) : Finset Block :=
  (Finset.univ.filter (fun b => b ≠ R ∧ g b ≠ L ∧ g b ≠ b)).image
    (fun b => (g b, b))

/-- Extensions on which the second block player guesses correctly. -/
def secondHit (L R : Color) (g : Color → Color) : Finset Block :=
  (Finset.univ.filter (fun a => a ≠ L ∧ g a ≠ R ∧ g a ≠ a)).image
    (fun a => (a, g a))

/-- The two boundary-equality cases have exactly 42 and 43 extensions. -/
theorem extensions_card (L R : Color) :
    (extensions L R).card = if L = R then 42 else 43 := by
  decide

/-- For each possible second-vertex colour, the first player has at most one hit. -/
theorem firstHit_card_le_seven (L R : Color) (g : Color → Color) :
    (firstHit L R g).card ≤ 7 := by
  unfold firstHit
  calc
    ((Finset.univ.filter (fun b : Color => b ≠ R ∧ g b ≠ L ∧ g b ≠ b)).image
      (fun b => (g b, b))).card
        ≤ (Finset.univ.filter (fun b : Color => b ≠ R ∧ g b ≠ L ∧ g b ≠ b)).card :=
          Finset.card_image_le
    _ ≤ (Finset.univ.filter (fun b : Color => b ≠ R)).card := by
          apply Finset.card_le_card
          intro b hb
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hb ⊢
          exact hb.1
    _ = 7 := by decide

/-- Symmetrically, the second player has at most seven hits. -/
theorem secondHit_card_le_seven (L R : Color) (g : Color → Color) :
    (secondHit L R g).card ≤ 7 := by
  unfold secondHit
  calc
    ((Finset.univ.filter (fun a : Color => a ≠ L ∧ g a ≠ R ∧ g a ≠ a)).image
      (fun a => (a, g a))).card
        ≤ (Finset.univ.filter (fun a : Color => a ≠ L ∧ g a ≠ R ∧ g a ≠ a)).card :=
          Finset.card_image_le
    _ ≤ (Finset.univ.filter (fun a : Color => a ≠ L)).card := by
          apply Finset.card_le_card
          intro a ha
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha ⊢
          exact ha.1
    _ = 7 := by decide

theorem firstHit_subset_extensions (L R : Color) (g : Color → Color) :
    firstHit L R g ⊆ extensions L R := by
  intro p hp
  unfold firstHit at hp
  rcases Finset.mem_image.mp hp with ⟨b, hb, rfl⟩
  unfold extensions
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨hb.2.1, hb.1, hb.2.2⟩

theorem secondHit_subset_extensions (L R : Color) (g : Color → Color) :
    secondHit L R g ⊆ extensions L R := by
  intro p hp
  unfold secondHit at hp
  rcases Finset.mem_image.mp hp with ⟨a, ha, rfl⟩
  unfold extensions
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨ha.1, ha.2.1, ha.2.2⟩

/-- At least two thirds of the block extensions make both players fail.
The functions g0 and g1 are arbitrary; all exterior colours and the hub colour
have already been fixed and are parameters of these functions. -/
theorem block_failure_fraction (L R : Color) (g0 g1 : Color → Color) :
    3 * ((extensions L R \
      (firstHit L R g0 ∪ secondHit L R g1)).card)
      ≥ 2 * (extensions L R).card := by
  have h0 := firstHit_card_le_seven L R g0
  have h1 := secondHit_card_le_seven L R g1
  have hE := extensions_card L R
  have hsub : firstHit L R g0 ∪ secondHit L R g1 ⊆ extensions L R :=
    Finset.union_subset (firstHit_subset_extensions L R g0)
      (secondHit_subset_extensions L R g1)
  have hhit : (firstHit L R g0 ∪ secondHit L R g1).card ≤ 14 := by
    calc
      (firstHit L R g0 ∪ secondHit L R g1).card
          ≤ (firstHit L R g0).card + (secondHit L R g1).card := Finset.card_union_le
      _ ≤ 14 := by omega
  have hdiff :
      (extensions L R \
        (firstHit L R g0 ∪ secondHit L R g1)).card
        = (extensions L R).card - (firstHit L R g0 ∪ secondHit L R g1).card :=
    Finset.card_sdiff_of_subset hsub
  rw [hdiff]
  omega

/-- Union bound: three events, each occupying at most one sixth of the space,
leave at least half the space uncovered. -/
theorem three_event_union_bound (N e0 e1 e2 : Nat)
    (h0 : 6 * e0 ≤ N) (h1 : 6 * e1 ≤ N) (h2 : 6 * e2 ≤ N) :
    2 * (N - (e0 + e1 + e2)) ≥ N := by
  omega

/-- Counts of proper path colourings by whether the two endpoints agree. -/
def pathEndpointCounts (q : Nat) : Nat → Nat × Nat
  | 0 => (0, 0)
  | 1 => (q, 0)
  | n + 2 =>
      let prev := pathEndpointCounts q (n + 1)
      (prev.2, (q - 1) * prev.1 + (q - 2) * prev.2)

/-- A proper cycle colouring is a proper path colouring with distinct endpoints. -/
def cycleColoringCount (q m : Nat) : Nat :=
  (pathEndpointCounts q m).2

theorem cycle7_eight_colourings : cycleColoringCount 8 7 = 823536 := by decide

theorem cycle7_nine_colourings : cycleColoringCount 9 7 = 2097144 := by decide

theorem w7_fixed_hub_lower_bound_value :
    (7^7 - 7) / 3 = 274512 := by decide

theorem w7_nine_color_total_value :
    8^7 - 8 = 2097144 := by decide

/-- The strict double-counting gap used to rule out a nine-colour strategy. -/
theorem w7_double_count_gap :
    9 * 274512 > 2097144 := by decide

theorem w7_fixed_hub_threshold :
    9 * ((cycleColoringCount 8 7) / 3) > cycleColoringCount 9 7 := by decide
