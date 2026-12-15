import Std

/-! Agent151: the universal ordered-batch cancellation underlying the
sibling/tuft and twin/tuft explicit bijections. Batches are stored newest-first
so the proof's append/delete-last is Lean cons/tail. No graph enumeration. -/
namespace OrderedBatch151

abbrev Vec (I : Type) := I → Nat

def total {I : Type} : List (Vec I) → Vec I
  | [] => fun _ => 0
  | v :: vs => fun i => v i + total vs i

def Nonzero {I : Type} (v : Vec I) : Prop := ∃ i, 0 < v i

def Valid {I : Type} (k : Vec I) (xs : List (Vec I)) : Prop :=
  (∀ v ∈ xs, Nonzero v) ∧ ∀ i, total xs i ≤ k i

def gap {I : Type} (k : Vec I) (xs : List (Vec I)) : Vec I :=
  fun i => k i - total xs i

noncomputable def toggle {I : Type} (k : Vec I) (xs : List (Vec I)) : List (Vec I) := by
  classical
  exact if total xs = k then xs.tail else gap k xs :: xs

theorem total_gap_cons {I : Type} (k : Vec I) (xs : List (Vec I))
    (h : ∀ i, total xs i ≤ k i) : total (gap k xs :: xs) = k := by
  funext i
  have hi := h i
  simp [total, gap]
  omega

theorem gap_nonzero {I : Type} (k : Vec I) (xs : List (Vec I))
    (h : ∀ i, total xs i ≤ k i) (hne : total xs ≠ k) : Nonzero (gap k xs) := by
  classical
  by_cases hn : Nonzero (gap k xs)
  · exact hn
  · exfalso
    apply hne
    funext i
    have hz : ¬ 0 < k i - total xs i := fun hi => hn ⟨i, hi⟩
    exact Nat.le_antisymm (h i) (by omega)

theorem valid_toggle {I : Type} (k : Vec I) (xs : List (Vec I))
    (h : Valid k xs) : Valid k (toggle k xs) := by
  classical
  unfold toggle
  split
  · rename_i heq
    cases xs with
    | nil => simpa [Valid] using h
    | cons v vs =>
      constructor
      · intro w hw
        apply h.1 w
        exact List.mem_cons_of_mem _ hw
      · intro i
        have hi := h.2 i
        simp [total] at hi
        simpa [List.tail] using (show total vs i ≤ k i by omega)
  · rename_i hne
    constructor
    · intro v hv
      simp only [List.mem_cons] at hv
      rcases hv with rfl | hv
      · exact gap_nonzero k xs h.2 hne
      · exact h.1 _ hv
    · intro i
      rw [total_gap_cons k xs h.2]
      exact Nat.le_refl _

theorem strict_tail {I : Type} (k : Vec I) (v : Vec I) (vs : List (Vec I))
    (h : Valid k (v :: vs)) (heq : total (v :: vs) = k) : total vs ≠ k := by
  obtain ⟨i, hi⟩ := h.1 v (by simp)
  intro hh
  have h1 := congrFun heq i
  have h2 := congrFun hh i
  simp [total] at h1
  omega

theorem gap_tail {I : Type} (k : Vec I) (v : Vec I) (vs : List (Vec I))
    (h : total (v :: vs) = k) : gap k vs = v := by
  funext i
  have hi := congrFun h i
  simp [total] at hi
  simp [gap]
  omega

theorem toggle_involutive {I : Type} (k : Vec I) (xs : List (Vec I))
    (h : Valid k xs) : toggle k (toggle k xs) = xs := by
  classical
  by_cases heq : total xs = k
  · cases xs with
    | nil => simp [toggle, heq]
    | cons v vs =>
      have ht : toggle k (v :: vs) = vs := by simp [toggle, heq]
      rw [ht]
      simp [toggle, strict_tail k v vs h heq, gap_tail k v vs heq]
  · have ht : toggle k xs = gap k xs :: xs := by simp [toggle, heq]
    rw [ht]
    simp [toggle, total_gap_cons k xs h.2]

theorem fixed_iff {I : Type} (k : Vec I) (xs : List (Vec I)) :
    toggle k xs = xs ↔ xs = [] ∧ k = (fun _ => 0) := by
  classical
  constructor
  · intro h
    by_cases heq : total xs = k
    · cases xs with
      | nil => exact ⟨rfl, heq.symm⟩
      | cons v vs =>
        have hl := congrArg List.length h
        simp [toggle, heq] at hl
    · have hl := congrArg List.length h
      simp [toggle, heq] at hl
  · rintro ⟨rfl, rfl⟩
    simp [toggle, total]

theorem parity_flip {I : Type} (k : Vec I) (xs : List (Vec I))
    (hn : toggle k xs ≠ xs) : (toggle k xs).length % 2 = 1 - xs.length % 2 := by
  classical
  by_cases heq : total xs = k
  · cases xs with
    | nil => exact False.elim (hn (by simp [toggle, heq]))
    | cons v vs => simp [toggle, heq]; omega
  · simp [toggle, heq]; omega

-- Pullback along a surjective reindexing covers all permutations of
-- vertices or twin classes. It makes the simultaneous toggle equivariant.
def pull {I J : Type} (f : J → I) (v : Vec I) : Vec J := fun j => v (f j)

