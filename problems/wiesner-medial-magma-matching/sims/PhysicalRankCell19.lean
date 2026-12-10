import Std

namespace PhysicalRankCell19

-- A threshold layer at k counts values at least k+1.
def layer (l : List Nat) (k : Nat) : Nat := l.countP (fun n => decide (k < n))

def layers (l : List Nat) : Nat → Nat
  | 0 => 0
  | q+1 => layers l q + layer l q

def omitLayers (l : List Nat) : Nat → Nat
  | 0 => 0
  | q+1 => omitLayers l q + (layer l q - 1)

def allLayers (l : List Nat) : Nat → Nat
  | 0 => 0
  | q+1 => allLayers l q + if l.all (fun n => decide (q < n)) then 1 else 0

theorem layer_cons (a : Nat) (l : List Nat) (k : Nat) :
    layer (a :: l) k = layer l k + if k < a then 1 else 0 := by
  simp [layer, List.countP_cons]

theorem layers_cons (a : Nat) (l : List Nat) (q : Nat) :
    layers (a :: l) q = layers l q + min a q := by
  induction q with
  | zero => simp [layers]
  | succ q ih =>
    simp only [layers, ih, layer_cons]
    by_cases h : q < a
    · have h1 : q ≤ a := by omega
      have h2 : q+1 ≤ a := by omega
      simp [h, Nat.min_eq_right h1, Nat.min_eq_right h2]
      omega
    · have h1 : a ≤ q := by omega
      have h2 : a ≤ q+1 := by omega
      simp [h, Nat.min_eq_left h1, Nat.min_eq_left h2]
      omega

theorem layers_nil (q : Nat) : layers [] q = 0 := by
  induction q <;> simp [layers, layer, *]

theorem layers_le_sum (l : List Nat) (q : Nat) : layers l q ≤ l.sum := by
  induction l with
  | nil => simp [layers_nil]
  | cons a l ih =>
    rw [layers_cons, List.sum_cons]
    have h := Nat.min_le_left a q
    omega

-- If one slot is selected, all remaining negative slots are omitted.
theorem omit_layer_le (a : Nat) (l : List Nat) (k : Nat) :
    layer (a :: l) k - 1 ≤ layer l k := by
  rw [layer_cons]
  split <;> omega

theorem omit_layers_le (a : Nat) (l : List Nat) (q : Nat) :
    omitLayers (a :: l) q ≤ layers l q := by
  induction q with
  | zero => simp [omitLayers, layers]
  | succ q ih =>
    have h := omit_layer_le a l q
    simp only [omitLayers, layers]
    omega

-- If every eligible slot has positive cost at a threshold, so does the selected slot.
theorem all_layers_le (a : Nat) (l : List Nat) (q : Nat) :
    allLayers (a :: l) q ≤ min a q := by
  induction q with
  | zero => simp [allLayers]
  | succ q ih =>
    simp only [allLayers, List.all_cons]
    by_cases h : q < a
    · have h1 : q ≤ a := by omega
      have h2 : q+1 ≤ a := by omega
      rw [Nat.min_eq_right h1] at ih
      rw [Nat.min_eq_right h2]
      by_cases hb : l.all (fun n => decide (q < n)) = true
      · simp [h, hb]; omega
      · simp [h, hb]; omega
    · have h1 : a ≤ q := by omega
      have h2 : a ≤ q+1 := by omega
      rw [Nat.min_eq_left h1] at ih
      rw [Nat.min_eq_left h2]
      simp [h]
      exact ih

-- Arbitrary signed weight differences, the chosen slot first.
-- The left side is precisely the threshold form used in the rank-only cut.
theorem cellmin_sound (chosen : Int) (others : List Int) (Q W : Nat) :
    omitLayers ((-chosen).toNat :: others.map (fun d => (-d).toNat)) Q +
      allLayers (chosen.toNat :: others.map Int.toNat) W ≤
    (others.map (fun d => (-d).toNat)).sum + chosen.toNat := by
  have h1 := omit_layers_le (-chosen).toNat (others.map (fun d => (-d).toNat)) Q
  have h2 := layers_le_sum (others.map (fun d => (-d).toNat)) Q
  have h3 := all_layers_le chosen.toNat (others.map Int.toNat) W
  have h4 := Nat.min_le_left chosen.toNat W
  omega

-- Add independent per-cell bounds, then add nonnegative pair deficits.
theorem sum_bounds (l : List (Nat × Nat))
    (h : ∀ p ∈ l, p.1 ≤ p.2) :
    (l.map Prod.fst).sum ≤ (l.map Prod.snd).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl : ∀ p ∈ l, p.1 ≤ p.2 := by
      intro p hp
      exact h p (by simp [hp])
    have hr := ih hl
    simp only [List.map_cons, List.sum_cons]
    omega

theorem shared_budget (l : List (Nat × Nat)) (deficit slack : Nat)
    (h : ∀ p ∈ l, p.1 ≤ p.2)
    (hs : (l.map Prod.snd).sum + deficit ≤ slack) :
    (l.map Prod.fst).sum + deficit ≤ slack := by
  have := sum_bounds l h
  omega

-- The factored physical rank transport cannot assert two colors for one cell.
theorem transport_disjoint {Row Color : Type} [DecidableEq Color]
    (rank : Color → Row → Nat) (E : Color → Nat → Nat → Bool)
    (aa : Row → Row → Color) (K : Nat)
    (hE : ∀ z x y, E z (rank z x) (rank z y) = true → aa x y = z)
    (x y : Row) (z w : Color)
    (hz : (decide (rank z x ≠ rank z y ∧ rank z x + rank z y ≤ K) && E z (rank z x) (rank z y)) = true)
    (hw : (decide (rank w x ≠ rank w y ∧ rank w x + rank w y ≤ K) && E w (rank w x) (rank w y)) = true) :
    z = w := by
  have ez := (Bool.and_eq_true_iff.mp hz).2
  have ew := (Bool.and_eq_true_iff.mp hw).2
  exact (hE z x y ez).symm.trans (hE w x y ew)

theorem full_cutoff (r t : Nat) (hr : r ≤ 10) (ht : t ≤ 10) (hne : r ≠ t) : r+t ≤ 19 := by omega

end PhysicalRankCell19

#print axioms PhysicalRankCell19.cellmin_sound
#print axioms PhysicalRankCell19.shared_budget
#print axioms PhysicalRankCell19.transport_disjoint
#print axioms PhysicalRankCell19.full_cutoff
