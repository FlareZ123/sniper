import Lean

def max14Count (xs : List Nat) : Nat := (xs.filter (· = 14)).length

theorem sum_le_13_len_add_count14 (xs : List Nat)
    (ha : ∀ x, x ∈ xs → x ≤ 14) :
    xs.sum ≤ 13 * xs.length + (xs.filter (· = 14)).length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ 13 + (if x = 14 then 1 else 0) := by
      by_cases h : x = 14 <;> simp [h] <;> have hxbound := ha x (by simp) <;> omega
    have htail : ∀ y, y ∈ xs → y ≤ 14 := by
      intro y hy
      exact ha y (by simp [hy])
    have hs := ih htail
    simp only [List.sum_cons, List.length_cons, List.filter_cons]
    split <;> simp_all <;> omega

theorem sum_le_223_of_at_most_two_max14 (xs : List Nat)
    (hlen : xs.length = 17) (ha : ∀ x, x ∈ xs → x ≤ 14)
    (hc : (xs.filter (· = 14)).length ≤ 2) : xs.sum ≤ 223 := by
  have h := sum_le_13_len_add_count14 xs ha
  omega

theorem at_least_three_max14_of_sum_ge_224 (xs : List Nat)
    (hlen : xs.length = 17) (ha : ∀ x, x ∈ xs → x ≤ 14)
    (hs : 224 ≤ xs.sum) : 3 ≤ (xs.filter (· = 14)).length := by
  by_cases hcount : 3 ≤ (xs.filter (· = 14)).length
  · exact hcount
  · have hc : (xs.filter (· = 14)).length ≤ 2 := by omega
    have hb := sum_le_223_of_at_most_two_max14 xs hlen ha hc
    omega

theorem transverse_count_range (S : Nat) (hS1 : 224 ≤ S) (hS2 : S ≤ 238) :
    37 ≤ 275 - S ∧ 275 - S ≤ 51 := by omega

theorem slice_holes_bounds (S a h : Nat) (hS1 : 224 ≤ S) (hS2 : S ≤ 238)
    (ha : a ≤ 14) (hh : h = 14 + S - 17*a) :
    (a = 14 → h ≤ 14) ∧ (a ≤ 13 → 17 ≤ h) := by
  constructor
  · intro heq
    subst a
    omega
  · intro hle
    omega

def zeroDeficitCount (xs : List Nat) : Nat :=
  ((xs.map (fun x => 14 - x)).filter (· = 0)).length

theorem sum_map_sub_of_le (xs : List Nat)
    (ha : ∀ x, x ∈ xs → x ≤ 14) :
    (xs.map (fun x => 14 - x)).sum + xs.sum = 14 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ 14 := ha x (by simp)
    have htail : ∀ y, y ∈ xs → y ≤ 14 := by
      intro y hy
      exact ha y (by simp [hy])
    have hs := ih htail
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem filter_pos_length_le_sum (xs : List Nat) :
    (xs.filter (fun x => 0 < x)).length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases hx : x = 0
    · simp [hx, ih]
    · have hp : 0 < x := Nat.pos_of_ne_zero hx
      simp [hp]
      omega

