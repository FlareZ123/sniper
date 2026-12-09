import Std

/-! Core deletion-fiber certificate for CCEG Conjecture 8.7.
    A word is represented by its values on indices 0,...,n-1.
    Removing a globally singleton rank a contracts every rank > a by one.
    The counting bijections are established separately in the review. -/
namespace CayleyDeletionFiber

def compact (a x : Nat) : Nat := if a < x then x - 1 else x

def deleted (w : Nat → Nat) (i t : Nat) : Nat :=
  compact (w i) (w (if t < i then t else t + 1))

def SingletonAt (w : Nat → Nat) (n i : Nat) : Prop :=
  ∀ j, j < n → w j = w i → j = i

def SameDeletion (w : Nat → Nat) (n i j : Nat) : Prop :=
  ∀ t, t + 1 < n → deleted w i t = deleted w j t

private theorem upStep {a b x y : Nat}
    (hax : a ≤ x) (hxb : x < b) (hya : y ≠ a)
    (h : compact b x = compact a y) : y = x + 1 := by
  unfold compact at h
  rw [ite_eq_right (by omega : ¬ b < x)] at h
  split at h <;> omega

private theorem downStep {a b x y : Nat}
    (hbx : b < x) (hxa : x ≤ a)
    (h : compact b x = compact a y) : y + 1 = x := by
  unfold compact at h
  rw [ite_eq_left hbx] at h
  split at h <;> omega

/-- The deletion equality gives a local recurrence throughout the gap. -/
private theorem recurrence {w : Nat → Nat} {n i j t : Nat}
    (ht : i ≤ t) (htj : t < j) (hjn : j < n)
    (h : SameDeletion w n i j) :
    compact (w j) (w t) = compact (w i) (w (t+1)) := by
  have h' := h t (by omega)
  unfold deleted at h'
  rw [ite_eq_right (by omega : ¬ t < i), ite_eq_left htj] at h'
  exact h'.symm

/-- Equal singleton deletions with ascending endpoint ranks force an ascending
    consecutive segment, including the terminal value. -/
theorem ascending {w : Nat → Nat} {n i j : Nat}
    (hij : i < j) (hjn : j < n)
    (hi : SingletonAt w n i) (hj : SingletonAt w n j)
    (hab : w i < w j) (h : SameDeletion w n i j) :
    ∀ d, d ≤ j-i → w (i+d) = w i+d ∧ w (i+d) ≤ w j := by
  intro d
  induction d with
  | zero =>
    intro _
    simp
    omega
  | succ d ih =>
    intro hd
    have ih' := ih (by omega : d ≤ j-i)
    have htj : i+d < j := by omega
    have hne : w (i+d) ≠ w j := by
      intro he
      have hh := hj (i+d) (by omega) he
      omega
    have hya : w (i+d+1) ≠ w i := by
      intro he
      have hh := hi (i+d+1) (by omega) he
      omega
    have hs := upStep (by omega : w i ≤ w (i+d))
      (by omega : w (i+d) < w j) hya
      (recurrence (w := w) (i := i) (j := j) (t := i+d)
        (by omega) htj hjn h)
    change w (i+d+1) = w i+d+1 ∧ w (i+d+1) ≤ w j
    constructor <;> omega

/-- The descending case is symmetric but checked directly on natural ranks. -/
theorem descending {w : Nat → Nat} {n i j : Nat}
    (hij : i < j) (hjn : j < n)
    (hj : SingletonAt w n j)
    (hba : w j < w i) (h : SameDeletion w n i j) :
    ∀ d, d ≤ j-i → w (i+d)+d = w i ∧ w j ≤ w (i+d) := by
  intro d
  induction d with
  | zero =>
    intro _
    simp
    omega
  | succ d ih =>
    intro hd
    have ih' := ih (by omega : d ≤ j-i)
    have htj : i+d < j := by omega
    have hne : w (i+d) ≠ w j := by
      intro he
      have hh := hj (i+d) (by omega) he
      omega
    have hs := downStep (by omega : w j < w (i+d))
      (by omega : w (i+d) ≤ w i)
      (recurrence (w := w) (i := i) (j := j) (t := i+d)
        (by omega) htj hjn h)
    change w (i+d+1)+d+1 = w i ∧ w j ≤ w (i+d+1)
    constructor <;> omega

