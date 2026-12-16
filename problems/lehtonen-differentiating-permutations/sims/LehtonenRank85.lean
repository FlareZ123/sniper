import Std

/-! Independent source-faithful rank bridge for Lehtonen Problem 7.3.
    No Mathlib; a standardized word is literally the list of ranks of its entries.
    Proofs are universally quantified in the selected word and exchanged values. -/
namespace LehtonenRank85

def rank (w : List Nat) (x : Nat) : Nat :=
  w.countP (fun y => decide (y < x))

def standardize (w : List Nat) : List Nat := w.map (rank w)

@[simp] theorem rank_nil (x : Nat) : rank [] x = 0 := rfl

theorem rank_cons (a : Nat) (w : List Nat) (x : Nat) :
    rank (a :: w) x = rank w x + (if a < x then 1 else 0) := by
  simp [rank, List.countP_cons]

theorem rank_append (u v : List Nat) (x : Nat) :
    rank (u ++ v) x = rank u x + rank v x := by
  simp [rank]

theorem rank_insert (u v : List Nat) (a x : Nat) :
    rank (u ++ a :: v) x = rank (u ++ v) x + (if a < x then 1 else 0) := by
  rw [rank_append, rank_cons, rank_append]
  omega

theorem rank_mono (w : List Nat) {a b : Nat} (h : a ≤ b) : rank w a ≤ rank w b := by
  unfold rank
  apply List.countP_mono_left
  intro x _ hx
  simp at hx ⊢
  omega

theorem rank_strict_of_mem (w : List Nat) {a b : Nat} (h : a < b) (ha : a ∈ w) :
    rank w a < rank w b := by
  induction w with
  | nil => simp at ha
  | cons x w ih =>
    rw [rank_cons, rank_cons]
    rcases List.mem_cons.mp ha with he | hm
    · subst x
      have H := rank_mono w (Nat.le_of_lt h)
      simp [h]
      omega
    · have H := ih hm
      split <;> split <;> omega

-- The decreasing rotation of precisely the closed rank interval [a,b].
def down (a b x : Nat) : Nat :=
  if x = a then b else if a < x ∧ x ≤ b then x-1 else x

def up (a b x : Nat) : Nat :=
  if x = b then a else if a ≤ x ∧ x < b then x+1 else x

