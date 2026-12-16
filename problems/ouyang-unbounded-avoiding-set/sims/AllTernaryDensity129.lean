import Std

/-!
# Every short integer is a sum of two distinct-power subset sums

The output consists of two actual lists of positive powers of three. Each list
is duplicate-free, every exponent is smaller than the supplied chain length,
and the two ordinary list sums add to the specified integer. The lists may
overlap each other, accounting for ternary digits equal to two.
-/

namespace TernaryCover129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem three_pow_positive (r : Nat) : 0 < 3 ^ r := by
  induction r with
  | zero => decide
  | succ r ih =>
    simp only [Nat.pow_succ]
    omega

/-- The explicit bound also makes adjoining the next power duplicate-free. -/
def BoundedPowers (r : Nat) (xs : List Nat) : Prop :=
  ∀ w, w ∈ xs → w < 3 ^ r ∧ ∃ i, i < r ∧ w = 3 ^ i

theorem bounded_ternary_cover (r m : Nat) (hm : m < 3 ^ r) :
    ∃ xs ys : List Nat,
      xs.Nodup ∧ ys.Nodup ∧
      BoundedPowers r xs ∧ BoundedPowers r ys ∧
      xs.sum + ys.sum = m := by
  induction r generalizing m with
  | zero =>
    have hm0 : m = 0 := by simpa using hm
    subst m
    exact ⟨[], [], by simp, by simp,
      by intro w hw; simp at hw,
      by intro w hw; simp at hw,
      by simp⟩
  | succ r ih =>
    let p : Nat := 3 ^ r
    have hp : 0 < p := three_pow_positive r
    have hpnext : p < 3 ^ (r + 1) := by
      simp only [Nat.pow_succ]
      change p < p * 3
      omega
    have hm3 : m < 3 * p := by
      simpa only [Nat.pow_succ, Nat.mul_comm] using hm
    have lift : ∀ (zs : List Nat),
        BoundedPowers r zs → BoundedPowers (r + 1) zs := by
      intro zs hz w hw
      rcases hz w hw with ⟨hwp, i, hir, hwi⟩
      refine ⟨?_, i, ?_, hwi⟩
      · exact Nat.lt_trans hwp hpnext
      · omega
    have add : ∀ (zs : List Nat),
        BoundedPowers r zs → BoundedPowers (r + 1) (p :: zs) := by
      intro zs hz w hw
      rcases List.mem_cons.mp hw with heq | hmem
      · subst w
        exact ⟨hpnext, r, by omega, rfl⟩
      · exact lift zs hz w hmem
    have fresh : ∀ (zs : List Nat), BoundedPowers r zs → p ∉ zs := by
      intro zs hz hmemb
      have hlt : p < p := (hz p hmemb).1
      omega
    by_cases h0 : m < p
    · rcases ih m h0 with ⟨xs, ys, hxn, hyn, hx, hy, hsum⟩
      exact ⟨xs, ys, hxn, hyn, lift xs hx, lift ys hy, hsum⟩
    · by_cases h1 : m < 2 * p
      · have hsmall : m - p < p := by omega
        rcases ih (m - p) hsmall with ⟨xs, ys, hxn, hyn, hx, hy, hsum⟩
        have hnew : (p :: xs).Nodup := by
          simp only [List.nodup_cons]
          exact ⟨fresh xs hx, hxn⟩
        refine ⟨p :: xs, ys, hnew, hyn, add xs hx, lift ys hy, ?_⟩
        simp only [List.sum_cons]
        omega
      · have hsmall : m - 2 * p < p := by omega
        rcases ih (m - 2 * p) hsmall with ⟨xs, ys, hxn, hyn, hx, hy, hsum⟩
        have hnewx : (p :: xs).Nodup := by
          simp only [List.nodup_cons]
          exact ⟨fresh xs hx, hxn⟩
        have hnewy : (p :: ys).Nodup := by
          simp only [List.nodup_cons]
          exact ⟨fresh ys hy, hyn⟩
        refine ⟨p :: xs, p :: ys, hnewx, hnewy,
          add xs hx, add ys hy, ?_⟩
        simp only [List.sum_cons]
        omega

/-- The exact interface used by the literal clean-gap propagation theorem. -/
theorem ternary_cover (r m : Nat) (hm : m < 3 ^ r) :
    ∃ xs ys : List Nat,
      xs.Nodup ∧ ys.Nodup ∧
      (∀ w, w ∈ xs → ∃ i, i < r ∧ w = 3 ^ i) ∧
      (∀ w, w ∈ ys → ∃ i, i < r ∧ w = 3 ^ i) ∧
      xs.sum + ys.sum = m := by
  rcases bounded_ternary_cover r m hm with
    ⟨xs, ys, hxn, hyn, hx, hy, hsum⟩
  exact ⟨xs, ys, hxn, hyn,
    fun w hw => (hx w hw).2,
    fun w hw => (hy w hw).2,
    hsum⟩