private theorem outside {w : Nat → Nat} {n i j t : Nat}
    (hij : i < j) (hjn : j < n) (htn : t < n)
    (hout : t < i ∨ j < t) (h : SameDeletion w n i j) :
    compact (w i) (w t) = compact (w j) (w t) := by
  rcases hout with ht | ht
  · have h' := h t (by omega)
    unfold deleted at h'
    rw [ite_eq_left ht, ite_eq_left (by omega : t < j)] at h'
    exact h'
  · have h' := h (t-1) (by omega)
    unfold deleted at h'
    rw [ite_eq_right (by omega : ¬ t-1 < i), ite_eq_right (by omega : ¬ t-1 < j)] at h'
    have he : t-1+1 = t := by omega
    simpa only [he] using h'

/-- Every intermediate rank really is singleton globally, not just in the gap. -/
theorem singleton_interval_up {w : Nat → Nat} {n i j k : Nat}
    (hij : i < j) (hjn : j < n)
    (hi : SingletonAt w n i) (hj : SingletonAt w n j)
    (hab : w i < w j) (h : SameDeletion w n i j)
    (hik : i ≤ k) (hkj : k ≤ j) : SingletonAt w n k := by
  intro t htn he
  by_cases hki : k = i
  · subst k
    exact hi t htn he
  by_cases hkj' : k = j
  · subst k
    exact hj t htn he
  have hseq := ascending hij hjn hi hj hab h
  have hke := (hseq (k-i) (by omega)).1
  have hje := (hseq (j-i) (by omega)).1
  have hki' : i+(k-i)=k := by omega
  have hji' : i+(j-i)=j := by omega
  rw [hki'] at hke
  rw [hji'] at hje
  by_cases ht : i ≤ t ∧ t ≤ j
  · have hte := (hseq (t-i) (by omega)).1
    have hti' : i+(t-i)=t := by omega
    rw [hti'] at hte
    omega
  · have hc := outside hij hjn htn (by omega) h
    unfold compact at hc
    rw [ite_eq_left (by omega : w i < w t), ite_eq_right (by omega : ¬ w j < w t)] at hc
    omega

/-- Descending singleton interval. -/
theorem singleton_interval_down {w : Nat → Nat} {n i j k : Nat}
    (hij : i < j) (hjn : j < n)
    (hi : SingletonAt w n i) (hj : SingletonAt w n j)
    (hba : w j < w i) (h : SameDeletion w n i j)
    (hik : i ≤ k) (hkj : k ≤ j) : SingletonAt w n k := by
  intro t htn he
  by_cases hki : k = i
  · subst k
    exact hi t htn he
  by_cases hkj' : k = j
  · subst k
    exact hj t htn he
  have hseq := descending hij hjn hj hba h
  have hke := (hseq (k-i) (by omega)).1
  have hje := (hseq (j-i) (by omega)).1
  have hki' : i+(k-i)=k := by omega
  have hji' : i+(j-i)=j := by omega
  rw [hki'] at hke
  rw [hji'] at hje
  by_cases ht : i ≤ t ∧ t ≤ j
  · have hte := (hseq (t-i) (by omega)).1
    have hti' : i+(t-i)=t := by omega
    rw [hti'] at hte
    omega
  · have hc := outside hij hjn htn (by omega) h
    unfold compact at hc
    rw [ite_eq_right (by omega : ¬ w i < w t), ite_eq_left (by omega : w j < w t)] at hc
    omega

private theorem compact_adjacent {a x : Nat} (hx : x ≠ a+1) :
    compact a x = compact (a+1) x := by
  unfold compact
  split <;> split <;> omega

/-- Adjacent singleton positions whose ranks differ by one have equal
    standardized deletions. -/
theorem adjacent_up {w : Nat → Nat} {n k : Nat}
    (_hkn : k+1 < n) (hnext : SingletonAt w n (k+1))
    (hr : w (k+1)=w k+1) : SameDeletion w n k (k+1) := by
  intro t htn
  unfold deleted
  by_cases ht : t < k
  · rw [ite_eq_left ht, ite_eq_left (by omega : t < k+1), hr]
    apply compact_adjacent
    intro he
    have hh := hnext t (by omega) (by omega)
    omega
  by_cases he : t = k
  · subst t
    rw [ite_eq_right (by omega : ¬ k < k), ite_eq_left (by omega : k < k+1)]
    unfold compact
    rw [hr, ite_eq_left (by omega : w k < w k+1), ite_eq_right (by omega : ¬ w k+1 < w k)]
    omega
  · rw [ite_eq_right ht, ite_eq_right (by omega : ¬ t < k+1), hr]
    apply compact_adjacent
    intro hh
    have hh' := hnext (t+1) (by omega) (by omega)
    omega

/-- Descending version. -/
theorem adjacent_down {w : Nat → Nat} {n k : Nat}
    (_hkn : k+1 < n) (hcur : SingletonAt w n k)
    (hr : w k=w (k+1)+1) : SameDeletion w n k (k+1) := by
  intro t htn
  unfold deleted
  by_cases ht : t < k
  · rw [ite_eq_left ht, ite_eq_left (by omega : t < k+1), hr]
    symm
    apply compact_adjacent
    intro he
    have hh := hcur t (by omega) (by omega)
    omega
  by_cases he : t = k
  · subst t
    rw [ite_eq_right (by omega : ¬ k < k), ite_eq_left (by omega : k < k+1)]
    unfold compact
    rw [hr, ite_eq_right (by omega : ¬ w (k+1)+1 < w (k+1)), ite_eq_left (by omega : w (k+1) < w (k+1)+1)]
    omega
  · rw [ite_eq_right ht, ite_eq_right (by omega : ¬ t < k+1), hr]
    symm
    apply compact_adjacent
    intro hh
    have hh' := hcur (t+1) (by omega) (by omega)
    omega

/-- Main interval lemma, with singleton property and deletion equality at every
    index between two eligible singleton deletion positions. -/
theorem fiber_interval {w : Nat → Nat} {n i j k : Nat}
    (hij : i < j) (hjn : j < n)
    (hi : SingletonAt w n i) (hj : SingletonAt w n j)
    (h : SameDeletion w n i j) (hik : i ≤ k) (hkj : k ≤ j) :
    SingletonAt w n k ∧ SameDeletion w n i k := by
  have hne : w i ≠ w j := by
    intro he
    have hh := hj i (by omega) he
    omega
  by_cases hab : w i < w j
  · constructor
    · exact singleton_interval_up hij hjn hi hj hab h hik hkj
    have hseq := ascending hij hjn hi hj hab h
    have hall : ∀ d, d ≤ j-i → SameDeletion w n i (i+d) := by
      intro d
      induction d with
      | zero =>
        intro _ t _
        simp
      | succ d ih =>
        intro hd t htn
        have hs := singleton_interval_up (w:=w) (k:=i+d+1)
          hij hjn hi hj hab h (by omega) (by omega)
        have e1 := (hseq d (by omega)).1
        have e2 := (hseq (d+1) (by omega)).1
        change w (i+d+1)=w i+d+1 at e2
        have he : w (i+d+1)=w (i+d)+1 := by omega
        have hstep := adjacent_up (w:=w) (n:=n) (k:=i+d)
          (by omega) hs he
        exact (ih (by omega) t htn).trans (hstep t htn)
    have hki : i+(k-i)=k := by omega
    simpa only [hki] using hall (k-i) (by omega)
  · have hba : w j < w i := by omega
    constructor
    · exact singleton_interval_down hij hjn hi hj hba h hik hkj
    have hseq := descending hij hjn hj hba h
    have hall : ∀ d, d ≤ j-i → SameDeletion w n i (i+d) := by
      intro d
      induction d with
      | zero =>
        intro _ t _
        simp
      | succ d ih =>
        intro hd t htn
        have hs := singleton_interval_down (w:=w) (k:=i+d)
          hij hjn hi hj hba h (by omega) (by omega)
        have e1 := (hseq d (by omega)).1
        have e2 := (hseq (d+1) (by omega)).1
        change w (i+d+1)+d+1=w i at e2
        have he : w (i+d)=w (i+d+1)+1 := by omega
        have hstep := adjacent_down (w:=w) (n:=n) (k:=i+d)
          (by omega) hs he
        exact (ih (by omega) t htn).trans (hstep t htn)
    have hki : i+(k-i)=k := by omega
    simpa only [hki] using hall (k-i) (by omega)

/-- Disjoint recovery intervals for the alphabet maximum and singleton count. -/
theorem recover {m k l s t : Nat}
    (hk : 0 < k) (hl : 0 < l) (hs : s ≤ m) (ht : t ≤ m)
    (he : (m+1)*k-s=(m+1)*l-t) : k=l ∧ s=t := by
  have hks : s ≤ (m+1)*k := by
    have h := Nat.mul_le_mul_left (m+1) (show 1 ≤ k by omega)
    simp at h
    omega
  have hlt : t ≤ (m+1)*l := by
    have h := Nat.mul_le_mul_left (m+1) (show 1 ≤ l by omega)
    simp at h
    omega
  by_cases hkl : k=l
  · subst l
    exact ⟨rfl, by omega⟩
  · rcases Nat.lt_or_gt_of_ne hkl with h | h
    · have hmul := Nat.mul_le_mul_left (m+1) (show k+1 ≤ l by omega)
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega
    · have hmul := Nat.mul_le_mul_left (m+1) (show l+1 ≤ k by omega)
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega

#print axioms fiber_interval
#print axioms recover

end CayleyDeletionFiber
