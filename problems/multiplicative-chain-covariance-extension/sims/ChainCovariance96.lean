import Std

/-!
Finite signed-matrix positivity and divisibility-chain support bounds.
All ordered algebra uses arbitrary linearly ordered commutative rings.
No graph-decomposition or prime-factor-count oracle is assumed.
-/

namespace ChainCovariance96

set_option maxRecDepth 100000
set_option maxHeartbeats 0

variable {R : Type} [Lean.Grind.CommRing R]
attribute [local instance] Lean.Grind.Ring.intCast

def sumR {α : Type} : List α → (α → R) → R
  | [], _ => 0
  | i :: is, f => f i + sumR is f

def sumZ {α : Type} : List α → (α → Int) → Int
  | [], _ => 0
  | i :: is, f => f i + sumZ is f

theorem sumR_congr {α : Type} (is : List α) (f g : α → R)
    (h : ∀ i, f i = g i) : sumR is f = sumR is g := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [sumR, h i, ih]

theorem sumR_zero {α : Type} (is : List α) : sumR is (fun _ => (0 : R)) = 0 := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [sumR, ih]; grind

theorem sumR_add {α : Type} (is : List α) (f g : α → R) :
    sumR is (fun i => f i + g i) = sumR is f + sumR is g := by
  induction is with
  | nil => simp only [sumR]; grind
  | cons i is ih => simp only [sumR, ih]; grind

theorem sumR_mul {α : Type} (is : List α) (c : R) (f : α → R) :
    sumR is (fun i => c * f i) = c * sumR is f := by
  induction is with
  | nil => simp only [sumR]; grind
  | cons i is ih => simp only [sumR, ih]; grind

theorem sumR_mul_right {α : Type} (is : List α) (c : R) (f : α → R) :
    sumR is (fun i => f i * c) = sumR is f * c := by
  have h := sumR_mul is c f
  have hc : sumR is (fun i => f i * c) = sumR is (fun i => c * f i) := by
    apply sumR_congr
    intro i
    grind
  rw [hc, h]
  grind

theorem sumR_intCast {α : Type} (is : List α) (f : α → Int) :
    sumR is (fun i => (f i : R)) = (sumZ is f : R) := by
  induction is with
  | nil => simp only [sumR, sumZ, Lean.Grind.Ring.intCast_zero]
  | cons i is ih => simp only [sumR, sumZ, ih, Lean.Grind.Ring.intCast_add]

theorem sumR_swap {α β : Type} (is : List α) (js : List β) (f : α → β → R) :
    sumR is (fun i => sumR js (f i)) = sumR js (fun j => sumR is (fun i => f i j)) := by
  induction is with
  | nil => simp only [sumR, sumR_zero]
  | cons i is ih => simp only [sumR, sumR_add, ih]

def pairSum {n : Nat} (f : Fin n → Fin n → R) : R :=
  sumR (List.finRange n) (fun i => sumR (List.finRange n) (f i))

theorem pairSum_congr {n : Nat} (f g : Fin n → Fin n → R)
    (h : ∀ i j, f i j = g i j) : pairSum f = pairSum g := by
  apply sumR_congr
  intro i
  exact sumR_congr _ _ _ (h i)

theorem pairSum_add {n : Nat} (f g : Fin n → Fin n → R) :
    pairSum (fun i j => f i j + g i j) = pairSum f + pairSum g := by
  simp only [pairSum, sumR_add]

theorem pairSum_mul {n : Nat} (c : R) (f : Fin n → Fin n → R) :
    pairSum (fun i j => c * f i j) = c * pairSum f := by
  simp only [pairSum, sumR_mul]

theorem pairSum_swap {n : Nat} (f : Fin n → Fin n → R) :
    pairSum f = pairSum (fun i j => f j i) := sumR_swap _ _ f

def degree {n : Nat} (s : Fin n → Fin n → R) (i : Fin n) : R :=
  sumR (List.finRange n) (fun j => s i j * s i j)

def weightedSquares {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R) : R :=
  sumR (List.finRange n) (fun i => degree s i * (v i * v i))

def twiceForm {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R) : R :=
  2 * sumR (List.finRange n) (fun i => v i * v i) +
    pairSum (fun i j => s i j * v i * v j)

def edgeEnergy {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R) : R :=
  pairSum (fun i j =>
    (s i j * v i + s i j * s i j * v j) *
    (s i j * v i + s i j * s i j * v j))

def defectSum {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R) : R :=
  sumR (List.finRange n) (fun i => (2 - degree s i) * (v i * v i))

theorem left_square_sum {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R) :
    pairSum (fun i j => (s i j * s i j) * (v i * v i)) = weightedSquares s v := by
  apply sumR_congr
  intro i
  exact sumR_mul_right _ (v i * v i) _

theorem right_square_sum {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R)
    (hs : ∀ i j, s i j = s j i) :
    pairSum (fun i j => (s i j * s i j) * (v j * v j)) = weightedSquares s v := by
  rw [pairSum_swap]
  calc
    _ = pairSum (fun i j => (s i j * s i j) * (v i * v i)) := by
      apply pairSum_congr
      intro i j
      rw [hs j i]
    _ = _ := left_square_sum s v