#print axioms ternary_cover

end TernaryCover129


/-!
# Clean gaps in an actual bipartite matching

`A` and `D` are the two occupied sides on the natural interval `[0,m]`.
The literal allowed edges have offset zero or a member of `W`. Both matching
conditions quantify over actual vertices and actual edges. A clean interval
has no unoccupied point. Distinct positive allowed offsets propagate one-sided
occupancy through all nonempty subset sums. This file does not assume the
clean-gap conclusion or a recurrence equivalent to it.
-/

namespace ChainCleanGap129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- The diagonal label is explicit; every other edge has a specified offset. -/
def Edge (A D W : Nat → Prop) (a d : Nat) : Prop :=
  A a ∧ D d ∧ (a = d ∨ ∃ w, W w ∧ a = d + w)

/-- The two ordinary degree-at-most-one conditions on the finite interval. -/
def MatchingOn (A D W : Nat → Prop) (m : Nat) : Prop :=
  (∀ a d₁ d₂, a ≤ m → d₁ ≤ m → d₂ ≤ m →
    Edge A D W a d₁ → Edge A D W a d₂ → d₁ = d₂) ∧
  (∀ d a₁ a₂, d ≤ m → a₁ ≤ m → a₂ ≤ m →
    Edge A D W a₁ d → Edge A D W a₂ d → a₁ = a₂)

def NoHoles (A D : Nat → Prop) (m : Nat) : Prop :=
  ∀ x, x ≤ m → A x ∨ D x

/-- Reflection exchanges the two bipartite sides and preserves positive offsets. -/
theorem reflected_edge (A D W : Nat → Prop) (m a d : Nat)
    (ha : a ≤ m) (hd : d ≤ m)
    (he : Edge (fun x => D (m - x)) (fun x => A (m - x)) W a d) :
    Edge A D W (m - d) (m - a) := by
  rcases he with ⟨hD, hA, he⟩
  refine ⟨hA, hD, ?_⟩
  rcases he with he | ⟨w, hw, he⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨w, hw, by omega⟩

theorem reflection_matching (A D W : Nat → Prop) (m : Nat)
    (hm : MatchingOn A D W m) :
    MatchingOn (fun x => D (m - x)) (fun x => A (m - x)) W m := by
  constructor
  · intro a d₁ d₂ ha hd₁ hd₂ he₁ he₂
    have heq := hm.2 (m - a) (m - d₁) (m - d₂)
      (Nat.sub_le m a) (Nat.sub_le m d₁) (Nat.sub_le m d₂)
      (reflected_edge A D W m a d₁ ha hd₁ he₁)
      (reflected_edge A D W m a d₂ ha hd₂ he₂)
    omega
  · intro d a₁ a₂ hd ha₁ ha₂ he₁ he₂
    have heq := hm.1 (m - d) (m - a₁) (m - a₂)
      (Nat.sub_le m d) (Nat.sub_le m a₁) (Nat.sub_le m a₂)
      (reflected_edge A D W m a₁ d ha₁ hd he₁)
      (reflected_edge A D W m a₂ d ha₂ hd he₂)
    omega

