import Std

namespace SingleRewire84

/-! Rooted path-power arm semantics. `gap` is the number of unselected
positions since the previous selected vertex. Trailing zeros are unrestricted. -/
def valid (k : Nat) : Nat → List Bool → Bool
  | _, [] => true
  | g, true :: xs => (g < k) && valid k 0 xs
  | g, false :: xs => valid k (g+1) xs

def endGap : Nat → List Bool → Nat
  | g, [] => g
  | _, true :: xs => endGap 0 xs
  | g, false :: xs => endGap (g+1) xs

def ones (xs : List Bool) : Nat := xs.countP id

theorem valid_mono (k g h : Nat) (xs : List Bool) (hle : g ≤ h)
    (hv : valid k h xs = true) : valid k g xs = true := by
  induction xs generalizing g h with
  | nil => rfl
  | cons a xs ih =>
    cases a with
    | false =>
      simp only [valid] at hv ⊢
      exact ih (g+1) (h+1) (by omega) hv
    | true =>
      simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at hv ⊢
      exact ⟨by omega, hv.2⟩

theorem valid_append (k g : Nat) (xs ys : List Bool) :
    valid k g (xs ++ ys) = (valid k g xs && valid k (endGap g xs) ys) := by
  induction xs generalizing g with
  | nil => simp [valid, endGap]
  | cons a xs ih =>
    cases a <;> simp [valid, endGap, ih, Bool.and_assoc]

theorem valid_split (k g : Nat) (xs ys : List Bool)
    (hv : valid k g (xs ++ ys) = true) :
    valid k g xs = true ∧ valid k 0 ys = true := by
  rw [valid_append, Bool.and_eq_true] at hv
  exact ⟨hv.1, valid_mono k 0 (endGap g xs) ys (by omega) hv.2⟩

theorem ones_append (xs ys : List Bool) : ones (xs ++ ys) = ones xs + ones ys := by
  simp [ones, List.countP_append]

def words : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

theorem words_len (n : Nat) (w : List Bool) : w ∈ words n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [words]
  | succ n ih =>
    cases w with
    | nil => simp [words]
    | cons a xs => cases a <;> simp [words, ih, List.mem_map]

theorem words_split (l r : Nat) : words (l+r) =
    (words l).flatMap (fun x => (words r).map (x ++ ·)) := by
  induction l with
  | zero => simp [words]
  | succ l ih =>
    rw [show l+1+r = l+r+1 by omega, words, ih]
    simp [words, List.flatMap_append, List.flatMap_map, List.map_flatMap, List.map_map, Function.comp_def]

def coeff (k n j : Nat) : Nat := ((words n).filter (fun w => valid k 0 w && ones w == j)).length

def productCoeff (k l r j : Nat) : Nat :=
    ((words l).flatMap (fun x => (words r).filter (fun y => valid k 0 x && valid k 0 y && ones x + ones y == j))).length

/-- Coefficientwise arm splitting, with literal finite bitstring enumeration.
The product coefficient counts all pairs of independently valid rooted arms. -/
theorem coeff_le_product (k l r j : Nat) : coeff k (l+r) j ≤ productCoeff k l r j := by
  unfold coeff productCoeff
  rw [words_split]
  simp only [List.filter_flatMap, List.filter_map, List.length_flatMap, List.length_map, Function.comp_def]
  have h : ∀ x : List Bool, ((words r).filter (fun y => valid k 0 (x ++ y) && ones (x ++ y) == j)).length ≤
      ((words r).filter (fun y => valid k 0 x && valid k 0 y && ones x + ones y == j)).length := by
    intro x
    have ht : ∀ y : List Bool, (valid k 0 (x ++ y) && ones (x ++ y) == j) = true →
        (valid k 0 x && valid k 0 y && ones x + ones y == j) = true := by
      intro y hy
      simp only [Bool.and_eq_true, beq_iff_eq] at hy ⊢
      obtain ⟨hx,hyv⟩ := valid_split k 0 x y hy.1
      exact ⟨⟨hx,hyv⟩, by simpa [ones_append] using hy.2⟩
    have hh : ∀ (ls : List (List Bool)), (ls.filter (fun y => valid k 0 (x ++ y) && ones (x ++ y) == j)).length ≤
        (ls.filter (fun y => valid k 0 x && valid k 0 y && ones x + ones y == j)).length := by
      intro ls
      induction ls with
      | nil => simp
      | cons y ys ih =>
        by_cases hp : (valid k 0 (x ++ y) && ones (x ++ y) == j) = true
        · have hq := ht y hp
          simp only [List.filter_cons, hp, hq, ite_true, List.length_cons]
          omega
        · by_cases hq : (valid k 0 x && valid k 0 y && ones x + ones y == j) = true
          · simp [hp, hq]
            omega
          · simp [hp, hq]
            exact ih
    exact hh (words r)
  generalize words l = ls
  induction ls with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hh := h x
    omega