theorem up_down {a b : Nat} (h : a ≤ b) (x : Nat) : up a b (down a b x) = x := by
  by_cases hx : x = a
  · subst x
    simp [down,up]
  · by_cases hmid : a < x ∧ x ≤ b
    · have hnot : x-1 ≠ b := by omega
      have hmid' : a ≤ x-1 ∧ x-1 < b := by omega
      simp [down,up,hx,hmid,hnot,hmid']
      omega
    · have hnot : x ≠ b := by omega
      have hmid' : ¬ (a ≤ x ∧ x < b) := by omega
      simp [down,up,hx,hmid,hnot,hmid']

theorem down_up {a b : Nat} (h : a ≤ b) (x : Nat) : down a b (up a b x) = x := by
  by_cases hx : x = b
  · subst x
    simp [down,up]
  · by_cases hmid : a ≤ x ∧ x < b
    · have hnot : x+1 ≠ a := by omega
      have hmid' : a < x+1 ∧ x+1 ≤ b := by omega
      simp [down,up,hx,hmid,hnot,hmid']
    · have hnot : x ≠ a := by omega
      have hmid' : ¬ (a < x ∧ x ≤ b) := by omega
      simp [down,up,hx,hmid,hnot,hmid']

-- Same slot, distinct values, arbitrary prefix/suffix.  The unexchanged
-- entries can have repetitions; only a,b are forbidden among those entries.
theorem unchanged_entry (u v : List Nat) {a b x : Nat} (h : a < b)
    (hx : x ∈ u ++ v) (hxa : x ≠ a) (hxb : x ≠ b) :
    rank (u ++ b :: v) x =
      down (rank (u ++ v) a) (rank (u ++ v) b) (rank (u ++ a :: v) x) := by
  rw [rank_insert u v b x, rank_insert u v a x]
  have Hab := rank_mono (u ++ v) (Nat.le_of_lt h)
  by_cases h1 : x < a
  · have H := rank_strict_of_mem (u ++ v) h1 hx
    have hb : ¬ b < x := by omega
    have ha : ¬ a < x := by omega
    have Hnot : rank (u ++ v) x ≠ rank (u ++ v) a := by omega
    have Hmid : ¬ (rank (u ++ v) a < rank (u ++ v) x ∧ rank (u ++ v) x ≤ rank (u ++ v) b) := by omega
    simp [ha, hb, down, Hnot, Hmid]
  · by_cases h2 : x < b
    · have hax : a < x := by omega
      have hb : ¬ b < x := by omega
      have H1 := rank_mono (u ++ v) (Nat.le_of_lt hax)
      have H2 := rank_strict_of_mem (u ++ v) h2 hx
      have Hnot : rank (u ++ v) x + 1 ≠ rank (u ++ v) a := by omega
      have Hmid : rank (u ++ v) a < rank (u ++ v) x + 1 ∧ rank (u ++ v) x + 1 ≤ rank (u ++ v) b := by omega
      simp [hax, hb, down, Hnot, Hmid]
    · have hbx : b < x := by omega
      have hax : a < x := by omega
      have H := rank_mono (u ++ v) (Nat.le_of_lt hbx)
      have Hnot : rank (u ++ v) x + 1 ≠ rank (u ++ v) a := by omega
      have Hmid : ¬ (rank (u ++ v) a < rank (u ++ v) x + 1 ∧ rank (u ++ v) x + 1 ≤ rank (u ++ v) b) := by omega
      simp [hax, hbx, down, Hnot, Hmid]

theorem exchanged_entry (u v : List Nat) {a b : Nat} :
    rank (u ++ b :: v) b =
      down (rank (u ++ v) a) (rank (u ++ v) b) (rank (u ++ a :: v) a) := by
  rw [rank_insert, rank_insert]
  simp [down]

-- Exact word-level relation, not merely a necessary rank inequality.
theorem standardized_exchange (u v : List Nat) {a b : Nat} (h : a < b)
    (ha : a ∉ u ++ v) (hb : b ∉ u ++ v) :
    standardize (u ++ b :: v) =
      (standardize (u ++ a :: v)).map (down (rank (u ++ v) a) (rank (u ++ v) b)) := by
  unfold standardize
  simp only [List.map_append, List.map_cons, List.map_map]
  have hentry : ∀ x ∈ u ++ v, rank (u ++ b :: v) x =
      down (rank (u ++ v) a) (rank (u ++ v) b) (rank (u ++ a :: v) x) := by
    intro x hx
    exact unchanged_entry u v h hx (by intro he; subst x; exact ha hx)
      (by intro he; subst x; exact hb hx)
  have hu : u.map (rank (u ++ b :: v)) =
      u.map ((down (rank (u ++ v) a) (rank (u ++ v) b)) ∘ rank (u ++ a :: v)) := by
    apply List.map_congr_left
    intro x hx
    exact hentry x (List.mem_append_left v hx)
  have hv : v.map (rank (u ++ b :: v)) =
      v.map ((down (rank (u ++ v) a) (rank (u ++ v) b)) ∘ rank (u ++ a :: v)) := by
    apply List.map_congr_left
    intro x hx
    exact hentry x (List.mem_append_right u hx)
  rw [hu, hv, exchanged_entry u v]

-- Literal count of intermediate selected values equals the interval displacement.
theorem rank_gap (w : List Nat) {a b : Nat} (h : a ≤ b) :
    rank w b = rank w a + w.countP (fun x => decide (a ≤ x) && decide (x < b)) := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    rw [rank_cons, rank_cons, List.countP_cons, ih]
    by_cases h1 : a ≤ x <;> by_cases h2 : x < b
    · have h3 : ¬ x < a := by omega
      simp [h1,h2,h3]
      omega
    · have h3 : ¬ x < a := by omega
      simp [h1,h2,h3]
    · have h3 : x < a := by omega
      simp [h1,h2,h3]
      omega
    · omega

-- A genuine distinct-entry word standardizes to a permutation of [0,length).
theorem rank_lt_length (w : List Nat) {x : Nat} (hx : x ∈ w) : rank w x < w.length := by
  have hle : rank w x ≤ w.length := List.countP_le_length
  have hne : rank w x ≠ w.length := by
    intro h
    have H := List.countP_eq_length.mp h x hx
    simp at H
  omega

theorem rank_injective_on (w : List Nat) {x y : Nat} (hx : x ∈ w) (hy : y ∈ w)
    (h : rank w x = rank w y) : x = y := by
  by_cases hn : x = y
  · exact hn
  · rcases Nat.lt_or_gt_of_ne hn with hl | hg
    · have := rank_strict_of_mem w hl hx
      omega
    · have := rank_strict_of_mem w hg hy
      omega

theorem nodup_map_rank (w z : List Nat) (hz : z.Nodup) (hs : z ⊆ w) :
    (z.map (rank w)).Nodup := by
  induction z with
  | nil => simp
  | cons x z ih =>
    rw [List.nodup_cons] at hz
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      rcases List.mem_map.mp hm with ⟨y, hy, he⟩
      have H := rank_injective_on w (hs (List.mem_cons_of_mem x hy))
        (hs (List.mem_cons_self ..)) he
      exact hz.1 (H ▸ hy)
    · apply ih hz.2
      intro y hy
      exact hs (List.mem_cons_of_mem x hy)

theorem standardize_nodup (w : List Nat) (hw : w.Nodup) : (standardize w).Nodup :=
  nodup_map_rank w w hw (fun {_} h => h)

theorem standardize_perm (w : List Nat) (hw : w.Nodup) :
    List.Perm (standardize w) (List.range w.length) := by
  have hn := standardize_nodup w hw
  have hs : standardize w ⊆ List.range w.length := by
    intro k hk
    rcases List.mem_map.mp hk with ⟨x,hx,rfl⟩
    exact List.mem_range.mpr (rank_lt_length w hx)
  apply (List.perm_ext_iff_of_nodup hn List.nodup_range).mpr
  intro k
  constructor
  · exact fun h => hs h
  · intro hk
    by_cases hnot : k ∈ standardize w
    · exact hnot
    · exfalso
      have hsub : standardize w ⊆ (List.range w.length).erase k := by
        intro x hx
        have H : x ≠ k := by
          intro he
          subst x
          exact hnot hx
        exact (List.mem_erase_of_ne H).mpr (hs hx)
      have hle := hn.length_le_of_subset hsub
      simp [standardize, hk] at hle
      have hlt := List.mem_range.mp hk
      omega

#print axioms standardize_perm
#print axioms standardized_exchange
#print axioms up_down
#print axioms down_up
#print axioms rank_gap
end LehtonenRank85