/-- The bounded induction simultaneously permits deletion of any first offset. -/
theorem left_propagation_bounded (A D W : Nat → Prop) (m : Nat)
    (hm : MatchingOn A D W m) (hc : NoHoles A D m)
    (hleft : A 0 ∧ D 0) (n : Nat) :
    ∀ xs : List Nat, xs.length ≤ n → xs.Nodup →
      (∀ w, w ∈ xs → W w ∧ 0 < w) → xs ≠ [] → xs.sum ≤ m →
      D xs.sum ∧ ¬ A xs.sum := by
  induction n with
  | zero =>
    intro xs hlen hnd hw hne hsum
    have hn : xs.length = 0 := by omega
    exact False.elim (hne (List.eq_nil_of_length_eq_zero hn))
  | succ n ih =>
    intro xs hlen hnd hw hne hsum
    cases xs with
    | nil => exact False.elim (hne rfl)
    | cons a rest =>
      cases rest with
      | nil =>
        have hwa : W a ∧ 0 < a := hw a (by simp)
        have ha : a ≤ m := by simpa using hsum
        have hnot : ¬ A a := by
          intro hA
          have heq : a = 0 := hm.2 0 a 0 (by omega) ha (by omega)
            ⟨hA, hleft.2, Or.inr ⟨a, hwa.1, by omega⟩⟩
            ⟨hleft.1, hleft.2, Or.inl rfl⟩
          omega
        have hD : D a := by
          rcases hc a ha with hA | hD
          · exact False.elim (hnot hA)
          · exact hD
        simpa using And.intro hD hnot
      | cons b tail =>
        have hna : a ∉ b :: tail := (List.nodup_cons.mp hnd).1
        have hnb : (b :: tail).Nodup := (List.nodup_cons.mp hnd).2
        have hab : a ≠ b := by
          intro heq
          exact hna (by simp [heq])
        have htail : tail.Nodup := (List.nodup_cons.mp hnb).2
        have hnat : a ∉ tail := by
          intro hmem
          exact hna (List.mem_cons_of_mem b hmem)
        have hnatlist : (a :: tail).Nodup := List.nodup_cons.mpr ⟨hnat, htail⟩
        have hbw : ∀ w, w ∈ b :: tail → W w ∧ 0 < w := by
          intro w hmem
          exact hw w (List.mem_cons_of_mem a hmem)
        have haw : ∀ w, w ∈ a :: tail → W w ∧ 0 < w := by
          intro w hmem
          rcases List.mem_cons.mp hmem with heq | hmem
          · subst w
            exact hw a (by simp)
          · exact hw w (List.mem_cons_of_mem a (List.mem_cons_of_mem b hmem))
        have hblen : (b :: tail).length ≤ n := by
          simp only [List.length_cons] at hlen ⊢
          omega
        have halen : (a :: tail).length ≤ n := by
          simp only [List.length_cons] at hlen ⊢
          omega
        have hs : a + (b + tail.sum) ≤ m := by
          simpa only [List.sum_cons] using hsum
        have hb : (b :: tail).sum ≤ m := by
          simp only [List.sum_cons]
          omega
        have ha : (a :: tail).sum ≤ m := by
          simp only [List.sum_cons]
          omega
        have hDb := (ih (b :: tail) hblen hnb hbw (by simp) hb).1
        have hDa := (ih (a :: tail) halen hnatlist haw (by simp) ha).1
        have hwa : W a := (hw a (by simp)).1
        have hwb : W b := (hw b (by simp)).1
        have hnot : ¬ A (a + (b + tail.sum)) := by
          intro hA
          have hb' : b + tail.sum ≤ m := by simpa only [List.sum_cons] using hb
          have ha' : a + tail.sum ≤ m := by simpa only [List.sum_cons] using ha
          have he₁ : Edge A D W (a + (b + tail.sum)) (b + tail.sum) :=
            ⟨hA, by simpa only [List.sum_cons] using hDb,
              Or.inr ⟨a, hwa, by omega⟩⟩
          have he₂ : Edge A D W (a + (b + tail.sum)) (a + tail.sum) :=
            ⟨hA, by simpa only [List.sum_cons] using hDa,
              Or.inr ⟨b, hwb, by omega⟩⟩
          have heq := hm.1 (a + (b + tail.sum)) (b + tail.sum)
            (a + tail.sum) hs hb' ha' he₁ he₂
          omega
        have hD : D (a + (b + tail.sum)) := by
          rcases hc (a + (b + tail.sum)) hs with hA | hD
          · exact False.elim (hnot hA)
          · exact hD
        simpa only [List.sum_cons] using And.intro hD hnot

/-- Every nonempty distinct-positive-offset subset sum is occupied only by D. -/
theorem left_subset_propagation (A D W : Nat → Prop) (m : Nat)
    (hm : MatchingOn A D W m) (hc : NoHoles A D m)
    (hleft : A 0 ∧ D 0) (xs : List Nat) (hnd : xs.Nodup)
    (hw : ∀ w, w ∈ xs → W w ∧ 0 < w) (hne : xs ≠ []) (hsum : xs.sum ≤ m) :
    D xs.sum ∧ ¬ A xs.sum := by
  exact left_propagation_bounded A D W m hm hc hleft xs.length
    xs (Nat.le_refl _) hnd hw hne hsum

/-- The corresponding backward propagation is derived from the same graph proof. -/
theorem right_subset_propagation (A D W : Nat → Prop) (m : Nat)
    (hm : MatchingOn A D W m) (hc : NoHoles A D m)
    (hright : A m ∧ D m) (xs : List Nat) (hnd : xs.Nodup)
    (hw : ∀ w, w ∈ xs → W w ∧ 0 < w) (hne : xs ≠ []) (hsum : xs.sum ≤ m) :
    A (m - xs.sum) ∧ ¬ D (m - xs.sum) := by
  have hmr := reflection_matching A D W m hm
  have hcr : NoHoles (fun x => D (m - x)) (fun x => A (m - x)) m := by
    intro x hx
    rcases hc (m - x) (Nat.sub_le m x) with hA | hD
    · exact Or.inr hA
    · exact Or.inl hD
  have hlr : (fun x => D (m - x)) 0 ∧ (fun x => A (m - x)) 0 := by
    simpa using And.intro hright.2 hright.1
  exact left_subset_propagation (fun x => D (m - x)) (fun x => A (m - x))
    W m hmr hcr hlr xs hnd hw hne hsum