/-- A word beginning in a selected position is valid exactly when its tail
is valid, for positive k. This is the exact X*A_{r-1,k} slice. -/
theorem selected_head_valid (k : Nat) (hk : 0 < k) (xs : List Bool) :
    valid k 0 (true :: xs) = valid k 0 xs := by simp [valid, hk]

theorem selected_head_ones (xs : List Bool) : ones (true :: xs) = 1 + ones xs := by
  simp [ones, Nat.add_comm]

/-- In a nonclique-parent rewire, the latest retained old parent is v-1,
except when the deleted old parent is v-1, in which case it is v-2. -/
theorem latest_retained (v k x : Nat) (hk : 2 ≤ k) (hv : k+2 ≤ v)
    (hx : v-k ≤ x ∧ x < v) :
    let b := if x = v-1 then v-2 else v-1
    v-k ≤ b ∧ b < v ∧ b ≠ x ∧
      ∀ p : Nat, v-k ≤ p → p < v → p ≠ x → p ≤ b := by
  dsimp
  split <;> constructor <;> try omega
  all_goals constructor <;> try omega
  all_goals constructor <;> try omega
  all_goals intro p hp1 hp2 hp3; omega

/-- If the new parent set is a clique, the new parent is the immediately
preceding outside vertex, or one further back when the last parent was removed. -/
theorem clique_rewire_cases (v k x y : Nat) (hk : 2 ≤ k) (hv : k+2 ≤ v)
    (hx : v-k ≤ x ∧ x < v) (hy : y < v-k)
    (hclique : ∀ p : Nat, v-k ≤ p → p < v → p ≠ x → p ≤ y+k) :
    y+k+1=v ∨ (x+1=v ∧ y+k+2=v) := by
  have h := latest_retained v k x hk hv hx
  dsimp at h
  split at h <;> rename_i hh
  · have hb := hclique (v-2) h.1 h.2.1 h.2.2.1
    omega
  · have hb := hclique (v-1) h.1 h.2.1 h.2.2.1
    omega

/-- For old parent x=v-k, deleting its edge cannot create a later
nonclique parent set, because no later path-window contains x and v. -/
theorem oldest_no_later_defect (v k w x : Nat) (hx : x = v-k) (hw : v < w)
    (hv : k ≤ v) : ¬ (w-k ≤ x ∧ x < w) := by omega

/-- Every non-oldest removed parent occurs with v in the very next window. -/
theorem nonoldest_next_defect (v k x : Nat) (hk : 2 ≤ k) (hv : k ≤ v)
    (hx : v-k < x ∧ x < v) :
    v+1-k ≤ x ∧ x < v+1 ∧ v+1-k ≤ v ∧ v < v+1 := by omega

/-- Arm lengths in the witness with latest retained parent v-1. -/
theorem witness_lengths_one (n k v y : Nat)
    (hn : v ≤ n) (hy : 1 ≤ y ∧ y+k+2 ≤ v) :
    (y-1) + (v-k-2-y) + (n-v) = n-k-3 := by omega

/-- The extra skipped vertex v-1 is optional when b=v-2. -/
theorem witness_lengths_two (n k v y : Nat)
    (hn : v ≤ n) (hy : 1 ≤ y ∧ y+k+3 ≤ v) :
    (y-1) + (v-k-3-y) + 1 + (n-v) = n-k-3 := by omega

/-- In the immediate-outside clique case, the left and right lengths,
with the first right vertex selected, account for the exact target. -/
theorem clique_lengths_one (n k v y : Nat) (hr : v < n) (hy : 1 ≤ y)
    (h : y+k+1=v) : (y-1)+(n-v-1)=n-k-3 := by omega

theorem clique_lengths_two (n k v y : Nat) (hr : v < n) (hy : 1 ≤ y)
    (h : y+k+2=v) : (y-1)+(n-v-1)+1=n-k-3 := by omega

/-- Scalar cancellation of the lost slice: if the loss is bounded by the
complement of a forced positive slice, that slice is a genuine surplus. -/
theorem surplus_slice (gain loss forced : Nat) (h : loss + forced ≤ gain) :
    forced ≤ gain-loss := by omega

theorem two_surplus_slices (g0 l0 f0 g1 l1 f1 extra : Nat)
    (h0 : l0+f0≤g0) (h1 : l1+f1≤g1) :
    f0+f1 ≤ g0+g1+extra-(l0+l1) := by omega

