import Std

namespace CutForest99

-- A rank sequence with no strict peak, and no constant adjacent pair.
def NoPeak (a : Nat → Nat) (m : Nat) : Prop :=
  (∀ i, i < m → a i ≠ a (i+1)) ∧
  (∀ i, i+1 < m → a i < a (i+1) → a (i+1) < a (i+2))

theorem noPeak_prefix (a : Nat → Nat) (m : Nat) (h : NoPeak a (m+1)) : NoPeak a m := by
  constructor
  · intro i hi; exact h.1 i (by omega)
  · intro i hi; exact h.2 i (by omega)

theorem descending_prefix (a : Nat → Nat) (m : Nat) (h : NoPeak a (m+1))
    (hd : a (m+1) < a m) : m+1 + a (m+1) ≤ a 0 := by
  induction m with
  | zero => omega
  | succ m ih =>
    have hp : a (m+1) < a m := by
      have hn := h.1 m (by omega)
      by_cases hc : a (m+1) < a m
      · exact hc
      · have hu : a m < a (m+1) := by omega
        have hh := h.2 m (by omega) hu
        rw [show m + 2 = m + 1 + 1 by omega] at hh
        omega
    have hb := ih (noPeak_prefix a (m+1) h) hp
    omega

theorem path_rank_bound (a : Nat → Nat) (m : Nat) (h : NoPeak a m) : m ≤ a 0 + a m := by
  induction m with
  | zero => omega
  | succ m ih =>
    have hn := h.1 m (by omega)
    by_cases hd : a (m+1) < a m
    · have := descending_prefix a m h hd
      omega
    · have hb := ih (noPeak_prefix a m h)
      omega

-- An orientation with at most one outgoing arc per vertex and a decreasing rank.
def RankedParent {V : Type} (p : V → Option V) (r : V → Nat) : Prop :=
  ∀ x y, p x = some y → r y < r x

def ParentAdj {V : Type} (p : V → Option V) (x y : V) : Prop :=
  p x = some y ∨ p y = some x

def SimplePath {V : Type} (v : Nat → V) (m : Nat) : Prop :=
  ∀ i j, i ≤ m → j ≤ m → v i = v j → i = j

theorem parent_no_peak {V : Type} (p : V → Option V) (r : V → Nat)
    (hr : RankedParent p r) (v : Nat → V) (m : Nat)
    (hinj : SimplePath v m)
    (ha : ∀ i, i < m → ParentAdj p (v i) (v (i+1))) :
    NoPeak (fun i => r (v i)) m := by
  constructor
  · intro i hi he
    change r (v i) = r (v (i+1)) at he
    rcases ha i hi with hf | hb
    · have := hr _ _ hf; omega
    · have := hr _ _ hb; omega
  · intro i hi hu
    change r (v i) < r (v (i+1)) at hu
    change r (v (i+1)) < r (v (i+2))
    have hback : p (v (i+1)) = some (v i) := by
      rcases ha i (by omega) with hf | hb
      · have := hr _ _ hf; omega
      · exact hb
    rcases ha (i+1) hi with hf | hb
    · have he : v i = v (i+2) := Option.some.inj (hback.symm.trans hf)
      have := hinj i (i+2) (by omega) (by omega) he
      omega
    · exact hr _ _ hb

theorem parent_simple_path_bound {V : Type} (p : V → Option V) (r : V → Nat)
    (hr : RankedParent p r) (D : Nat) (hD : ∀ x, r x ≤ D)
    (v : Nat → V) (m : Nat) (hinj : SimplePath v m)
    (ha : ∀ i, i < m → ParentAdj p (v i) (v (i+1))) : m ≤ 2*D := by
  have h := path_rank_bound (fun i => r (v i)) m (parent_no_peak p r hr v m hinj ha)
  change m ≤ r (v 0) + r (v m) at h
  have h0 := hD (v 0)
  have hm := hD (v m)
  omega

-- No path of length at least g-1 in the selected color, where g ≥ 2D+2.
theorem parent_no_long_broken_cycle {V : Type} (p : V → Option V) (r : V → Nat)
    (hr : RankedParent p r) (D g : Nat) (hD : ∀ x, r x ≤ D)
    (hg : 2*D+2 ≤ g) (v : Nat → V) (m : Nat) (hm : g-1 ≤ m)
    (hinj : SimplePath v m)
    (ha : ∀ i, i < m → ParentAdj p (v i) (v (i+1))) : False := by
  have := parent_simple_path_bound p r hr D hD v m hinj ha
  omega

-- Bounds for the nonselected intervals of a block-cut path or cycle.
-- An offset a is the first endpoint of a selected edge in a block of B vertices.
theorem consecutive_cut_gap (B a b : Nat) (ha : a+2 ≤ B) (hb : b+2 ≤ B) :
    B+b-a-1 ≤ 2*B-3 := by omega

theorem cycle_wrap_gap (B a b rem : Nat) (ha : a+2 ≤ B) (hb : b+2 ≤ B)
    (hr : rem < B) : B+rem+b-a-1 ≤ 3*B-4 := by omega

theorem path_initial_gap (B a : Nat) (ha : a+2 ≤ B) : a ≤ 3*B-4 := by omega

theorem path_terminal_gap (B a rem : Nat) (ha : a+2 ≤ B) (hr : rem < B) :
    B+rem-a-2 ≤ 3*B-4 := by omega

theorem path_no_full_block (B n : Nat) (h : n < B) : n-1 ≤ 3*B-4 := by omega

theorem combined_bound (k : Nat) (hk : 2 ≤ k) (g : Nat) (hg : 6*k-2 ≤ g) :
    2*(2*k)+2 ≤ g ∧ 3*(2*k)-4 < g-1 := by omega

-- Cycles are partitioned into q ≥ 2 blocks of 2k vertices, with the
-- remainder distributed over q gaps.  Every gap has length at most k.
theorem balanced_gap_bound (k a b t : Nat) (ha : a+2 ≤ 2*k)
    (hb : b+2 ≤ 2*k) (ht : t ≤ k) :
    2*k+t+b-a-1 ≤ 5*k-3 := by omega

theorem balanced_threshold (k g : Nat) (hk : 2 ≤ k)
    (h1 : 4*k+2 ≤ g) (h2 : 5*k-1 ≤ g) :
    2*(2*k)+2 ≤ g ∧ 5*k-3 < g-1 := by omega

#print axioms balanced_gap_bound
#print axioms balanced_threshold
#print axioms descending_prefix
#print axioms parent_simple_path_bound
#print axioms parent_no_long_broken_cycle
#print axioms consecutive_cut_gap
#print axioms cycle_wrap_gap
#print axioms path_initial_gap
#print axioms path_terminal_gap
#print axioms path_no_full_block
#print axioms combined_bound

end CutForest99