/-- Two distinct-offset subset sums cannot bridge a positive clean center gap. -/
theorem no_double_subset_gap (A D W : Nat → Prop) (m : Nat)
    (hmpos : 0 < m) (hm : MatchingOn A D W m) (hc : NoHoles A D m)
    (hleft : A 0 ∧ D 0) (hright : A m ∧ D m)
    (xs ys : List Nat) (hxn : xs.Nodup) (hyn : ys.Nodup)
    (hx : ∀ w, w ∈ xs → W w ∧ 0 < w)
    (hy : ∀ w, w ∈ ys → W w ∧ 0 < w)
    (hsum : xs.sum + ys.sum = m) : False := by
  classical
  by_cases hxempty : xs = []
  · have hyne : ys ≠ [] := by
      intro hyempty
      simp [hxempty, hyempty] at hsum
      omega
    have hybound : ys.sum ≤ m := by omega
    have hp := right_subset_propagation A D W m hm hc hright ys hyn hy hyne hybound
    have hzero : m - ys.sum = 0 := by
      simp [hxempty] at hsum
      omega
    exact hp.2 (by simpa only [hzero] using hleft.2)
  · have hxbound : xs.sum ≤ m := by omega
    have hp := left_subset_propagation A D W m hm hc hleft xs hxn hx hxempty hxbound
    by_cases hyempty : ys = []
    · have hxm : xs.sum = m := by simpa [hyempty] using hsum
      exact hp.2 (by simpa only [hxm] using hright.1)
    · have hybound : ys.sum ≤ m := by omega
      have hq := right_subset_propagation A D W m hm hc hright ys hyn hy hyempty hybound
      have hmeet : m - ys.sum = xs.sum := by omega
      exact hp.2 (by simpa only [hmeet] using hq.1)

#print axioms reflected_edge
#print axioms reflection_matching
#print axioms left_subset_propagation
#print axioms right_subset_propagation
#print axioms no_double_subset_gap

end ChainCleanGap129

namespace ChainCleanGap129

/-- The nonzero labels in a chain of arbitrary length. -/
def TernaryWeights (r w : Nat) : Prop := ∃ i, i < r ∧ w = 3 ^ i

/-- A positive, hole-free center-to-center interval in the literal matching
has length at least three raised to the full chain length. -/
theorem ternary_clean_gap (A D : Nat → Prop) (r m : Nat)
    (hmpos : 0 < m) (hm : MatchingOn A D (TernaryWeights r) m)
    (hc : NoHoles A D m) (hleft : A 0 ∧ D 0) (hright : A m ∧ D m) :
    3 ^ r ≤ m := by
  classical
  by_cases hlt : m < 3 ^ r
  · rcases TernaryCover129.ternary_cover r m hlt with
      ⟨xs, ys, hxn, hyn, hx, hy, hsum⟩
    have hxw : ∀ w, w ∈ xs → TernaryWeights r w ∧ 0 < w := by
      intro w hw
      rcases hx w hw with ⟨i, hir, hwi⟩
      exact ⟨⟨i, hir, hwi⟩, by simpa only [hwi] using TernaryCover129.three_pow_positive i⟩
    have hyw : ∀ w, w ∈ ys → TernaryWeights r w ∧ 0 < w := by
      intro w hw
      rcases hy w hw with ⟨i, hir, hwi⟩
      exact ⟨⟨i, hir, hwi⟩, by simpa only [hwi] using TernaryCover129.three_pow_positive i⟩
    exact False.elim (no_double_subset_gap A D (TernaryWeights r) m hmpos hm hc
      hleft hright xs ys hxn hyn hxw hyw hsum)
  · omega

#print axioms ternary_clean_gap

end ChainCleanGap129

namespace ChainWindow129

open ChainCleanGap129

/-- Translation sends each literal interval edge to an actual edge. -/
theorem shifted_edge (A D W : Nat → Prop) (b a d : Nat)
    (he : Edge (fun x => A (b + x)) (fun x => D (b + x)) W a d) :
    Edge A D W (b + a) (b + d) := by
  rcases he with ⟨hA, hD, he⟩
  refine ⟨hA, hD, ?_⟩
  rcases he with he | ⟨w, hw, he⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨w, hw, by omega⟩

theorem shifted_matching (A D W : Nat → Prop) (M b m : Nat)
    (hbound : b + m ≤ M) (hm : MatchingOn A D W M) :
    MatchingOn (fun x => A (b + x)) (fun x => D (b + x)) W m := by
  constructor
  · intro a d₁ d₂ ha hd₁ hd₂ he₁ he₂
    have heq := hm.1 (b + a) (b + d₁) (b + d₂)
      (by omega) (by omega) (by omega)
      (shifted_edge A D W b a d₁ he₁) (shifted_edge A D W b a d₂ he₂)
    omega
  · intro d a₁ a₂ hd ha₁ ha₂ he₁ he₂
    have heq := hm.2 (b + d) (b + a₁) (b + a₂)
      (by omega) (by omega) (by omega)
      (shifted_edge A D W b a₁ d he₁) (shifted_edge A D W b a₂ d he₂)
    omega