/-! Literal graph semantics for the bad-but-connected witness. -/
def pair (a b p q : Nat) : Prop := (a=p ∧ b=q) ∨ (a=q ∧ b=p)

def pathEdge (k a b : Nat) : Prop := a ≠ b ∧ a ≤ b+k ∧ b ≤ a+k

def rewireEdge (k v x y a b : Nat) : Prop :=
  (pathEdge k a b ∧ ¬ pair a b v x) ∨ pair a b v y

theorem edges_before_unchanged (k v x y a b : Nat) (ha : a<v) (hb : b<v) :
    rewireEdge k v x y a b ↔ pathEdge k a b := by
  unfold rewireEdge pair pathEdge
  constructor <;> intro h <;> omega

theorem edges_after_unchanged (k v x y a b : Nat)
    (hx : x<v) (hy : y<v) (ha : v≤a) (hb : v≤b) :
    rewireEdge k v x y a b ↔ pathEdge k a b := by
  unfold rewireEdge pair pathEdge
  constructor <;> intro h <;> omega

/-- The nonclique-parent witness contains a literal length-two path y-v-b.
No earlier vertex outside the deleted parent window of b can join b. -/
theorem direct_witness_edges (k v x y b : Nat) (hk : 2≤k)
    (hb : v-k≤b ∧ b<v ∧ b≠x) (hy : y+k<b) (hx : v-k≤x ∧ x<v) :
    rewireEdge k v x y y v ∧ rewireEdge k v x y b v ∧
      ¬ rewireEdge k v x y y b ∧
      (∀ a, a+k<b → ¬ rewireEdge k v x y a b) := by
  unfold rewireEdge pathEdge pair
  constructor
  · omega
  constructor
  · omega
  constructor
  · omega
  · intro a ha
    omega

/-- The optional intervening old parent is adjacent to b, despite the
removed edge from x to v. -/
theorem intervening_neighbor (k v x y : Nat) (hk : 2≤k) (hv : 2≤v)
    (hx : x=v-1) : rewireEdge k v x y (v-2) x := by
  unfold rewireEdge pathEdge pair
  omega

/-- In the immediate-outside local window, all retained old parents connect
the two changed endpoints to v, whenever these endpoints are selected. -/
theorem immediate_local_bridge (k v x y p : Nat) (hk : 2≤k)
    (hy : y+k+1=v) (hx : y<x ∧ x<v)
    (hp : y<p ∧ p<v ∧ p≠x) :
    rewireEdge k v x y p v ∧ rewireEdge k v x y p x ∧
    rewireEdge k v x y p y ∧ pathEdge k p v ∧ pathEdge k p x ∧ pathEdge k p y := by
  unfold rewireEdge pathEdge pair
  repeat' constructor <;> omega

/-- For the second local window, every middle vertex is adjacent to all four
boundary vertices both before and after the rewire. -/
theorem further_local_bridge (k v x y p : Nat) (hk : 2≤k)
    (hy : y+k+2=v) (hx : x+1=v) (hp : y+2≤p ∧ p≤y+k) :
    rewireEdge k v x y p v ∧ rewireEdge k v x y p x ∧
    rewireEdge k v x y p y ∧ rewireEdge k v x y p (y+1) ∧
    pathEdge k p v ∧ pathEdge k p x ∧ pathEdge k p y ∧ pathEdge k p (y+1) := by
  unfold rewireEdge pathEdge pair
  repeat' constructor <;> omega

/-- Right-neighbor nesting: deleting x-v can break a two-vertex local
selection only if the right arm avoids all right neighbors of x. -/
theorem right_neighbor_nested (k v x r : Nat) (hx : x<v) (hr : v<r)
    (he : pathEdge k x r) : pathEdge k v r := by
  unfold pathEdge at *
  omega

#print axioms valid_split
#print axioms words_len
#print axioms words_split
#print axioms coeff_le_product
#print axioms selected_head_valid
#print axioms selected_head_ones
#print axioms latest_retained
#print axioms clique_rewire_cases
#print axioms oldest_no_later_defect
#print axioms nonoldest_next_defect
#print axioms witness_lengths_one
#print axioms witness_lengths_two
#print axioms clique_lengths_one
#print axioms clique_lengths_two
#print axioms surplus_slice
#print axioms two_surplus_slices
#print axioms edges_before_unchanged
#print axioms edges_after_unchanged
#print axioms direct_witness_edges
#print axioms intervening_neighbor
#print axioms immediate_local_bridge
#print axioms further_local_bridge
#print axioms right_neighbor_nested

end SingleRewire84
