import Std

/-! Core displacement-array bridge for the enlarged monotone-zero family.
    The physical parking argument supplies synchronized-tail hypotheses. -/
namespace MonotoneZero51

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

def CleanLower (n c : Nat) (d : D) : Prop :=
  ∀ t, c < t → t ≤ 2*n-2 → t-(n-1) ≤ d t

def RightmostZero (n z : Nat) (d : D) : Prop :=
  1 ≤ z ∧ z ≤ 2*n-2 ∧ d z = 0 ∧
  ∀ t, z < t → t ≤ 2*n-2 → 0 < d t

def Marker (n : Nat) (e : D) (t : Nat) : Prop :=
  e t = t-n ∧ e (t+1) = t+1-n

def Agree (n : Nat) (a b : D) : Prop :=
  ∀ t, 1 ≤ t → t ≤ 2*n → a t = b t

-- The zero insertion does NOT require c <= p. Only c <= n-1 matters.
theorem zero_no_marker (n p c t : Nat) (d : D)
    (hn : 2 ≤ n) (hc : c ≤ n-1) (hp : p ≤ n-1)
    (hclean : CleanLower n c d) (ht : n+1 ≤ t) (ht' : t+1 ≤ 2*n) :
    ¬ Marker n (zero n p d) t := by
  intro h
  have h1 := h.2
  have htp : ¬ t+1 ≤ p := by omega
  have ht1 : t+1 ≠ p+1 := by omega
  have ht2 : t+1 ≠ p+2 := by omega
  have htn : ¬ t+1 ≤ n+1 := by omega
  simp only [zero, ite_eq_right htp, ite_eq_right ht1, ite_eq_right ht2, ite_eq_right htn] at h1
  have hl := hclean (t+1-2) (by omega) (by omega)
  omega

theorem zero_at_gap (n p : Nat) (d : D) : zero n p d (p+1) = 0 := by
  simp [zero, show ¬ p+1 ≤ p by omega]

theorem zero_positive_after (n p z t : Nat) (d : D)
    (hzp : z ≤ p) (hz : RightmostZero n z d)
    (ht : p+1 < t) (ht' : t ≤ 2*n) : 0 < zero n p d t := by
  have htp : ¬ t ≤ p := by omega
  have ht1 : t ≠ p+1 := by omega
  unfold zero
  simp only [htp, ht1, ite_false]
  split
  · omega
  · rename_i h2
    have hl := hz.2.2.2 (t-2) (by omega) (by omega)
    split <;> omega

theorem zero_rightmost (n p z : Nat) (d : D)
    (hn : 2 ≤ n) (hp : p ≤ n-1) (hzp : z ≤ p) (hz : RightmostZero n z d) :
    RightmostZero (n+1) (p+1) (zero n p d) := by
  refine ⟨by omega, by omega, zero_at_gap n p d, ?_⟩
  intro t ht ht'
  exact zero_positive_after n p z t d hzp hz ht (by omega)

theorem late_rightmost (n p z : Nat) (d : D)
    (hn : 2 ≤ n) (hp : n ≤ p) (hmax : p ≤ 2*n-2)
    (hzp : z ≤ p) (hz : RightmostZero n z d) :
    RightmostZero (n+1) z (late n p d) := by
  refine ⟨hz.1, by have := hz.2.1; omega, ?_, ?_⟩
  · simp [late, hzp, hz.2.2.1]
  · intro t ht ht'
    unfold late
    split
    · rename_i h; exact hz.2.2.2 t ht (by omega)
    · rename_i h
      split
      · omega
      · split <;> omega

theorem late_single_marker (n p c t : Nat) (d : D)
    (hn : 2 ≤ n) (hc : c ≤ n) (hp : n ≤ p) (hmax : p ≤ 2*n-2)
    (hclean : CleanLower n c d) (ht : n+1 ≤ t) (ht' : t ≤ 2*n) :
    late n p d t = t-n ↔ t = p+1 ∨ t = p+2 := by
  unfold late
  split
  · rename_i h
    have hl := hclean t (by omega) (by omega)
    omega
  · rename_i h
    split
    · rename_i h1; simp [h1]
    · rename_i h1
      split
      · rename_i h2; simp [h2]
      · rename_i h2
        have hl := hclean (t-2) (by omega) (by omega)
        omega

theorem late_pair_marker (n p c t : Nat) (d : D)
    (hn : 2 ≤ n) (hc : c ≤ n) (hp : n ≤ p) (hmax : p ≤ 2*n-2)
    (hclean : CleanLower n c d) (ht : n+1 ≤ t) (ht' : t+1 ≤ 2*n) :
    Marker n (late n p d) t ↔ t = p+1 := by
  unfold Marker
  rw [late_single_marker n p c t d hn hc hp hmax hclean ht (by omega),
      late_single_marker n p c (t+1) d hn hc hp hmax hclean (by omega) ht']
  omega

theorem zero_zero_gap_unique (n p q z y : Nat) (d f : D)
    (hn : 2 ≤ n) (hzp : z ≤ p) (hyq : y ≤ q)
    (hp : p ≤ n-1) (hq : q ≤ n-1)
    (hd : RightmostZero n z d) (hf : RightmostZero n y f)
    (ha : Agree n (zero n p d) (zero n q f)) : p=q := by
  rcases Nat.lt_trichotomy p q with h | h | h
  · have hpos := zero_positive_after n p z (q+1) d hzp hd (by omega) (by omega)
    have he := ha (q+1) (by omega) (by omega)
    rw [zero_at_gap] at he
    omega
  · exact h
  · have hpos := zero_positive_after n q y (p+1) f hyq hf (by omega) (by omega)
    have he := ha (p+1) (by omega) (by omega)
    rw [zero_at_gap] at he
    omega

theorem late_zero_disjoint (n p q c k : Nat) (d f : D)
    (hn : 2 ≤ n) (hc : c ≤ n) (hp : n ≤ p) (hpm : p ≤ 2*n-2)
    (hk : k ≤ n-1) (hq : q ≤ n-1)
    (hd : CleanLower n c d) (hf : CleanLower n k f) :
    ¬ Agree n (late n p d) (zero n q f) := by
  intro ha
  have h := (late_pair_marker n p c (p+1) d hn hc hp hpm hd (by omega) (by omega)).2 rfl
  have h1 := ha (p+1) (by omega) (by omega)
  have h2 := ha (p+2) (by omega) (by omega)
  have hh : Marker n (zero n q f) (p+1) := by
    unfold Marker at h ⊢
    exact ⟨h1.symm.trans h.1, h2.symm.trans h.2⟩
  exact zero_no_marker n q k (p+1) f hn hk hq hf (by omega) (by omega) hh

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

-- Factorized weights: 1/s <= 1/sqrt(s*q), for 1<=q<=s.
-- This is the squared and cleared-denominator version.
theorem factor_bound (s q : Nat) (h : q ≤ s) : s*q ≤ s*s := by
  exact Nat.mul_le_mul_left s h

#print axioms zero_no_marker
#print axioms zero_at_gap
#print axioms zero_positive_after
#print axioms zero_rightmost
#print axioms late_rightmost
#print axioms late_single_marker
#print axioms late_pair_marker
#print axioms zero_zero_gap_unique
#print axioms late_zero_disjoint
#print axioms undo_late
#print axioms undo_zero
#print axioms factor_bound
end MonotoneZero51