theorem total_pull {I J : Type} (f : J → I) (xs : List (Vec I)) :
    total (xs.map (pull f)) = pull f (total xs) := by
  induction xs with
  | nil => rfl
  | cons v vs ih =>
    funext j
    simp [total, pull, ih]

theorem gap_pull {I J : Type} (f : J → I) (k : Vec I) (xs : List (Vec I)) :
    gap (pull f k) (xs.map (pull f)) = pull f (gap k xs) := by
  funext j
  simp [gap, total_pull, pull]

theorem pull_eq_iff {I J : Type} (f : J → I) (hf : ∀ i, ∃ j, f j = i)
    (v w : Vec I) : pull f v = pull f w ↔ v = w := by
  constructor
  · intro h
    funext i
    obtain ⟨j, rfl⟩ := hf i
    exact congrFun h j
  · rintro rfl
    rfl

theorem equivariant {I J : Type} (f : J → I) (hf : ∀ i, ∃ j, f j = i)
    (k : Vec I) (xs : List (Vec I)) :
    toggle (pull f k) (xs.map (pull f)) = (toggle k xs).map (pull f) := by
  classical
  have h : total (xs.map (pull f)) = pull f k ↔ total xs = k := by
    rw [total_pull, pull_eq_iff f hf]
  by_cases heq : total xs = k
  · have hm := h.mpr heq
    simp [toggle, heq, hm]
  · have hm : ¬ total (xs.map (pull f)) = pull f k := fun he => heq (h.mp he)
    simp [toggle, heq, hm, gap_pull]

-- Executable implementation of the branch condition for a finite set of
-- coordinates; the theorem shows that it realizes the abstract toggle.
def toggleFin {n : Nat} (k : Vec (Fin n)) (xs : List (Vec (Fin n))) :
    List (Vec (Fin n)) :=
  if (List.finRange n).all (fun i => total xs i == k i) then xs.tail
  else gap k xs :: xs

theorem toggleFin_eq {n : Nat} (k : Vec (Fin n)) (xs : List (Vec (Fin n))) :
    toggleFin k xs = toggle k xs := by
  classical
  have hh : (List.finRange n).all (fun i => total xs i == k i) = true ↔ total xs = k := by
    rw [List.all_eq_true]
    constructor
    · intro h
      funext i
      simpa using h i (List.mem_finRange i)
    · intro h i _
      simp [h]
  by_cases h : total xs = k
  · simp [toggleFin, toggle, h]
  · have hn : (List.finRange n).all (fun i => total xs i == k i) ≠ true :=
      fun ht => h (hh.mp ht)
    simp [toggleFin, toggle, h, hn]

-- The patch capacity k_v = floor(q_v/W) precisely characterizes admissible
-- token lists with nonnegative bare counts. Rebalancing after toggling
-- preserves each q_v, hence also the total weight and patch nonemptiness
-- when q_v is positive (or other-color token counts are positive).
def capacity {I : Type} (q : Vec I) (W : Nat) : Vec I := fun i => q i / W

def bare {I : Type} (q : Vec I) (W : Nat) (xs : List (Vec I)) : Vec I :=
  fun i => q i - W * total xs i

theorem admissible_capacity {I : Type} (q : Vec I) (W : Nat) (xs : List (Vec I))
    (hW : 0 < W) : (∀ i, total xs i ≤ capacity q W i) ↔
    (∀ i, W * total xs i ≤ q i) := by
  constructor
  · intro h i
    exact Nat.mul_comm W (total xs i) ▸ (Nat.le_div_iff_mul_le hW).mp (h i)
  · intro h i
    exact (Nat.le_div_iff_mul_le hW).mpr (Nat.mul_comm W (total xs i) ▸ h i)

theorem weight_rebalance {I : Type} (q : Vec I) (W : Nat) (xs : List (Vec I))
    (hW : 0 < W) (h : Valid (capacity q W) xs) :
    ∀ i, bare q W (toggle (capacity q W) xs) i +
      W * total (toggle (capacity q W) xs) i = q i := by
  intro i
  have ht := valid_toggle _ _ h
  have hi := (admissible_capacity q W _ hW).mp ht.2 i
  simp [bare]
  omega

theorem normal_iff {I : Type} (q : Vec I) (W : Nat) (xs : List (Vec I))
    (hW : 0 < W) : toggle (capacity q W) xs = xs ↔
      xs = [] ∧ ∀ i, q i < W := by
  rw [fixed_iff]
  constructor
  · rintro ⟨hl, hk⟩
    refine ⟨hl, ?_⟩
    intro i
    have h := congrFun hk i
    simp only [capacity] at h
    rcases Nat.div_eq_zero_iff.mp h with hz | hlt
    · omega
    · exact hlt
  · rintro ⟨hl, hq⟩
    refine ⟨hl, ?_⟩
    funext i
    exact Nat.div_eq_of_lt (hq i)

#print axioms toggleFin_eq
#print axioms admissible_capacity
#print axioms weight_rebalance
#print axioms normal_iff
#print axioms total_gap_cons
#print axioms valid_toggle
#print axioms toggle_involutive
#print axioms fixed_iff
#print axioms parity_flip
#print axioms equivariant

end OrderedBatch151