theorem filter_zero_pos_lengths (xs : List Nat) :
    (xs.filter (fun x => x = 0)).length +
      (xs.filter (fun x => 0 < x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases hx : x = 0
    · simp [hx]
      omega
    · have hp : 0 < x := Nat.pos_of_ne_zero hx
      simp [hx, hp]
      omega

theorem zero_deficit_count_bound (xs : List Nat)
    (hlen : xs.length = 17) (ha : ∀ x, x ∈ xs → x ≤ 14)
    (hs : 224 ≤ xs.sum) :
    17 - (238 - xs.sum) ≤ zeroDeficitCount xs := by
  have hsumdef := sum_map_sub_of_le xs ha
  have hdelta : (xs.map (fun x => 14 - x)).sum = 238 - xs.sum := by
    rw [hlen] at hsumdef
    omega
  have hpos := filter_pos_length_le_sum (xs.map (fun x => 14 - x))
  have hsplit := filter_zero_pos_lengths (xs.map (fun x => 14 - x))
  have hmaplen : (xs.map (fun x => 14 - x)).length = 17 := by simp [hlen]
  rw [hdelta] at hpos
  rw [hmaplen] at hsplit
  dsimp [zeroDeficitCount]
  omega

/--
Arithmetic core of the F17 mass-238 parallel-plane stability theorem.
a i counts contained line blocks, h i singleton points, and T transverse
line blocks in the corresponding parallel-plane class.
-/
theorem affine_slice_extremal_reduction
    (a h : Fin 17 → Nat) (T : Nat)
    (ha : ∀ i, a i ≤ 14)
    (htot : T + (List.ofFn a).sum = 275)
    (hcover : ∀ i, h i + 17*a i + T = 289)
    (hmax : ∃ i, a i = 14) :
    let S := (List.ofFn a).sum
    let δ := 238 - S
    224 ≤ S ∧ S ≤ 238 ∧ δ ≤ 14 ∧ T = 37 + δ ∧
    17 - δ ≤ zeroDeficitCount (List.ofFn a) ∧
    (∀ i, h i + δ + 17*a i = 252) ∧
    (∀ i, a i = 14 → h i + δ = 14) ∧
    (∀ i, a i ≤ 13 → 17 ≤ h i) := by
  dsimp
  let S := (List.ofFn a).sum
  let δ := 238 - S
  have hlen : (List.ofFn a).length = 17 := by simp
  have hsum_upper : S ≤ 238 := by
    have h := sum_le_13_len_add_count14 (List.ofFn a) (by
      intro x hx
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
      exact ha i)
    have hcount : ((List.ofFn a).filter (· = 14)).length ≤ 17 := by
      exact Nat.le_trans (List.length_filter_le _ _) (by simp)
    dsimp [S] at h ⊢
    omega
  have hS_lower : 224 ≤ S := by
    obtain ⟨i, hi⟩ := hmax
    have hci := hcover i
    rw [hi] at hci
    dsimp [S]
    omega
  have hδ : δ ≤ 14 := by dsimp [δ]; omega
  have hT : T = 37 + δ := by dsimp [δ, S]; omega
  have hmaxcount : 17 - δ ≤ zeroDeficitCount (List.ofFn a) :=
    zero_deficit_count_bound (List.ofFn a) hlen
      (by intro x hx; obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx; exact ha i) (by dsimp [S] at hS_lower; exact hS_lower)
  have hslice : ∀ i, h i + δ + 17*a i = 252 := by
    intro i
    have hc := hcover i
    rw [hT] at hc
    dsimp [δ, S]
    omega
  refine ⟨hS_lower, hsum_upper, hδ, hT, hmaxcount, hslice, ?_, ?_⟩
  · intro i hi
    have hs := hslice i
    rw [hi] at hs
    omega
  · intro i hi
    have hs := hslice i
    omega

#print axioms affine_slice_extremal_reduction
#print axioms zero_deficit_count_bound

theorem sum_le_13_mul_length (xs : List Nat)
    (ha : ∀ x, x ∈ xs → x ≤ 13) : xs.sum ≤ 13 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ 13 := ha x (by simp)
    have htail : ∀ y, y ∈ xs → y ≤ 13 := by
      intro y hy
      exact ha y (by simp [hy])
    have hs := ih htail
    simp only [List.sum_cons, List.length_cons]
    omega

theorem no_14_plane_implies_transverse_ge_54
    (a : Fin 17 → Nat) (T : Nat)
    (ha : ∀ i, a i ≤ 13)
    (htot : T + (List.ofFn a).sum = 275) :
    54 ≤ T := by
  have hsum := sum_le_13_mul_length (List.ofFn a) (by
    intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    exact ha i)
  have hlen : (List.ofFn a).length = 17 := by simp
  omega

#print axioms no_14_plane_implies_transverse_ge_54



theorem f17_no_14_plane_implies_transverse_lower
    (d : Nat) (a : Fin 17 → Nat) (T : Nat)
    (hd : d ≤ 14)
    (ha : ∀ i, a i ≤ 13)
    (htot : T + (List.ofFn a).sum = 289 - d) :
    68 - d ≤ T := by
  have hsum := sum_le_13_mul_length (List.ofFn a) (by
    intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    exact ha i)
  have hlen : (List.ofFn a).length = 17 := by simp
  omega

theorem f17_plane_stability_for_deficiency
    (d : Nat) (a h : Fin 17 → Nat) (T : Nat)
    (hd : d ≤ 14)
    (ha : ∀ i, a i ≤ 14)
    (htot : T + (List.ofFn a).sum = 289 - d)
    (hcover : ∀ i, h i + 17*a i + T = 289)
    (hmax : ∃ i, a i = 14) :
    let S := (List.ofFn a).sum
    let δ := 238 - S
    238 - d ≤ S ∧ S ≤ 238 ∧ δ ≤ d ∧ T = 51 - d + δ ∧
    17 - δ ≤ zeroDeficitCount (List.ofFn a) ∧
    (∀ i, h i + δ + 17*a i = 238 + d) ∧
    (∀ i, a i = 14 → h i + δ = d) ∧
    (∀ i, a i ≤ 13 → 17 ≤ h i) := by
  dsimp
  let S := (List.ofFn a).sum
  let δ := 238 - S
  have hlen : (List.ofFn a).length = 17 := by simp
  have hsum_upper : S ≤ 238 := by
    have h := sum_le_13_len_add_count14 (List.ofFn a) (by
      intro x hx
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
      exact ha i)
    have hcount : ((List.ofFn a).filter (· = 14)).length ≤ 17 := by
      exact Nat.le_trans (List.length_filter_le _ _) (by simp)
    dsimp [S] at h ⊢
    omega
  have hS_lower : 238 - d ≤ S := by
    obtain ⟨i, hi⟩ := hmax
    have hci := hcover i
    rw [hi] at hci
    dsimp [S]
    omega
  have hδ : δ ≤ d := by dsimp [δ]; omega
  have hT : T = 51 - d + δ := by dsimp [δ, S]; omega
  have hmaxcount : 17 - δ ≤ zeroDeficitCount (List.ofFn a) :=
    zero_deficit_count_bound (List.ofFn a) hlen
      (by intro x hx; obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx; exact ha i)
      (by dsimp [S] at hS_lower; omega)
  have hslice : ∀ i, h i + δ + 17*a i = 238 + d := by
    intro i
    have hc := hcover i
    rw [hT] at hc
    dsimp [δ, S]
    omega
  refine ⟨hS_lower, hsum_upper, hδ, hT, hmaxcount, hslice, ?_, ?_⟩
  · intro i hi
    have hs := hslice i
    rw [hi] at hs
    omega
  · intro i hi
    have hs := hslice i
    omega

#print axioms f17_plane_stability_for_deficiency
#print axioms f17_no_14_plane_implies_transverse_lower