/-- Two centers inside a short window must have a genuine hole between them. -/
theorem short_clean_pair_impossible (A D : Nat → Prop) (r j n : Nat)
    (hm : MatchingOn A D (TernaryWeights r) (3 ^ r - 1))
    (hjn : j < n) (hn : n < 3 ^ r)
    (hj : A j ∧ D j) (hncenter : A n ∧ D n)
    (hc : ∀ k, j ≤ k → k ≤ n → A k ∨ D k) : False := by
  have hbound : j + (n - j) ≤ 3 ^ r - 1 := by omega
  have hms := shifted_matching A D (TernaryWeights r) (3 ^ r - 1)
    j (n - j) hbound hm
  have hcs : NoHoles (fun x => A (j + x)) (fun x => D (j + x)) (n - j) := by
    intro x hx
    exact hc (j + x) (by omega) (by omega)
  have hleft : (fun x => A (j + x)) 0 ∧ (fun x => D (j + x)) 0 := by
    simpa using hj
  have hsum : j + (n - j) = n := by omega
  have hright : (fun x => A (j + x)) (n - j) ∧
      (fun x => D (j + x)) (n - j) := by
    simpa only [hsum] using hncenter
  have hgap := ternary_clean_gap (fun x => A (j + x)) (fun x => D (j + x))
    r (n - j) (by omega) hms hcs hleft hright
  omega

/-- The contribution is 1 at a center, -1 at a hole, and 0 otherwise. -/
def weight (a d : Bool) : Int := (if a then 1 else 0) + (if d then 1 else 0) - 1

def prefixSurplus (A D : Nat → Bool) : Nat → Int
  | 0 => 0
  | n + 1 => prefixSurplus A D n + weight (A n) (D n)

def countTrue (B : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n + 1 => countTrue B n + (if B n then 1 else 0)

/-- The recursive score is exactly the two ordinary occupancy counts minus length. -/
theorem prefixSurplus_eq_counts (A D : Nat → Bool) (n : Nat) :
    prefixSurplus A D n = (countTrue A n : Int) + (countTrue D n : Int) - (n : Int) := by
  induction n with
  | zero => simp [prefixSurplus, countTrue]
  | succ n ih =>
    change prefixSurplus A D n + weight (A n) (D n) =
      (countTrue A (n + 1) : Int) + (countTrue D (n + 1) : Int) - ((n + 1 : Nat) : Int)
    rw [ih]
    cases hA : A n <;> cases hD : D n <;>
      simp [countTrue, weight, hA, hD] <;> omega

/-- A positive prefix score retains an actual last center and its hole-free suffix.
A second center in that suffix would contradict the universal clean-gap theorem. -/
theorem window_prefix_invariant (A D : Nat → Bool) (r : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights r) (3 ^ r - 1)) (n : Nat) :
    n ≤ 3 ^ r →
      prefixSurplus A D n ≤ 0 ∨
      (prefixSurplus A D n ≤ 1 ∧ ∃ j, j < n ∧ A j = true ∧ D j = true ∧
        ∀ k, j ≤ k → k < n → A k = true ∨ D k = true) := by
  induction n with
  | zero =>
    intro hn
    exact Or.inl (by simp [prefixSurplus])
  | succ n ih =>
    intro hn
    have hn0 : n ≤ 3 ^ r := by omega
    have hi := ih hn0
    cases hA : A n <;> cases hD : D n
    · rcases hi with hs | ⟨hs, j, hj, hjA, hjD, hcov⟩
      · left
        simp [prefixSurplus, weight, hA, hD] <;> omega
      · left
        simp [prefixSurplus, weight, hA, hD] <;> omega
    · rcases hi with hs | ⟨hs, j, hj, hjA, hjD, hcov⟩
      · left
        simp [prefixSurplus, weight, hA, hD] <;> omega
      · right
        refine ⟨?_, j, by omega, hjA, hjD, ?_⟩
        · simp [prefixSurplus, weight, hA, hD] <;> omega
        · intro k hjk hkn
          by_cases hkn0 : k < n
          · exact hcov k hjk hkn0
          · have hk : k = n := by omega
            subst k
            exact Or.inr hD
    · rcases hi with hs | ⟨hs, j, hj, hjA, hjD, hcov⟩
      · left
        simp [prefixSurplus, weight, hA, hD] <;> omega
      · right
        refine ⟨?_, j, by omega, hjA, hjD, ?_⟩
        · simp [prefixSurplus, weight, hA, hD] <;> omega
        · intro k hjk hkn
          by_cases hkn0 : k < n
          · exact hcov k hjk hkn0
          · have hk : k = n := by omega
            subst k
            exact Or.inl hA
    · rcases hi with hs | ⟨hs, j, hj, hjA, hjD, hcov⟩
      · right
        refine ⟨?_, n, by omega, hA, hD, ?_⟩
        · simp [prefixSurplus, weight, hA, hD] <;> omega
        · intro k hnk hkn
          have hk : k = n := by omega
          subst k
          exact Or.inl hA
      · have hcover : ∀ k, j ≤ k → k ≤ n → A k = true ∨ D k = true := by
          intro k hjk hkn
          by_cases hkn0 : k < n
          · exact hcov k hjk hkn0
          · have hk : k = n := by omega
            subst k
            exact Or.inl hA
        exact False.elim (short_clean_pair_impossible
          (fun i => A i = true) (fun i => D i = true) r j n hm hj (by omega)
          ⟨hjA, hjD⟩ ⟨hA, hD⟩ hcover)

