import Std

/-! Abstract displacement-array bridge for the two insertion rules.
    Indices are one-based; values outside the declared length are irrelevant.
    The physical parking argument in the accompanying manuscript supplies the
    hypotheses, not a postulated theorem inside this file. -/
namespace LahInsertion51

abbrev D := Nat → Nat

def late (n p : Nat) (d : D) : D := fun t =>
  if t ≤ p then d t else
  if t = p+1 then t-n else
  if t = p+2 then t-n else d (t-2)+2

def zero (n p : Nat) (d : D) : D := fun t =>
  if t ≤ p then d t else
  if t = p+1 then 0 else
  if t = p+2 then 1 else
  if t ≤ n+1 then d (t-2) else d (t-2)+2

-- At a synchronized suffix, its old preference is at most n-1.
def CleanLower (n k : Nat) (d : D) : Prop :=
  ∀ t, k < t → t ≤ 2*n-2 → t-(n-1) ≤ d t

def PositiveSuffix (n k : Nat) (d : D) : Prop :=
  ∀ t, k < t → t ≤ 2*n-2 → 0 < d t

def Marker (n : Nat) (e : D) (t : Nat) : Prop :=
  e t = t-n ∧ e (t+1) = t+1-n

-- In the strict-late case, the two max-label positions are exactly the
-- suffix positions at which d_t=t-n.
theorem late_single_marker (n p k t : Nat) (d : D)
    (hn : 2 ≤ n) (hk : k ≤ n) (hp : n ≤ p) (hmax : p ≤ 2*n-2)
    (hc : CleanLower n k d) (ht : n+1 ≤ t) (ht' : t ≤ 2*n) :
    late n p d t = t-n ↔ t = p+1 ∨ t = p+2 := by
  unfold late
  split
  · rename_i h
    have hl := hc t (by omega) (by omega)
    omega
  · rename_i h
    split
    · rename_i h1; simp [h1]
    · rename_i h1
      split
      · rename_i h2; simp [h2]
      · rename_i h2
        have hl := hc (t-2) (by omega) (by omega)
        omega

theorem late_pair_marker (n p k t : Nat) (d : D)
    (hn : 2 ≤ n) (hk : k ≤ n) (hp : n ≤ p) (hmax : p ≤ 2*n-2)
    (hc : CleanLower n k d) (ht : n+1 ≤ t) (ht' : t+1 ≤ 2*n) :
    Marker n (late n p d) t ↔ t = p+1 := by
  unfold Marker
  rw [late_single_marker n p k t d hn hk hp hmax hc ht (by omega),
      late_single_marker n p k (t+1) d hn hk hp hmax hc (by omega) ht']
  omega

-- Zero insertions cannot create a strict-late marker: the second member
-- of any alleged pair is already after the new synchronization cutoff.
theorem zero_no_marker (n p k t : Nat) (d : D)
    (hn : 2 ≤ n) (hkp : k ≤ p) (hp : p ≤ n-1)
    (hc : CleanLower n k d) (ht : n+1 ≤ t) (ht' : t+1 ≤ 2*n) :
    ¬ Marker n (zero n p d) t := by
  intro h
  have h1 := h.2
  have htp : ¬ t+1 ≤ p := by omega
  have ht1 : t+1 ≠ p+1 := by omega
  have ht2 : t+1 ≠ p+2 := by omega
  have htn : ¬ t+1 ≤ n+1 := by omega
  simp only [zero, ite_eq_right htp, ite_eq_right ht1, ite_eq_right ht2, ite_eq_right htn] at h1
  have hl := hc (t+1-2) (by omega) (by omega)
  omega

-- The rightmost zero records the zero insertion gap, even if the old
-- unsynchronized prefix has arbitrary zeros.
theorem zero_at_gap (n p : Nat) (d : D) : zero n p d (p+1) = 0 := by
  simp [zero, show ¬ p+1 ≤ p by omega]

theorem zero_positive_after (n p k t : Nat) (d : D)
    (hkp : k ≤ p) (hc : PositiveSuffix n k d)
    (ht : p+1 < t) (ht' : t ≤ 2*n) : 0 < zero n p d t := by
  have htp : ¬ t ≤ p := by omega
  have ht1 : t ≠ p+1 := by omega
  unfold zero
  simp only [htp, ht1, ite_false]
  split
  · omega
  · rename_i h2
    have hl := hc (t-2) (by omega) (by omega)
    split <;> omega

-- Pointwise inverse transformations.
def undoLate (p : Nat) (e : D) : D := fun t =>
  if t ≤ p then e t else e (t+2)-2

def undoZero (n p : Nat) (e : D) : D := fun t =>
  if t ≤ p then e t else
  if t ≤ n-1 then e (t+2) else e (t+2)-2

theorem undo_late (n p t : Nat) (d : D) :
    undoLate p (late n p d) t = d t := by
  unfold undoLate
  split
  · rename_i h; simp [late, h]
  · rename_i h
    have h1 : ¬ t+2 ≤ p := by omega
    have h2 : t+2 ≠ p+1 := by omega
    have h3 : t+2 ≠ p+2 := by omega
    simp only [late, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, Nat.add_sub_cancel]

theorem undo_zero (n p t : Nat) (d : D) (hn : 1 ≤ n) :
    undoZero n p (zero n p d) t = d t := by
  unfold undoZero
  split
  · rename_i h; simp [zero, h]
  · rename_i h
    have h1 : ¬ t+2 ≤ p := by omega
    have h2 : t+2 ≠ p+1 := by omega
    have h3 : t+2 ≠ p+2 := by omega
    split
    · rename_i h4
      have h5 : t+2 ≤ n+1 := by omega
      simp only [zero, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_left h5, Nat.add_sub_cancel]
    · rename_i h4
      have h5 : ¬ t+2 ≤ n+1 := by omega
      simp only [zero, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h5, Nat.add_sub_cancel]

-- All three collision cases, using equality only on the finite output range.
def Agree (n : Nat) (a b : D) : Prop :=
  ∀ t, 1 ≤ t → t ≤ 2*n → a t = b t

theorem late_late_gap_unique (n p q k l : Nat) (d f : D)
    (hn : 2 ≤ n) (hk : k ≤ n) (hl : l ≤ n)
    (hp : n ≤ p) (hq : n ≤ q) (hpm : p ≤ 2*n-2) (hqm : q ≤ 2*n-2)
    (hd : CleanLower n k d) (hf : CleanLower n l f)
    (ha : Agree n (late n p d) (late n q f)) : p=q := by
  have h := (late_pair_marker n p k (p+1) d hn hk hp hpm hd (by omega) (by omega)).2 rfl
  have h1 := ha (p+1) (by omega) (by omega)
  have h2 := ha (p+2) (by omega) (by omega)
  have hh : Marker n (late n q f) (p+1) := by
    unfold Marker at h ⊢
    exact ⟨h1.symm.trans h.1, h2.symm.trans h.2⟩
  have he := (late_pair_marker n q l (p+1) f hn hl hq hqm hf (by omega) (by omega)).1 hh
  omega

theorem late_zero_disjoint (n p q k l : Nat) (d f : D)
    (hn : 2 ≤ n) (hk : k ≤ n) (hp : n ≤ p) (hpm : p ≤ 2*n-2)
    (hlq : l ≤ q) (hq : q ≤ n-1)
    (hd : CleanLower n k d) (hf : CleanLower n l f) :
    ¬ Agree n (late n p d) (zero n q f) := by
  intro ha
  have h := (late_pair_marker n p k (p+1) d hn hk hp hpm hd (by omega) (by omega)).2 rfl
  have h1 := ha (p+1) (by omega) (by omega)
  have h2 := ha (p+2) (by omega) (by omega)
  have hh : Marker n (zero n q f) (p+1) := by
    unfold Marker at h ⊢
    exact ⟨h1.symm.trans h.1, h2.symm.trans h.2⟩
  exact zero_no_marker n q l (p+1) f hn hlq hq hf (by omega) (by omega) hh

theorem zero_zero_gap_unique (n p q k l : Nat) (d f : D)
    (hn : 2 ≤ n) (hkp : k ≤ p) (hlq : l ≤ q)
    (hp : p ≤ n-1) (hq : q ≤ n-1)
    (hd : PositiveSuffix n k d) (hf : PositiveSuffix n l f)
    (ha : Agree n (zero n p d) (zero n q f)) : p=q := by
  rcases Nat.lt_trichotomy p q with h | h | h
  · have hpos := zero_positive_after n p k (q+1) d hkp hd (by omega) (by omega)
    have he := ha (q+1) (by omega) (by omega)
    rw [zero_at_gap] at he
    omega
  · exact h
  · have hpos := zero_positive_after n q l (p+1) f hlq hf (by omega) (by omega)
    have he := ha (p+1) (by omega) (by omega)
    rw [zero_at_gap] at he
    omega

-- Invariants supplied by the two output transformations themselves.
theorem late_preserves_invariants (n p k : Nat) (d : D)
    (hn : 2 ≤ n) (hk : k ≤ n) (hp : n ≤ p) (hmax : p ≤ 2*n-2)
    (hc : CleanLower n k d) (hs : PositiveSuffix n k d) :
    CleanLower (n+1) k (late n p d) ∧ PositiveSuffix (n+1) k (late n p d) := by
  constructor
  · intro t hkt ht
    unfold late
    split
    · rename_i h; have hlow := hc t hkt (by omega); omega
    · rename_i h
      split
      · omega
      · split
        · omega
        · have hlow := hc (t-2) (by omega) (by omega); omega
  · intro t hkt ht
    unfold late
    split
    · rename_i h; exact hs t hkt (by omega)
    · rename_i h
      split
      · omega
      · split <;> omega

theorem zero_preserves_invariants (n p k : Nat) (d : D)
    (hn : 2 ≤ n) (hkp : k ≤ p) (hp : p ≤ n-1)
    (hc : CleanLower n k d) :
    CleanLower (n+1) (n+1) (zero n p d) ∧ PositiveSuffix (n+1) (n+1) (zero n p d) := by
  constructor
  · intro t hnt ht
    have h1 : ¬ t ≤ p := by omega
    have h2 : t ≠ p+1 := by omega
    have h3 : t ≠ p+2 := by omega
    have h4 : ¬ t ≤ n+1 := by omega
    simp only [zero, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4]
    have hlow := hc (t-2) (by omega) (by omega)
    omega
  · intro t hnt ht
    have h1 : ¬ t ≤ p := by omega
    have h2 : t ≠ p+1 := by omega
    have h3 : t ≠ p+2 := by omega
    have h4 : ¬ t ≤ n+1 := by omega
    simp only [zero, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4]
    omega

#print axioms late_single_marker
#print axioms late_pair_marker
#print axioms zero_no_marker
#print axioms zero_at_gap
#print axioms zero_positive_after
#print axioms undo_late
#print axioms undo_zero
#print axioms late_late_gap_unique
#print axioms late_zero_disjoint
#print axioms zero_zero_gap_unique
#print axioms late_preserves_invariants
#print axioms zero_preserves_invariants
end LahInsertion51