theorem signed_cell_square (s x y : R) (h : s * s * s = s) :
    (s * x + s * s * y) * (s * x + s * s * y) =
      (s * s) * (x * x) + (s * s) * (y * y) + 2 * (s * x * y) := by
  have h₄ := congrArg (fun z : R => z * s) h
  grind

theorem edgeEnergy_identity {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R)
    (hs : ∀ i j, s i j = s j i) (hc : ∀ i j, s i j * s i j * s i j = s i j) :
    edgeEnergy s v = 2 * weightedSquares s v +
      2 * pairSum (fun i j => s i j * v i * v j) := by
  have he : edgeEnergy s v = pairSum (fun i j =>
      (s i j * s i j) * (v i * v i) +
      (s i j * s i j) * (v j * v j) + 2 * (s i j * v i * v j)) := by
    apply pairSum_congr
    intro i j
    exact signed_cell_square (s i j) (v i) (v j) (hc i j)
  rw [he, pairSum_add, pairSum_add, pairSum_mul,
    left_square_sum, right_square_sum s v hs]
  grind

theorem defect_balance {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R) :
    defectSum s v + weightedSquares s v =
      2 * sumR (List.finRange n) (fun i => v i * v i) := by
  unfold defectSum weightedSquares
  rw [← sumR_add, ← sumR_mul]
  apply sumR_congr
  intro i
  grind

theorem signed_matrix_sos {n : Nat} (s : Fin n → Fin n → R) (v : Fin n → R)
    (hs : ∀ i j, s i j = s j i) (hc : ∀ i j, s i j * s i j * s i j = s i j) :
    2 * twiceForm s v = edgeEnergy s v + 2 * defectSum s v := by
  have he := edgeEnergy_identity s v hs hc
  have hd := defect_balance s v
  unfold twiceForm
  grind

theorem finRange_nodup (n : Nat) : (List.finRange n).Nodup := by
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro i j hi hj he
  simp only [List.getElem_finRange] at he
  exact congrArg Fin.val he

theorem sumR_single {α : Type} [DecidableEq α] (is : List α) (hn : is.Nodup)
    (i : α) (a : R) : sumR is (fun j => if j = i then a else 0) =
      if i ∈ is then a else 0 := by
  induction is with
  | nil => simp [sumR]
  | cons j is ih =>
    obtain ⟨hj, ht⟩ := List.nodup_cons.mp hn
    have hi := ih ht
    by_cases hji : j = i
    · subst j
      simp [sumR, hi, hj] <;> grind
    · simp [sumR, hji, hi, Ne.symm hji] <;> grind

def quadratic {n : Nat} (C : Fin n → Fin n → R) (v : Fin n → R) : R :=
  pairSum (fun i j => v i * v j * C i j)

def PositiveSemidefinite {n : Nat} [LE R] (C : Fin n → Fin n → R) : Prop :=
  ∀ v, 0 ≤ quadratic C v

theorem diagonal_sum {n : Nat} (v : Fin n → R) :
    pairSum (fun i j => (if i = j then (2 : R) else 0) * v i * v j) =
      2 * sumR (List.finRange n) (fun i => v i * v i) := by
  unfold pairSum
  rw [← sumR_mul]
  apply sumR_congr
  intro i
  calc
    _ = sumR (List.finRange n) (fun j => if j = i then 2 * (v i * v i) else 0) := by
      apply sumR_congr
      intro j
      by_cases h : j = i
      · subst j; simp only [if_pos rfl]; grind
      · simp only [if_neg h, if_neg (Ne.symm h)]; grind
    _ = _ := by
      rw [sumR_single _ (finRange_nodup n)]
      simp only [List.mem_finRange, if_pos]

theorem quadratic_twiceForm {n : Nat} (C s : Fin n → Fin n → R)
    (hm : ∀ i j, 2 * C i j = (if i = j then (2 : R) else 0) + s i j)
    (v : Fin n → R) : 2 * quadratic C v = twiceForm s v := by
  unfold quadratic
  rw [← pairSum_mul]
  calc
    _ = pairSum (fun i j => (if i = j then (2 : R) else 0) * v i * v j +
          s i j * v i * v j) := by
      apply pairSum_congr
      intro i j
      have h := hm i j
      have hh := congrArg (fun z : R => z * v i * v j) h
      grind
    _ = _ := by rw [pairSum_add, diagonal_sum]; rfl

section Ordered