/-- Every length-3^r literal matching window has surplus at most one,
with arbitrary holes and without periodicity assumptions. -/
theorem window_surplus_bound (A D : Nat → Bool) (r : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights r) (3 ^ r - 1)) :
    prefixSurplus A D (3 ^ r) ≤ 1 := by
  rcases window_prefix_invariant A D r hm (3 ^ r) (Nat.le_refl _) with hs | ⟨hs, _⟩
  · omega
  · exact hs

/-- The same bound in ordinary natural occupancy counts. -/
theorem window_occupancy_bound (A D : Nat → Bool) (r : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights r) (3 ^ r - 1)) :
    countTrue A (3 ^ r) + countTrue D (3 ^ r) ≤ 3 ^ r + 1 := by
  have hs := window_surplus_bound A D r hm
  have he := prefixSurplus_eq_counts A D (3 ^ r)
  omega

#print axioms shifted_matching
#print axioms short_clean_pair_impossible
#print axioms prefixSurplus_eq_counts
#print axioms window_surplus_bound
#print axioms window_occupancy_bound

end ChainWindow129


/-!
Literal finite-action averaging of the arbitrary-length window theorem.
The list is invariant under the actual shift. Its entries may repeat;
the graph hypothesis is the literal matching condition on every window.
-/

namespace ChainAverage129

set_option maxRecDepth 100000
set_option maxHeartbeats 0

universe u

def isum : List Int → Int
  | [] => 0
  | x :: xs => x + isum xs

theorem isum_map_add {α : Type u} (xs : List α) (f g : α → Int) :
    isum (xs.map (fun x => f x + g x)) =
      isum (xs.map f) + isum (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum, ih]
    omega

theorem isum_zeros {α : Type u} (xs : List α) :
    isum (xs.map (fun _ => (0 : Int))) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, isum, ih, Int.add_zero]

theorem isum_ones {α : Type u} (xs : List α) :
    isum (xs.map (fun _ => (1 : Int))) = Int.ofNat xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum, ih, List.length_cons, Int.ofNat_eq_natCast]
    omega

theorem isum_map_mono {α : Type u} : ∀ (xs : List α) (f g : α → Int),
    (∀ x ∈ xs, f x ≤ g x) →
      isum (xs.map f) ≤ isum (xs.map g) := by
  intro xs
  induction xs with
  | nil => intro f g h; simp only [List.map_nil, isum, Int.le_refl]
  | cons x xs ih =>
    intro f g h
    have hx : f x ≤ g x := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih f g ht
    simp only [List.map_cons, isum]
    omega

theorem isum_map_perm {α : Type u} {xs ys : List α}
    (h : xs.Perm ys) (f : α → Int) :
    isum (xs.map f) = isum (ys.map f) := by
  induction h with
  | nil => rfl
  | cons x h ih => simp only [List.map_cons, isum, ih]
  | swap x y xs =>
    simp only [List.map_cons, isum]
    omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

theorem sum_shift {α : Type u} {xs : List α} {T : α → α}
    (h : (xs.map T).Perm xs) (f : α → Int) :
    isum (xs.map (fun x => f (T x))) = isum (xs.map f) := by
  have hp := isum_map_perm h f
  simpa only [List.map_map, Function.comp_def] using hp

