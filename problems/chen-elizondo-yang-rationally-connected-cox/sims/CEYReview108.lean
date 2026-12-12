import Std

namespace CEYReview108

def mulSum (M : Fin n → Fin n → Int) (d : Fin n → Nat) (i : Fin n) : Int :=
  ((List.finRange n).map fun j => M i j * (d j : Int)).sum

def Feasible (M : Fin n → Fin n → Int) (x d : Fin n → Nat) : Prop :=
  ∀ i, 0 ≤ (x i : Int) + mulSum M d i

def LEVec (a b : Fin n → Nat) : Prop := ∀ i, a i ≤ b i

def dec (d : Fin n → Nat) (i : Fin n) : Fin n → Nat :=
  fun j => if j = i then d j - 1 else d j

def mass (d : Fin n → Nat) : Nat := ((List.finRange n).map d).sum

private theorem sum_mono_int (l : List α) (f g : α → Int)
    (h : ∀ a ∈ l, f a ≤ g a) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    omega

private theorem sum_mono_nat (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    omega

private theorem sum_lt_nat (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a ≤ g a) (a : α) (ha : a ∈ l) (hlt : f a < g a) :
    (l.map f).sum < (l.map g).sum := by
  induction l with
  | nil => simp at ha
  | cons b t ih =>
    simp only [List.map_cons, List.sum_cons]
    have hb := h b (by simp)
    have ht : ∀ c ∈ t, f c ≤ g c := fun c hc => h c (by simp [hc])
    rcases List.mem_cons.mp ha with hab | hat
    · subst b
      have hm := sum_mono_nat t f g ht
      omega
    · have hlt' := ih ht hat
      omega

/-- If the cap has a negative row, any feasible subvector must be strictly
smaller in that row. This is the reverse of integral fixed-component unloading. -/
theorem strict_at_violation (M : Fin n → Fin n → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j) (x d e : Fin n → Nat)
    (hle : LEVec e d) (he : Feasible M x e) (i : Fin n)
    (hbad : (x i : Int) + mulSum M d i < 0) : e i < d i := by
  by_cases hn : e i < d i
  · exact hn
  · have hEq : e i = d i := Nat.le_antisymm (hle i) (by omega)
    have hsum : mulSum M e i ≤ mulSum M d i := by
      apply sum_mono_int
      intro j hj
      by_cases hji : j = i
      · subst j
        simp [hEq]
      · exact Int.mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr (hle j)) (hoff i j (Ne.symm hji))
    have hnon := he i
    omega

/-- Every feasible vector below a cap remains below the decremented cap
when the cap has a negative row. -/
theorem decrement_preserves (M : Fin n → Fin n → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j) (x d e : Fin n → Nat)
    (hle : LEVec e d) (he : Feasible M x e) (i : Fin n)
    (hbad : (x i : Int) + mulSum M d i < 0) : LEVec e (dec d i) := by
  intro j
  by_cases hj : j = i
  · subst j
    have hlt := strict_at_violation M hoff x d e hle he i hbad
    simp [dec]
    omega
  · simpa [dec, hj] using hle j

private theorem zero_feasible (M : Fin n → Fin n → Int) (x : Fin n → Nat) :
    Feasible M x (fun _ => 0) := by
  intro i
  have hzero : ∀ l : List (Fin n), (l.map (fun _ => (0 : Int))).sum = 0 := by
    intro l
    induction l with
    | nil => rfl
    | cons a t ih => simp [ih]
  simp [mulSum, hzero]

private theorem dec_le (d : Fin n → Nat) (i : Fin n) : LEVec (dec d i) d := by
  intro j
  by_cases hj : j = i <;> simp [dec, hj]

private theorem dec_mass (d : Fin n → Nat) (i : Fin n) (hp : 0 < d i) :
    mass (dec d i) < mass d := by
  unfold mass
  apply sum_lt_nat (List.finRange n) (dec d i) d (fun j _ => dec_le d i j) i
  · simp
  · simp [dec]
    omega

/-- Independent constructive maximum witness theorem. Each negative-row
peeling step decreases mass. The returned vector is the unique greatest
feasible subvector of the cap. -/
theorem greatest_subvector (M : Fin n → Fin n → Int)
    (hoff : ∀ i j, i ≠ j → 0 ≤ M i j) (x y : Fin n → Nat) :
    ∃ d : Fin n → Nat, LEVec d y ∧ Feasible M x d ∧
      ∀ e : Fin n → Nat, LEVec e y → Feasible M x e → LEVec e d := by
  classical
  suffices h : ∀ k : Nat, ∀ y : Fin n → Nat, mass y = k →
      ∃ d : Fin n → Nat, LEVec d y ∧ Feasible M x d ∧
        ∀ e : Fin n → Nat, LEVec e y → Feasible M x e → LEVec e d by
    exact h (mass y) y rfl
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro y hy
    by_cases hf : Feasible M x y
    · exact ⟨y, fun _ => Nat.le_refl _, hf, fun _ h _ => h⟩
    · have hn : ∃ i : Fin n, (x i : Int) + mulSum M y i < 0 := by
        by_cases h : ∃ i : Fin n, (x i : Int) + mulSum M y i < 0
        · exact h
        · exact False.elim (hf (fun i => Int.le_of_not_gt (fun hi => h ⟨i, hi⟩)))
      obtain ⟨i, hi⟩ := hn
      have hp := strict_at_violation M hoff x y (fun _ => 0)
        (fun _ => Nat.zero_le _) (zero_feasible M x) i hi
      have hm : mass (dec y i) < k := hy ▸ dec_mass y i hp
      obtain ⟨d, hd, hfd, hmax⟩ := ih (mass (dec y i)) hm (dec y i) rfl
      exact ⟨d, fun j => Nat.le_trans (hd j) (dec_le y i j), hfd,
        fun e he hfe => hmax e (decrement_preserves M hoff x y e he hfe i hi) hfe⟩

/-- In a greatest feasible vector, all possible nonzero witnesses are
absent exactly when the greatest vector is zero. -/
theorem no_nonzero_iff_zero (M : Fin n → Fin n → Int) (x y d : Fin n → Nat)
    (hd : LEVec d y) (hf : Feasible M x d)
    (hmax : ∀ e : Fin n → Nat, LEVec e y → Feasible M x e → LEVec e d) :
    (∀ e : Fin n → Nat, LEVec e y → Feasible M x e → ∀ i, e i = 0) ↔
    (∀ i, d i = 0) := by
  constructor
  · intro h
    exact h d hd hf
  · intro h e he hfe i
    have hh := hmax e he hfe i
    rw [h i] at hh
    omega

#print axioms strict_at_violation
#print axioms decrement_preserves
#print axioms greatest_subvector
#print axioms no_nonzero_iff_zero

end CEYReview108