variable [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem square_nonnegative (x : R) : 0 ≤ x * x := by
  simpa only [Lean.Grind.Semiring.pow_two] using
    (Lean.Grind.OrderedRing.sq_nonneg (a := x))

theorem sumR_nonnegative {α : Type} (is : List α) (f : α → R)
    (h : ∀ i, i ∈ is → 0 ≤ f i) : 0 ≤ sumR is f := by
  induction is with
  | nil => simp only [sumR]; grind
  | cons i is ih =>
    have hh := h i (by simp)
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    simp only [sumR]
    grind

theorem pairSum_nonnegative {n : Nat} (f : Fin n → Fin n → R)
    (h : ∀ i j, 0 ≤ f i j) : 0 ≤ pairSum f := by
  apply sumR_nonnegative
  intro i _
  apply sumR_nonnegative
  intro j _
  exact h i j

theorem signed_matrix_nonnegative {n : Nat} (s : Fin n → Fin n → R)
    (hs : ∀ i j, s i j = s j i) (hc : ∀ i j, s i j * s i j * s i j = s i j)
    (hd : ∀ i, degree s i ≤ 2) (v : Fin n → R) : 0 ≤ twiceForm s v := by
  have he := signed_matrix_sos s v hs hc
  have hE : 0 ≤ edgeEnergy s v := by
    apply pairSum_nonnegative
    intro i j
    exact square_nonnegative _
  have hD : 0 ≤ defectSum s v := by
    apply sumR_nonnegative
    intro i _
    have hi := hd i
    have hcoef : 0 ≤ 2 - degree s i := by grind
    exact Lean.Grind.OrderedRing.mul_nonneg hcoef (square_nonnegative (v i))
  grind

theorem degree_two_matrix_psd {n : Nat} (C s : Fin n → Fin n → R)
    (hs : ∀ i j, s i j = s j i) (hc : ∀ i j, s i j * s i j * s i j = s i j)
    (hd : ∀ i, degree s i ≤ 2)
    (hm : ∀ i j, 2 * C i j = (if i = j then (2 : R) else 0) + s i j) :
    PositiveSemidefinite C := by
  intro v
  have hq := quadratic_twiceForm C s hm v
  have hp := signed_matrix_nonnegative s hs hc hd v
  grind

end Ordered

/-! Divisibility arithmetic: the support antichain forces degree at most two. -/

def DivisibilityAntichain (S : Nat → Prop) : Prop :=
  ∀ a b, S a → S b → a ∣ b → a = b

def SupportedPair (S : Nat → Prop) (a b : Nat) : Prop :=
  a ≠ b ∧ ((a ∣ b ∧ S (b / a)) ∨ (b ∣ a ∧ S (a / b)))

theorem upper_unique (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (n a b : Nat) (hn : 0 < n) (ha : n ∣ a) (hb : n ∣ b)
    (hSa : S (a / n)) (hSb : S (b / n)) (hab : a ∣ b ∨ b ∣ a) : a = b := by
  have he : a / n = b / n := by
    rcases hab with hab | hba
    · have hd : a / n ∣ b / n := Nat.dvd_of_mul_dvd_mul_left hn (by
        simpa only [Nat.mul_div_cancel' ha, Nat.mul_div_cancel' hb] using hab)
      exact hS _ _ hSa hSb hd
    · have hd : b / n ∣ a / n := Nat.dvd_of_mul_dvd_mul_left hn (by
        simpa only [Nat.mul_div_cancel' hb, Nat.mul_div_cancel' ha] using hba)
      exact (hS _ _ hSb hSa hd).symm
  calc
    a = n * (a / n) := (Nat.mul_div_cancel' ha).symm
    _ = n * (b / n) := by rw [he]
    _ = b := Nat.mul_div_cancel' hb

theorem quotient_reverse_dvd (n a b : Nat) (hn : 0 < n)
    (ha : a ∣ n) (hb : b ∣ n) (hab : a ∣ b) : n / b ∣ n / a := by
  obtain ⟨k, hk⟩ := hab
  refine ⟨k, ?_⟩
  apply Nat.eq_of_mul_eq_mul_left (Nat.pos_of_dvd_of_pos ha hn)
  calc
    a * (n / a) = n := Nat.mul_div_cancel' ha
    _ = b * (n / b) := (Nat.mul_div_cancel' hb).symm
    _ = (a * k) * (n / b) := by rw [hk]
    _ = a * (n / b * k) := by grind

theorem lower_unique (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (n a b : Nat) (hn : 0 < n) (ha : a ∣ n) (hb : b ∣ n)
    (hSa : S (n / a)) (hSb : S (n / b)) (hab : a ∣ b ∨ b ∣ a) : a = b := by
  have he : n / a = n / b := by
    rcases hab with hab | hba
    · exact (hS _ _ hSb hSa (quotient_reverse_dvd n a b hn ha hb hab)).symm
    · exact hS _ _ hSa hSb (quotient_reverse_dvd n b a hn hb ha hba)
  have hr : 0 < n / a := by
    apply Nat.pos_of_ne_zero
    intro hz
    have heq := Nat.mul_div_cancel' ha
    rw [hz, Nat.mul_zero] at heq
    omega
  apply Nat.eq_of_mul_eq_mul_left hr
  calc
    (n / a) * a = n := Nat.div_mul_cancel ha
    _ = (n / b) * b := (Nat.div_mul_cancel hb).symm
    _ = (n / a) * b := by rw [he]

theorem no_three_neighbors (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (n a b c : Nat) (hn : 0 < n)
    (hab : a ∣ b ∨ b ∣ a) (hac : a ∣ c ∨ c ∣ a) (hbc : b ∣ c ∨ c ∣ b)
    (ha : SupportedPair S n a) (hb : SupportedPair S n b)
    (hc : SupportedPair S n c) : a = b ∨ a = c ∨ b = c := by
  rcases ha with ⟨_, ha | ha⟩ <;>
    rcases hb with ⟨_, hb | hb⟩ <;>
    rcases hc with ⟨_, hc | hc⟩
  all_goals first
    | exact Or.inl (upper_unique S hS n a b hn ha.1 hb.1 ha.2 hb.2 hab)
    | exact Or.inr (Or.inl (upper_unique S hS n a c hn ha.1 hc.1 ha.2 hc.2 hac))
    | exact Or.inr (Or.inr (upper_unique S hS n b c hn hb.1 hc.1 hb.2 hc.2 hbc))
    | exact Or.inl (lower_unique S hS n a b hn ha.1 hb.1 ha.2 hb.2 hab)
    | exact Or.inr (Or.inl (lower_unique S hS n a c hn ha.1 hc.1 ha.2 hc.2 hac))
    | exact Or.inr (Or.inr (lower_unique S hS n b c hn hb.1 hc.1 hb.2 hc.2 hbc))

theorem nodup_length_le_two {α : Type} (xs : List α) (hn : xs.Nodup)
    (h : ∀ a, a ∈ xs → ∀ b, b ∈ xs → ∀ c, c ∈ xs → a = b ∨ a = c ∨ b = c) :
    xs.length ≤ 2 := by
  cases xs with
  | nil => simp
  | cons a xs =>
    cases xs with
    | nil => simp
    | cons b xs =>
      cases xs with
      | nil => simp
      | cons c xs =>
        obtain ⟨ha, hn'⟩ := List.nodup_cons.mp hn
        obtain ⟨hb, _⟩ := List.nodup_cons.mp hn'
        have hab : a ≠ b := by intro he; subst a; exact ha (by simp)
        have hac : a ≠ c := by intro he; subst a; exact ha (by simp)
        have hbc : b ≠ c := by intro he; subst b; exact hb (by simp)
        rcases h a (by simp) b (by simp) c (by simp) with he | he | he
        · exact False.elim (hab he)
        · exact False.elim (hac he)
        · exact False.elim (hbc he)

theorem finite_count_le_two {n : Nat} (p : Fin n → Bool)
    (h : ∀ i j k, p i = true → p j = true → p k = true → i = j ∨ i = k ∨ j = k) :
    ((List.finRange n).filter p).length ≤ 2 := by
  apply nodup_length_le_two
  · exact List.Nodup.sublist List.filter_sublist (finRange_nodup n)
  · intro i hi j hj k hk
    exact h i j k (List.mem_filter.mp hi).2 (List.mem_filter.mp hj).2 (List.mem_filter.mp hk).2

theorem twoSupport_antichain : DivisibilityAntichain (fun q => q = 4 ∨ q = 6) := by
  intro a b ha hb hd
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    simp_all [Nat.dvd_iff_mod_eq_zero]

theorem threeSupport_antichain : DivisibilityAntichain (fun q => q = 4 ∨ q = 6 ∨ q = 9) := by
  intro a b ha hb hd
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    simp_all [Nat.dvd_iff_mod_eq_zero]

def doubledTable {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (i j : Fin n) : Int :=
  if indices i ∣ indices j then profile (indices j / indices i)
  else if indices j ∣ indices i then profile (indices i / indices j)
  else 0

def signedTable {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (i j : Fin n) : Int :=
  if i = j then 0 else doubledTable indices profile i j

def MatchesDivisibility {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (C : Fin n → Fin n → R) : Prop :=
  ∀ i j, indices i ∣ indices j →
    2 * C i j = (profile (indices j / indices i) : R)

theorem doubledTable_symmetric {n : Nat} (indices : Fin n → Nat)
    (profile : Nat → Int) (i j : Fin n) :
    doubledTable indices profile i j = doubledTable indices profile j i := by
  by_cases hij : indices i ∣ indices j
  · by_cases hji : indices j ∣ indices i
    · have he := Nat.dvd_antisymm hij hji
      simp only [doubledTable, if_pos hij, if_pos hji]
      rw [he]
    · simp only [doubledTable, if_pos hij, if_neg hji]
  · by_cases hji : indices j ∣ indices i
    · simp only [doubledTable, if_neg hij, if_pos hji]
    · simp only [doubledTable, if_neg hij, if_neg hji]

theorem signedTable_symmetric {n : Nat} (indices : Fin n → Nat)
    (profile : Nat → Int) (i j : Fin n) :
    signedTable indices profile i j = signedTable indices profile j i := by
  by_cases hij : i = j
  · subst j; rfl
  · simp only [signedTable, if_neg hij, if_neg (Ne.symm hij)]
    exact doubledTable_symmetric indices profile i j

theorem quotient_ne_one {n : Nat} (indices : Fin n → Nat)
    (hi : ∀ i j, indices i = indices j → i = j) (i j : Fin n)
    (hij : i ≠ j) (hd : indices i ∣ indices j) : indices j / indices i ≠ 1 := by
  intro he
  apply hij
  apply hi
  have h := Nat.mul_div_cancel' hd
  rw [he, Nat.mul_one] at h
  exact h

theorem signedTable_range {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (hi : ∀ i j, indices i = indices j → i = j)
    (hr : ∀ q, q ≠ 1 → profile q = 0 ∨ profile q = 1 ∨ profile q = -1)
    (i j : Fin n) : signedTable indices profile i j = 0 ∨
      signedTable indices profile i j = 1 ∨ signedTable indices profile i j = -1 := by
  by_cases hij : i = j
  · left
    simp only [signedTable, if_pos hij]
  · simp only [signedTable, if_neg hij]
    by_cases hd : indices i ∣ indices j
    · simp only [doubledTable, if_pos hd]
      exact hr _ (quotient_ne_one indices hi i j hij hd)
    · by_cases hd' : indices j ∣ indices i
      · simp only [doubledTable, if_neg hd, if_pos hd']
        exact hr _ (quotient_ne_one indices hi j i (Ne.symm hij) hd')
      · left
        simp only [doubledTable, if_neg hd, if_neg hd']

theorem signedTable_supported {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (S : Nat → Prop) (hi : ∀ i j, indices i = indices j → i = j)
    (hp : ∀ q, q ≠ 1 → profile q ≠ 0 → S q) (i j : Fin n)
    (hnz : signedTable indices profile i j ≠ 0) :
    SupportedPair S (indices i) (indices j) := by
  have hij : i ≠ j := by
    intro he
    subst j
    simp only [signedTable, if_pos rfl] at hnz
    exact hnz rfl
  have hn := hnz
  simp only [signedTable, if_neg hij] at hn
  refine ⟨fun h => hij (hi i j h), ?_⟩
  by_cases hd : indices i ∣ indices j
  · left
    refine ⟨hd, ?_⟩
    simp only [doubledTable, if_pos hd] at hn
    exact hp _ (quotient_ne_one indices hi i j hij hd) hn
  · by_cases hd' : indices j ∣ indices i
    · right
      refine ⟨hd', ?_⟩
      simp only [doubledTable, if_neg hd, if_pos hd'] at hn
      exact hp _ (quotient_ne_one indices hi j i (Ne.symm hij) hd') hn
    · simp only [doubledTable, if_neg hd, if_neg hd'] at hn
      exact False.elim (hn rfl)

theorem signed_neighbor_count {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (hpos : ∀ i, 0 < indices i) (hi : ∀ i j, indices i = indices j → i = j)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (hp : ∀ q, q ≠ 1 → profile q ≠ 0 → S q) (i : Fin n) :
    ((List.finRange n).filter (fun j => decide (signedTable indices profile i j ≠ 0))).length ≤ 2 := by
  apply finite_count_le_two
  intro j k l hj hk hl
  have hsj := signedTable_supported indices profile S hi hp i j (of_decide_eq_true hj)
  have hsk := signedTable_supported indices profile S hi hp i k (of_decide_eq_true hk)
  have hsl := signedTable_supported indices profile S hi hp i l (of_decide_eq_true hl)
  have hthree := no_three_neighbors S hS (indices i) (indices j) (indices k) (indices l)
    (hpos i) (hchain j k) (hchain j l) (hchain k l) hsj hsk hsl
  rcases hthree with he | he | he
  · exact Or.inl (hi j k he)
  · exact Or.inr (Or.inl (hi j l he))
  · exact Or.inr (Or.inr (hi k l he))

theorem sumZ_congr {α : Type} (is : List α) (f g : α → Int)
    (h : ∀ i, f i = g i) : sumZ is f = sumZ is g := by
  induction is with
  | nil => rfl
  | cons i is ih => simp only [sumZ, h i, ih]

theorem sumZ_indicator {α : Type} (is : List α) (p : α → Bool) :
    sumZ is (fun i => if p i then 1 else 0) = ((is.filter p).length : Int) := by
  induction is with
  | nil => simp [sumZ]
  | cons i is ih =>
    cases hp : p i <;> simp [sumZ, hp, ih] <;> omega

theorem sign_square_indicator (z : Int) (hz : z = 0 ∨ z = 1 ∨ z = -1) :
    z * z = if decide (z ≠ 0) then 1 else 0 := by
  rcases hz with rfl | rfl | rfl <;> decide

theorem degree_integer_bound {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (hpos : ∀ i, 0 < indices i) (hi : ∀ i j, indices i = indices j → i = j)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (hr : ∀ q, q ≠ 1 → profile q = 0 ∨ profile q = 1 ∨ profile q = -1)
    (hp : ∀ q, q ≠ 1 → profile q ≠ 0 → S q) (i : Fin n) :
    sumZ (List.finRange n) (fun j =>
      signedTable indices profile i j * signedTable indices profile i j) ≤ 2 := by
  have hc := signed_neighbor_count indices profile S hS hpos hi hchain hp i
  have he : sumZ (List.finRange n) (fun j =>
      signedTable indices profile i j * signedTable indices profile i j) =
      sumZ (List.finRange n) (fun j => if decide (signedTable indices profile i j ≠ 0) then 1 else 0) := by
    apply sumZ_congr
    intro j
    exact sign_square_indicator _ (signedTable_range indices profile hi hr i j)
  rw [he, sumZ_indicator]
  omega

theorem degree_intCast {n : Nat} (s : Fin n → Fin n → Int) (i : Fin n) :
    degree (fun a b => (s a b : R)) i =
      (sumZ (List.finRange n) (fun j => s i j * s i j) : R) := by
  simp only [degree, ← Lean.Grind.Ring.intCast_mul, sumR_intCast]

theorem signedTable_cube {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (hi : ∀ i j, indices i = indices j → i = j)
    (hr : ∀ q, q ≠ 1 → profile q = 0 ∨ profile q = 1 ∨ profile q = -1)
    (i j : Fin n) :
    (signedTable indices profile i j : R) * (signedTable indices profile i j : R) *
      (signedTable indices profile i j : R) = (signedTable indices profile i j : R) := by
  have hZ : signedTable indices profile i j * signedTable indices profile i j *
      signedTable indices profile i j = signedTable indices profile i j := by
    rcases signedTable_range indices profile hi hr i j with he | he | he <;>
      rw [he] <;> decide
  have hR := congrArg (fun z : Int => (z : R)) hZ
  simpa only [Lean.Grind.Ring.intCast_mul] using hR

theorem diagonal_plus_signedTable {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (hpos : ∀ i, 0 < indices i)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (hdiag : profile 1 = 2) (C : Fin n → Fin n → R)
    (hs : ∀ i j, C i j = C j i) (hm : MatchesDivisibility indices profile C)
    (i j : Fin n) :
    2 * C i j = (if i = j then (2 : R) else 0) + (signedTable indices profile i j : R) := by
  by_cases hij : i = j
  · subst j
    have h := hm i i (Nat.dvd_refl (indices i))
    rw [Nat.div_self (hpos i), hdiag] at h
    simp only [signedTable, if_pos rfl, Lean.Grind.Ring.intCast_zero]
    try simp only [Lean.Grind.Ring.intCast_ofNat] at h
    grind
  · simp only [signedTable, if_neg hij]
    by_cases hd : indices i ∣ indices j
    · have h := hm i j hd
      simp only [doubledTable, if_pos hd]
      grind
    · have hd' := (hchain i j).resolve_left hd
      have h := hm j i hd'
      rw [hs j i] at h
      simp only [doubledTable, if_neg hd, if_pos hd']
      grind

section ChainOrdered

variable [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem antichain_chain_psd {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (hpos : ∀ i, 0 < indices i) (hi : ∀ i j, indices i = indices j → i = j)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (hdiag : profile 1 = 2)
    (hr : ∀ q, q ≠ 1 → profile q = 0 ∨ profile q = 1 ∨ profile q = -1)
    (hp : ∀ q, q ≠ 1 → profile q ≠ 0 → S q)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices profile C) : PositiveSemidefinite C := by
  let s : Fin n → Fin n → R := fun i j => (signedTable indices profile i j : R)
  have hsym : ∀ i j, s i j = s j i := by
    intro i j
    exact congrArg (fun z : Int => (z : R)) (signedTable_symmetric indices profile i j)
  have hcube : ∀ i j, s i j * s i j * s i j = s i j :=
    signedTable_cube indices profile hi hr
  have hdegree : ∀ i, degree s i ≤ 2 := by
    intro i
    have hb := degree_integer_bound indices profile S hS hpos hi hchain hr hp i
    have hn : 0 ≤ (2 - sumZ (List.finRange n) (fun j =>
        signedTable indices profile i j * signedTable indices profile i j) : Int) := by omega
    have hcast := Lean.Grind.OrderedRing.nonneg_intCast_of_nonneg (R := R) _ hn
    simp only [Lean.Grind.Ring.intCast_sub, Lean.Grind.Ring.intCast_ofNat] at hcast
    change degree (fun a b => (signedTable indices profile a b : R)) i ≤ 2
    rw [degree_intCast]
    grind
  exact degree_two_matrix_psd C s hsym hcube hdegree
    (diagonal_plus_signedTable indices profile hpos hchain hdiag C hs hm)

def twoSupportProfile (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 ∨ q = 6 then 1 else 0

def threeSupportProfile (q : Nat) : Int :=
  if q = 1 then 2 else if q = 4 then -1 else if q = 6 ∨ q = 9 then 1 else 0

theorem twoSupport_profile_range (q : Nat) (hq : q ≠ 1) :
    twoSupportProfile q = 0 ∨ twoSupportProfile q = 1 ∨ twoSupportProfile q = -1 := by
  by_cases h : q = 4 ∨ q = 6 <;> simp [twoSupportProfile, hq, h]

theorem twoSupport_profile_support (q : Nat) (hq : q ≠ 1)
    (hn : twoSupportProfile q ≠ 0) : q = 4 ∨ q = 6 := by
  by_cases h : q = 4 ∨ q = 6
  · exact h
  · simp [twoSupportProfile, hq, h] at hn

theorem threeSupport_profile_range (q : Nat) (hq : q ≠ 1) :
    threeSupportProfile q = 0 ∨ threeSupportProfile q = 1 ∨ threeSupportProfile q = -1 := by
  by_cases h4 : q = 4 <;> by_cases h69 : q = 6 ∨ q = 9 <;>
    simp [threeSupportProfile, hq, h4, h69]

theorem threeSupport_profile_support (q : Nat) (hq : q ≠ 1)
    (hn : threeSupportProfile q ≠ 0) : q = 4 ∨ q = 6 ∨ q = 9 := by
  by_cases h4 : q = 4
  · exact Or.inl h4
  · by_cases h69 : q = 6 ∨ q = 9
    · exact Or.inr h69
    · simp [threeSupportProfile, hq, h4, h69] at hn

theorem two_support_all_strict_chains {n : Nat} (indices : Fin n → Nat)
    (hpos : ∀ i, 0 < indices i) (hi : ∀ i j, indices i = indices j → i = j)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices twoSupportProfile C) : PositiveSemidefinite C :=
  antichain_chain_psd indices twoSupportProfile (fun q => q = 4 ∨ q = 6)
    twoSupport_antichain hpos hi hchain (by decide)
    twoSupport_profile_range twoSupport_profile_support C hs hm

theorem three_support_all_strict_chains {n : Nat} (indices : Fin n → Nat)
    (hpos : ∀ i, 0 < indices i) (hi : ∀ i j, indices i = indices j → i = j)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices threeSupportProfile C) : PositiveSemidefinite C :=
  antichain_chain_psd indices threeSupportProfile (fun q => q = 4 ∨ q = 6 ∨ q = 9)
    threeSupport_antichain hpos hi hchain (by decide)
    threeSupport_profile_range threeSupport_profile_support C hs hm

end ChainOrdered

/-! Pullback positivity closes repeated indices without adding hypotheses. -/

def fiberSum {n m : Nat} (g : Fin n → Fin m) (v : Fin n → R) (a : Fin m) : R :=
  sumR (List.finRange n) (fun i => if g i = a then v i else 0)

theorem sum_by_fibers {n m : Nat} (g : Fin n → Fin m) (v : Fin n → R)
    (h : Fin m → R) :
    sumR (List.finRange m) (fun a => fiberSum g v a * h a) =
      sumR (List.finRange n) (fun i => v i * h (g i)) := by
  calc
    _ = sumR (List.finRange m) (fun a => sumR (List.finRange n)
          (fun i => (if g i = a then v i else 0) * h a)) := by
      apply sumR_congr
      intro a
      exact (sumR_mul_right _ (h a) _).symm
    _ = sumR (List.finRange n) (fun i => sumR (List.finRange m)
          (fun a => (if g i = a then v i else 0) * h a)) := sumR_swap _ _ _
    _ = _ := by
      apply sumR_congr
      intro i
      calc
        _ = sumR (List.finRange m) (fun a => if a = g i then v i * h (g i) else 0) := by
          apply sumR_congr
          intro a
          by_cases he : a = g i
          · subst a; simp only [if_pos rfl]
          · simp only [if_neg he, if_neg (Ne.symm he)]; grind
        _ = _ := by
          rw [sumR_single _ (finRange_nodup m)]
          simp only [List.mem_finRange, if_pos]

theorem pullback_quadratic {n m : Nat} (D : Fin m → Fin m → R)
    (g : Fin n → Fin m) (v : Fin n → R) :
    quadratic D (fiberSum g v) = quadratic (fun i j => D (g i) (g j)) v := by
  calc
    _ = sumR (List.finRange m) (fun a => fiberSum g v a *
          sumR (List.finRange m) (fun b => fiberSum g v b * D a b)) := by
      apply sumR_congr
      intro a
      rw [← sumR_mul]
      apply sumR_congr
      intro b
      grind
    _ = sumR (List.finRange n) (fun i => v i *
          sumR (List.finRange m) (fun b => fiberSum g v b * D (g i) b)) :=
      sum_by_fibers g v _
    _ = sumR (List.finRange n) (fun i => v i *
          sumR (List.finRange n) (fun j => v j * D (g i) (g j))) := by
      apply sumR_congr
      intro i
      rw [sum_by_fibers]
    _ = _ := by
      apply sumR_congr
      intro i
      rw [← sumR_mul]
      apply sumR_congr
      intro j
      grind

theorem psd_of_pullback {n m : Nat} [LE R] (D : Fin m → Fin m → R)
    (hD : PositiveSemidefinite D) (C : Fin n → Fin n → R) (g : Fin n → Fin m)
    (hm : ∀ i j, C i j = D (g i) (g j)) : PositiveSemidefinite C := by
  intro v
  have he : quadratic C v = quadratic (fun i j => D (g i) (g j)) v := by
    apply pairSum_congr
    intro i j
    rw [hm i j]
  rw [he, ← pullback_quadratic D g v]
  exact hD (fiberSum g v)

def dedup : List Nat → List Nat
  | [] => []
  | x :: xs => if x ∈ dedup xs then dedup xs else x :: dedup xs

theorem mem_dedup (x : Nat) (xs : List Nat) : x ∈ dedup xs ↔ x ∈ xs := by
  induction xs generalizing x with
  | nil => simp [dedup]
  | cons y xs ih =>
    by_cases hy : y ∈ dedup xs
    · have hy' := (ih y).mp hy
      simp only [dedup, if_pos hy, ih x, List.mem_cons]
      grind
    · simp only [dedup, if_neg hy, List.mem_cons, ih x]

theorem dedup_nodup (xs : List Nat) : (dedup xs).Nodup := by
  induction xs with
  | nil => exact List.nodup_nil
  | cons x xs ih =>
    by_cases hx : x ∈ dedup xs
    · simp only [dedup, if_pos hx]; exact ih
    · simp only [dedup, if_neg hx]
      exact List.nodup_cons.mpr ⟨hx, ih⟩

theorem finite_image_factorization {n : Nat} (indices : Fin n → Nat) :
    ∃ (m : Nat) (values : Fin m → Nat) (r : Fin m → Fin n) (g : Fin n → Fin m),
      (∀ a, indices (r a) = values a) ∧
      (∀ i, values (g i) = indices i) ∧
      (∀ a b, values a = values b → a = b) := by
  classical
  let xs := (List.finRange n).map indices
  let ys := dedup xs
  let values : Fin ys.length → Nat := ys.get
  have hrep : ∀ a : Fin ys.length, ∃ i : Fin n, indices i = values a := by
    intro a
    have hmem : values a ∈ ys := List.get_mem ys a
    have hx : values a ∈ xs := (mem_dedup (values a) xs).mp hmem
    obtain ⟨i, _, he⟩ := List.mem_map.mp hx
    exact ⟨i, he⟩
  let r : Fin ys.length → Fin n := fun a => Classical.choose (hrep a)
  have hr : ∀ a, indices (r a) = values a := fun a => Classical.choose_spec (hrep a)
  have hcover : ∀ i : Fin n, ∃ a : Fin ys.length, values a = indices i := by
    intro i
    have hx : indices i ∈ xs := List.mem_map_of_mem (List.mem_finRange i)
    have hy : indices i ∈ ys := (mem_dedup (indices i) xs).mpr hx
    exact List.mem_iff_get.mp hy
  let g : Fin n → Fin ys.length := fun i => Classical.choose (hcover i)
  have hg : ∀ i, values (g i) = indices i := fun i => Classical.choose_spec (hcover i)
  refine ⟨ys.length, values, r, g, hr, hg, ?_⟩
  intro a b he
  apply Fin.ext
  exact (List.nodup_iff_eq_of_getElem_eq.mp (dedup_nodup xs))
    a.val b.val a.isLt b.isLt he

section AllChainsOrdered

variable [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [Lean.Grind.OrderedRing R]

theorem matching_entry_equal {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices profile C)
    (i j k l : Fin n) (hi : indices i = indices k) (hj : indices j = indices l) :
    C i j = C k l := by
  rcases hchain i j with hd | hd
  · have hd' : indices k ∣ indices l := by rw [← hi, ← hj]; exact hd
    have h₁ := hm i j hd
    have h₂ := hm k l hd'
    rw [hi, hj] at h₁
    grind
  · have hd' : indices l ∣ indices k := by rw [← hi, ← hj]; exact hd
    have h₁ := hm j i hd
    have h₂ := hm l k hd'
    rw [hs j i] at h₁
    rw [hs l k] at h₂
    rw [hi, hj] at h₁
    grind

theorem antichain_all_chains_psd {n : Nat} (indices : Fin n → Nat) (profile : Nat → Int)
    (S : Nat → Prop) (hS : DivisibilityAntichain S)
    (hpos : ∀ i, 0 < indices i)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (hdiag : profile 1 = 2)
    (hr : ∀ q, q ≠ 1 → profile q = 0 ∨ profile q = 1 ∨ profile q = -1)
    (hp : ∀ q, q ≠ 1 → profile q ≠ 0 → S q)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices profile C) : PositiveSemidefinite C := by
  obtain ⟨m, values, r, g, hr', hg, hinj⟩ := finite_image_factorization indices
  let D : Fin m → Fin m → R := fun a b => C (r a) (r b)
  have hvaluespos : ∀ a, 0 < values a := by
    intro a
    rw [← hr' a]
    exact hpos (r a)
  have hvalueschain : ∀ a b, values a ∣ values b ∨ values b ∣ values a := by
    intro a b
    rw [← hr' a, ← hr' b]
    exact hchain (r a) (r b)
  have hDsym : ∀ a b, D a b = D b a := fun a b => hs (r a) (r b)
  have hDmatch : MatchesDivisibility values profile D := by
    intro a b hd
    have hd' : indices (r a) ∣ indices (r b) := by rw [hr' a, hr' b]; exact hd
    have h := hm (r a) (r b) hd'
    simpa only [hr' a, hr' b] using h
  have hDpsd := antichain_chain_psd values profile S hS hvaluespos hinj
    hvalueschain hdiag hr hp D hDsym hDmatch
  apply psd_of_pullback D hDpsd C g
  intro i j
  have hi : indices (r (g i)) = indices i := (hr' (g i)).trans (hg i)
  have hj : indices (r (g j)) = indices j := (hr' (g j)).trans (hg j)
  exact matching_entry_equal indices profile hchain C hs hm
    i j (r (g i)) (r (g j)) hi.symm hj.symm

theorem two_support_all_chains {n : Nat} (indices : Fin n → Nat)
    (hpos : ∀ i, 0 < indices i)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices twoSupportProfile C) : PositiveSemidefinite C :=
  antichain_all_chains_psd indices twoSupportProfile (fun q => q = 4 ∨ q = 6)
    twoSupport_antichain hpos hchain (by decide)
    twoSupport_profile_range twoSupport_profile_support C hs hm

theorem three_support_all_chains {n : Nat} (indices : Fin n → Nat)
    (hpos : ∀ i, 0 < indices i)
    (hchain : ∀ i j, indices i ∣ indices j ∨ indices j ∣ indices i)
    (C : Fin n → Fin n → R) (hs : ∀ i j, C i j = C j i)
    (hm : MatchesDivisibility indices threeSupportProfile C) : PositiveSemidefinite C :=
  antichain_all_chains_psd indices threeSupportProfile (fun q => q = 4 ∨ q = 6 ∨ q = 9)
    threeSupport_antichain hpos hchain (by decide)
    threeSupport_profile_range threeSupport_profile_support C hs hm

end AllChainsOrdered

#print axioms signed_matrix_sos
#print axioms degree_two_matrix_psd
#print axioms no_three_neighbors
#print axioms degree_integer_bound
#print axioms antichain_chain_psd
#print axioms two_support_all_strict_chains
#print axioms three_support_all_strict_chains
#print axioms pullback_quadratic
#print axioms finite_image_factorization
#print axioms antichain_all_chains_psd
#print axioms two_support_all_chains
#print axioms three_support_all_chains

end ChainCovariance96