def step {α : Type u} (T : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => step T n (T x)

theorem step_add {α : Type u} (T : α → α) (a b : Nat) (x : α) :
    step T (a+b) x = step T a (step T b x) := by
  induction b generalizing x with
  | zero => rfl
  | succ b ih => exact ih (T x)

theorem sum_iter {α : Type u} {xs : List α} {T : α → α}
    (h : (xs.map T).Perm xs) (f : α → Int) (n : Nat) :
    isum (xs.map (fun x => f (step T n x))) = isum (xs.map f) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    calc
      isum (xs.map (fun x => f (step T (n+1) x))) =
          isum (xs.map (fun x => f (step T n x))) :=
        sum_shift h (fun x => f (step T n x))
      _ = isum (xs.map f) := ih

/-- Every site appears once at each window position under a shift-invariant list. -/
theorem prefix_average {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (hshift : (xs.map T).Perm xs) (n : Nat) :
    isum (xs.map (fun x => ChainWindow129.prefixSurplus
      (fun i => A (step T i x)) (fun i => D (step T i x)) n)) =
    Int.ofNat n * isum (xs.map (fun x => ChainWindow129.weight (A x) (D x))) := by
  induction n with
  | zero =>
    simp only [ChainWindow129.prefixSurplus, Int.ofNat_eq_natCast, Int.ofNat_zero, Int.zero_mul]
    exact isum_zeros xs
  | succ n ih =>
    change isum (xs.map (fun x =>
      ChainWindow129.prefixSurplus
        (fun i => A (step T i x)) (fun i => D (step T i x)) n +
      ChainWindow129.weight (A (step T n x)) (D (step T n x)))) = _
    rw [isum_map_add, ih]
    rw [sum_iter hshift (fun x => ChainWindow129.weight (A x) (D x)) n]
    have hn : Int.ofNat (n+1) = Int.ofNat n + 1 := by
      simp only [Int.ofNat_eq_natCast]
      omega
    rw [hn, Int.add_mul, Int.one_mul]

/-- Actual degree-at-most-one conditions in every complete ternary window. -/
def WindowMatching {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (r : Nat) : Prop :=
  ∀ x ∈ xs, ChainCleanGap129.MatchingOn
    (fun i => A (step T i x) = true)
    (fun i => D (step T i x) = true)
    (ChainCleanGap129.TernaryWeights r) (3 ^ r - 1)

/-- The arbitrary-length density bound for an actual finite shift action. -/
theorem density_global {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (r : Nat) (hshift : (xs.map T).Perm xs)
    (hmatch : WindowMatching xs T A D r) :
    Int.ofNat (3 ^ r) *
      isum (xs.map (fun x => ChainWindow129.weight (A x) (D x))) ≤
      Int.ofNat xs.length := by
  have hpoint : ∀ x ∈ xs,
      ChainWindow129.prefixSurplus
        (fun i => A (step T i x)) (fun i => D (step T i x)) (3 ^ r) ≤ 1 := by
    intro x hx
    exact ChainWindow129.window_surplus_bound
      (fun i => A (step T i x)) (fun i => D (step T i x)) r (hmatch x hx)
  have hs := isum_map_mono xs
    (fun x => ChainWindow129.prefixSurplus
      (fun i => A (step T i x)) (fun i => D (step T i x)) (3 ^ r))
    (fun _ => (1 : Int)) hpoint
  rw [prefix_average xs T A D hshift (3 ^ r), isum_ones] at hs
  exact hs

#print axioms prefix_average
#print axioms density_global

end ChainAverage129

namespace ChainAction129

open ChainCleanGap129 ChainWindow129 ChainAverage129

universe u

/-- The diagonal and the explicitly listed positive integer offsets. -/
def AllowedLabel (r w : Nat) : Prop := w = 0 ∨ TernaryWeights r w

/-- A literal physical edge between vertices of the finite action. -/
def ActionEdge {α : Type u} (T : α → α) (A D : α → Bool) (r : Nat)
    (a d : α) : Prop :=
  A a = true ∧ D d = true ∧ ∃ w, AllowedLabel r w ∧ a = step T w d

/-- Both degree-at-most-one conditions refer to actual physical vertices. -/
def ActionMatching {α : Type u} (T : α → α) (A D : α → Bool) (r : Nat) : Prop :=
  (∀ a d₁ d₂, ActionEdge T A D r a d₁ → ActionEdge T A D r a d₂ → d₁ = d₂) ∧
  (∀ d a₁ a₂, ActionEdge T A D r a₁ d → ActionEdge T A D r a₂ d → a₁ = a₂)

/-- In a group action by translation, this follows from distinct chain labels. -/
def DistinctLabels {α : Type u} (T : α → α) (r : Nat) : Prop :=
  ∀ x u v, AllowedLabel r u → AllowedLabel r v →
    step T u x = step T v x → u = v

/-- Extract an actual numeric offset, including the diagonal offset zero. -/
theorem edge_offset (A D : Nat → Prop) (r a d : Nat)
    (he : Edge A D (TernaryWeights r) a d) :
    ∃ w, AllowedLabel r w ∧ a = d + w := by
  rcases he.2.2 with he | ⟨w, hw, he⟩
  · exact ⟨0, Or.inl rfl, by omega⟩
  · exact ⟨w, Or.inr hw, he⟩

theorem offset_trajectory {α : Type u} (T : α → α) (x : α) (a d w : Nat)
    (he : a = d + w) : step T a x = step T w (step T d x) := by
  calc
    step T a x = step T (w + d) x := congrArg (fun n => step T n x) (by omega)
    _ = step T w (step T d x) := step_add T w d x

/-- No injectivity of the whole orbit window is needed to map its edges. -/
theorem physical_window_edge {α : Type u} (T : α → α) (A D : α → Bool)
    (r : Nat) (x : α) (a d : Nat)
    (he : Edge (fun i => A (step T i x) = true)
      (fun i => D (step T i x) = true) (TernaryWeights r) a d) :
    ActionEdge T A D r (step T a x) (step T d x) := by
  rcases edge_offset _ _ r a d he with ⟨w, hw, hwd⟩
  exact ⟨he.1, he.2.1, w, hw, offset_trajectory T x a d w hwd⟩

/-- Physical matching and distinct labels force literal matching on every finite
orbit window, even a window longer than its period. -/
theorem action_window_matching {α : Type u} (T : α → α) (A D : α → Bool)
    (r : Nat) (hm : ActionMatching T A D r) (hl : DistinctLabels T r)
    (x : α) (M : Nat) :
    MatchingOn (fun i => A (step T i x) = true)
      (fun i => D (step T i x) = true) (TernaryWeights r) M := by
  constructor
  · intro a d₁ d₂ ha hd₁ hd₂ he₁ he₂
    have hphysical := hm.1 (step T a x) (step T d₁ x) (step T d₂ x)
      (physical_window_edge T A D r x a d₁ he₁)
      (physical_window_edge T A D r x a d₂ he₂)
    rcases edge_offset _ _ r a d₁ he₁ with ⟨w₁, hw₁, hoff₁⟩
    rcases edge_offset _ _ r a d₂ he₂ with ⟨w₂, hw₂, hoff₂⟩
    have ht₁ := offset_trajectory T x a d₁ w₁ hoff₁
    have ht₂ := offset_trajectory T x a d₂ w₂ hoff₂
    have heq : step T w₁ (step T d₁ x) = step T w₂ (step T d₁ x) := by
      calc
        step T w₁ (step T d₁ x) = step T a x := ht₁.symm
        _ = step T w₂ (step T d₂ x) := ht₂
        _ = step T w₂ (step T d₁ x) := congrArg (step T w₂) hphysical.symm
    have hlabels := hl (step T d₁ x) w₁ w₂ hw₁ hw₂ heq
    omega
  · intro d a₁ a₂ hd ha₁ ha₂ he₁ he₂
    have hphysical := hm.2 (step T d x) (step T a₁ x) (step T a₂ x)
      (physical_window_edge T A D r x a₁ d he₁)
      (physical_window_edge T A D r x a₂ d he₂)
    rcases edge_offset _ _ r a₁ d he₁ with ⟨w₁, hw₁, hoff₁⟩
    rcases edge_offset _ _ r a₂ d he₂ with ⟨w₂, hw₂, hoff₂⟩
    have ht₁ := offset_trajectory T x a₁ d w₁ hoff₁
    have ht₂ := offset_trajectory T x a₂ d w₂ hoff₂
    have heq : step T w₁ (step T d x) = step T w₂ (step T d x) := by
      calc
        step T w₁ (step T d x) = step T a₁ x := ht₁.symm
        _ = step T a₂ x := hphysical
        _ = step T w₂ (step T d x) := ht₂
    have hlabels := hl (step T d x) w₁ w₂ hw₁ hw₂ heq
    omega

/-- The sharp all-chain density bound follows from the actual physical graph,
not from a postulated window inequality or recurrence certificate. -/
theorem density_from_actual_matching {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (r : Nat) (hshift : (xs.map T).Perm xs)
    (hm : ActionMatching T A D r) (hl : DistinctLabels T r) :
    Int.ofNat (3 ^ r) * isum (xs.map (fun x => weight (A x) (D x))) ≤ Int.ofNat xs.length := by
  have hw : ChainAverage129.WindowMatching xs T A D r := by
    intro x hx
    exact action_window_matching T A D r hm hl x (3 ^ r - 1)
  have h := ChainAverage129.density_global xs T A D r hshift hw
  simpa using h

/-- The summed Boolean score is exactly the two actual filtered occupancy counts. -/
theorem surplus_eq_occupancy {α : Type u} (xs : List α) (A D : α → Bool) :
    isum (xs.map (fun x => weight (A x) (D x))) =
      Int.ofNat ((xs.filter A).length) + Int.ofNat ((xs.filter D).length) -
      Int.ofNat xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum]
    rw [ih]
    cases hA : A x <;> cases hD : D x <;>
      simp [weight, hA, hD] <;> omega

/-- The final density statement in literal finite-list occupancy cardinalities. -/
theorem density_occupancy {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (r : Nat) (hshift : (xs.map T).Perm xs)
    (hm : ActionMatching T A D r) (hl : DistinctLabels T r) :
    Int.ofNat (3 ^ r) *
      (Int.ofNat ((xs.filter A).length) + Int.ofNat ((xs.filter D).length) -
        Int.ofNat xs.length) ≤ Int.ofNat xs.length := by
  have h := density_from_actual_matching xs T A D r hshift hm hl
  rw [surplus_eq_occupancy] at h
  exact h

#print axioms surplus_eq_occupancy
#print axioms density_occupancy

#print axioms edge_offset
#print axioms physical_window_edge
#print axioms action_window_matching
#print axioms density_from_actual_matching

end ChainAction129
