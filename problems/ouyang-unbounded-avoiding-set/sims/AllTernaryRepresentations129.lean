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


/-!
# Literal endpoint completion after sampling multiples of three

The final sampled left vertex already has a unit-edge partner outside the
sampled residue class. Consequently it has no sampled neighbor. Adding only
a right occupation at the final sampled point creates a single diagonal edge
and preserves both matching-degree conditions. The resulting clean interval
can therefore use the fully verified arbitrary-length clean-gap theorem.

This module verifies the endpoint-completion step. It does not formalize the
run enumeration that selects the first spacing of four in a clean word.
-/

namespace EndpointCompletion129

open ChainCleanGap129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem edge_forward (A D W : Nat → Prop) (a d : Nat)
    (he : Edge A D W a d) : d ≤ a := by
  rcases he.2.2 with he | ⟨w, _, he⟩
  · omega
  · omega

/-- Every genuine sampled edge is an actual edge at three times its offset. -/
theorem scale_edge (A D W V : Nat → Prop)
    (hscale : ∀ w, V w → W (3 * w)) (a d : Nat)
    (he : Edge (fun i => A (3 * i)) (fun i => D (3 * i)) V a d) :
    Edge A D W (3 * a) (3 * d) := by
  rcases he with ⟨hA, hD, he⟩
  refine ⟨hA, hD, ?_⟩
  rcases he with he | ⟨w, hw, he⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨3 * w, hscale w hw, by omega⟩

/-- An edge using the added right occupation is necessarily the last diagonal. -/
theorem completed_edge_cases (A D W V : Nat → Prop)
    (hscale : ∀ w, V w → W (3 * w)) (n a d : Nat) (ha : a ≤ n)
    (he : Edge (fun i => A (3 * i)) (fun i => D (3 * i) ∨ i = n) V a d) :
    (a = n ∧ d = n) ∨ Edge A D W (3 * a) (3 * d) := by
  have hforward := edge_forward _ _ _ a d he
  rcases he with ⟨hA, hD, hoffset⟩
  rcases hD with hD | hlast
  · exact Or.inr (scale_edge A D W V hscale a d ⟨hA, hD, hoffset⟩)
  · exact Or.inl ⟨by omega, hlast⟩

/-- The actual off-residue unit partner forbids every genuine sampled edge. -/
theorem terminal_has_no_sampled_edge (A D W : Nat → Prop) (m n : Nat)
    (hn : 0 < n) (hbound : 3 * n ≤ m) (hm : MatchingOn A D W m)
    (hunit : Edge A D W (3 * n) (3 * n - 1)) :
    ∀ d, d ≤ n → ¬ Edge A D W (3 * n) (3 * d) := by
  intro d hd he
  have hdBound : 3 * d ≤ m := by omega
  have hunitBound : 3 * n - 1 ≤ m := by omega
  have heq := hm.1 (3 * n) (3 * d) (3 * n - 1)
    hbound hdBound hunitBound he hunit
  omega

/-- Add only the terminal right flag, and retain the literal matching property. -/
theorem endpoint_completion_matching (A D W V : Nat → Prop) (m n : Nat)
    (hn : 0 < n) (hbound : 3 * n ≤ m) (hm : MatchingOn A D W m)
    (hunit : Edge A D W (3 * n) (3 * n - 1))
    (hscale : ∀ w, V w → W (3 * w)) :
    MatchingOn (fun i => A (3 * i))
      (fun i => D (3 * i) ∨ i = n) V n := by
  have hnone := terminal_has_no_sampled_edge A D W m n hn hbound hm hunit
  constructor
  · intro a d₁ d₂ ha hd₁ hd₂ he₁ he₂
    by_cases hlast : a = n
    · have hfirst : d₁ = n := by
        rcases completed_edge_cases A D W V hscale n a d₁ ha he₁ with hh | hh
        · exact hh.2
        · exact False.elim (hnone d₁ hd₁ (by simpa only [hlast] using hh))
      have hsecond : d₂ = n := by
        rcases completed_edge_cases A D W V hscale n a d₂ ha he₂ with hh | hh
        · exact hh.2
        · exact False.elim (hnone d₂ hd₂ (by simpa only [hlast] using hh))
      omega
    · have hfirst : Edge A D W (3 * a) (3 * d₁) := by
        rcases completed_edge_cases A D W V hscale n a d₁ ha he₁ with hh | hh
        · exact False.elim (hlast hh.1)
        · exact hh
      have hsecond : Edge A D W (3 * a) (3 * d₂) := by
        rcases completed_edge_cases A D W V hscale n a d₂ ha he₂ with hh | hh
        · exact False.elim (hlast hh.1)
        · exact hh
      have heq := hm.1 (3 * a) (3 * d₁) (3 * d₂)
        (by omega) (by omega) (by omega) hfirst hsecond
      omega
  · intro d a₁ a₂ hd ha₁ ha₂ he₁ he₂
    by_cases hlast : d = n
    · have hf₁ := edge_forward _ _ _ a₁ d he₁
      have hf₂ := edge_forward _ _ _ a₂ d he₂
      omega
    · have hfirst : Edge A D W (3 * a₁) (3 * d) := by
        rcases completed_edge_cases A D W V hscale n a₁ d ha₁ he₁ with hh | hh
        · exact False.elim (hlast hh.2)
        · exact hh
      have hsecond : Edge A D W (3 * a₂) (3 * d) := by
        rcases completed_edge_cases A D W V hscale n a₂ d ha₂ he₂ with hh | hh
        · exact False.elim (hlast hh.2)
        · exact hh
      have heq := hm.2 (3 * d) (3 * a₁) (3 * a₂)
        (by omega) (by omega) (by omega) hfirst hsecond
      omega

/-- Specialization of the retained offsets to the exact shorter ternary chain. -/
theorem ternary_scale (r w : Nat) (hw : TernaryWeights r w) :
    TernaryWeights (r + 1) (3 * w) := by
  rcases hw with ⟨i, hir, hwi⟩
  refine ⟨i + 1, by omega, ?_⟩
  simp only [hwi, Nat.pow_succ, Nat.mul_comm]

/-- The completed sampled prefix has the full lower-chain separation bound. -/
theorem completed_prefix_bound (A D : Nat → Prop) (r m n : Nat)
    (hn : 0 < n) (hbound : 3 * n ≤ m)
    (hm : MatchingOn A D (TernaryWeights (r + 1)) m)
    (hc : NoHoles A D m) (hleft : A 0 ∧ D 0)
    (hunit : Edge A D (TernaryWeights (r + 1)) (3 * n) (3 * n - 1)) :
    3 ^ r ≤ n := by
  have hmatch := endpoint_completion_matching A D
    (TernaryWeights (r + 1)) (TernaryWeights r) m n hn hbound hm hunit
    (ternary_scale r)
  have hcover : NoHoles (fun i => A (3 * i))
      (fun i => D (3 * i) ∨ i = n) n := by
    intro i hi
    rcases hc (3 * i) (by omega) with hA | hD
    · exact Or.inl hA
    · exact Or.inr (Or.inl hD)
  have hstart : (fun i => A (3 * i)) 0 ∧
      (fun i => D (3 * i) ∨ i = n) 0 := by
    exact ⟨by simpa using hleft.1, Or.inl (by simpa using hleft.2)⟩
  have hend : (fun i => A (3 * i)) n ∧
      (fun i => D (3 * i) ∨ i = n) n :=
    ⟨hunit.1, Or.inr rfl⟩
  exact ternary_clean_gap (fun i => A (3 * i))
    (fun i => D (3 * i) ∨ i = n) r n hn hmatch hcover hstart hend

#print axioms endpoint_completion_matching
#print axioms completed_prefix_bound

end EndpointCompletion129


namespace UnitPositions129

open ChainCleanGap129 EndpointCompletion129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- Three consecutive right occupations propagate to the right endpoint and
contradict its left occupation. This includes a triple ending at the endpoint. -/
theorem no_three_right (A D W : Nat → Prop) (m : Nat)
    (hm : MatchingOn A D W m) (hc : NoHoles A D m)
    (h1 : W 1) (h3 : W 3) (hright : A m)
    (a : Nat) (habound : a + 2 ≤ m) :
    ¬ (D a ∧ D (a + 1) ∧ D (a + 2)) := by
  intro hbase
  have hprop : ∀ n : Nat, a + n + 2 ≤ m →
      D (a + n) ∧ D (a + n + 1) ∧ D (a + n + 2) := by
    intro n
    induction n with
    | zero => intro _; simpa using hbase
    | succ n ih =>
      intro hb
      have hold := ih (by omega)
      have hnot : ¬ A (a + n + 3) := by
        intro hA
        have heq := hm.1 (a + n + 3) (a + n) (a + n + 2)
          (by omega) (by omega) (by omega)
          ⟨hA, hold.1, Or.inr ⟨3, h3, by omega⟩⟩
          ⟨hA, hold.2.2, Or.inr ⟨1, h1, by omega⟩⟩
        omega
      have hnew : D (a + n + 3) := by
        rcases hc (a + n + 3) (by omega) with hA | hD
        · exact False.elim (hnot hA)
        · exact hD
      simpa only [Nat.add_assoc] using And.intro hold.2.1 (And.intro hold.2.2 hnew)
  have hend := hprop (m - a - 2) (by omega)
  have heqprev : a + (m - a - 2) + 1 = m - 1 := by omega
  have heqlast : a + (m - a - 2) + 2 = m := by omega
  have hprev : D (m - 1) := by simpa only [heqprev] using hend.2.1
  have hlast : D m := by simpa only [heqlast] using hend.2.2
  have heq := hm.1 m (m - 1) m (Nat.le_refl _) (by omega) (Nat.le_refl _)
    ⟨hright, hprev, Or.inr ⟨1, h1, by omega⟩⟩
    ⟨hright, hlast, Or.inl rfl⟩
  omega

/-- A covered finite interval going from right occupation to left occupation
has at least one adjacent right-to-left transition. -/
theorem some_unit_transition (A D : Nat → Prop) (m : Nat)
    (hmpos : 0 < m) (hc : NoHoles A D m) (hstart : D 0) (hend : A m) :
    ∃ u : Nat, u < m ∧ A (u + 1) ∧ D u := by
  induction m generalizing A D with
  | zero => omega
  | succ m ih =>
    by_cases hA : A 1
    · exact ⟨0, by omega, hA, hstart⟩
    · have hD : D 1 := by
        rcases hc 1 (by omega) with hh | hh
        · exact False.elim (hA hh)
        · exact hh
      by_cases hz : m = 0
      · subst m
        exact False.elim (hA hend)
      · have hcover : NoHoles (fun i => A (i + 1)) (fun i => D (i + 1)) m := by
          intro i hi
          exact hc (i + 1) (by omega)
        rcases ih (fun i => A (i + 1)) (fun i => D (i + 1))
          (by omega) hcover hD hend with ⟨u, hu, hAu, hDu⟩
        exact ⟨u + 1, by omega, hAu, hDu⟩

theorem one_weight (r : Nat) : TernaryWeights (r + 1) 1 :=
  ⟨0, by omega, by decide⟩

theorem three_weight (r : Nat) (hr : 0 < r) : TernaryWeights (r + 1) 3 :=
  ⟨1, by omega, by decide⟩

/-- The first unit edge is forced by the initial center and absence of DDD. -/
theorem first_unit (A D : Nat → Prop) (r m : Nat) (hr : 0 < r)
    (hm : MatchingOn A D (TernaryWeights (r + 1)) m)
    (hc : NoHoles A D m) (hleft : A 0 ∧ D 0) (hright : A m ∧ D m)
    (hm3 : 3 ≤ m) :
    Edge A D (TernaryWeights (r + 1)) 2 1 := by
  have h1 := one_weight r
  have h3 := three_weight r hr
  have force (s : Nat) (hs : TernaryWeights (r + 1) s)
      (hpos : 0 < s) (hsm : s ≤ m) : D s := by
    have hp := left_subset_propagation A D (TernaryWeights (r + 1)) m
      hm hc hleft [s] (by simp)
      (by intro w hw; have heq : w = s := by simpa using hw
          subst w; exact ⟨hs, hpos⟩)
      (by simp) (by simpa using hsm)
    simpa using hp.1
  have hD1 := force 1 h1 (by decide) (by omega)
  have hD3 := force 3 h3 (by decide) hm3
  have hnotD2 : ¬ D 2 := by
    intro hD2
    exact no_three_right A D (TernaryWeights (r + 1)) m hm hc h1 h3 hright.1
      1 hm3 ⟨hD1, hD2, hD3⟩
  have hA2 : A 2 := by
    rcases hc 2 (by omega) with hA | hD
    · exact hA
    · exact False.elim (hnotD2 hD)
  exact ⟨hA2, hD1, Or.inr ⟨1, h1, by decide⟩⟩

/-- A unit edge forces a right occupation three places after its right endpoint. -/
theorem unit_forces_right (A D W : Nat → Prop) (m u : Nat)
    (hm : MatchingOn A D W m) (hc : NoHoles A D m) (h3 : W 3)
    (hu : u + 3 ≤ m) (he : Edge A D W (u + 1) u) : D (u + 3) := by
  have hnot : ¬ A (u + 3) := by
    intro hA
    have heq := hm.2 u (u + 1) (u + 3) (by omega) (by omega) hu he
      ⟨hA, he.2.1, Or.inr ⟨3, h3, rfl⟩⟩
    omega
  rcases hc (u + 3) hu with hA | hD
  · exact False.elim (hnot hA)
  · exact hD

/-- Until the final possible boundary, unit edges occupy a fixed residue class. -/
theorem forced_unit_prefix (A D : Nat → Prop) (r m : Nat) (hr : 0 < r)
    (hm : MatchingOn A D (TernaryWeights (r + 1)) m)
    (hc : NoHoles A D m) (hleft : A 0 ∧ D 0) (hright : A m ∧ D m)
    (hsize : 3 * (3 ^ r) ≤ m) :
    ∀ j : Nat, j + 1 < 3 ^ r →
      Edge A D (TernaryWeights (r + 1)) (3 * j + 2) (3 * j + 1) := by
  intro j
  induction j with
  | zero =>
    intro _
    have hp := TernaryCover129.three_pow_positive r
    exact first_unit A D r m hr hm hc hleft hright (by omega)
  | succ j ih =>
    intro hj
    have hprevious := ih (by omega)
    have h3 := three_weight r hr
    have h1 := one_weight r
    have hd : D (3 * j + 4) := by
      have hh := unit_forces_right A D (TernaryWeights (r + 1)) m (3 * j + 1)
        hm hc h3 (by omega) (by simpa only [Nat.add_assoc] using hprevious)
      simpa only [Nat.add_assoc] using hh
    have ha : A (3 * j + 5) := by
      by_cases hh : A (3 * j + 5)
      · exact hh
      · have hdnext : D (3 * j + 5) := by
          rcases hc (3 * j + 5) (by omega) with hA | hD
          · exact False.elim (hh hA)
          · exact hD
        have hnotlast : ¬ D (3 * j + 6) := by
          intro hD
          exact no_three_right A D (TernaryWeights (r + 1)) m hm hc h1 h3
            hright.1 (3 * j + 4) (by omega) ⟨hd, hdnext, hD⟩
        have halast : A (3 * j + 6) := by
          rcases hc (3 * j + 6) (by omega) with hA | hD
          · exact hA
          · exact False.elim (hnotlast hD)
        have he : Edge A D (TernaryWeights (r + 1))
            (3 * (j + 2)) (3 * (j + 2) - 1) := by
          have heA : 3 * (j + 2) = 3 * j + 6 := by omega
          have heD : 3 * (j + 2) - 1 = 3 * j + 5 := by omega
          refine ⟨by simpa only [heA] using halast,
            by simpa only [heD] using hdnext, Or.inr ⟨1, h1, by omega⟩⟩
        have hbound := completed_prefix_bound A D r m (j + 2) (by omega)
          (by omega) hm hc hleft he
        omega
    have he : Edge A D (TernaryWeights (r + 1)) (3 * j + 5) (3 * j + 4) :=
      ⟨ha, hd, Or.inr ⟨1, h1, by omega⟩⟩
    have heA : 3 * (j + 1) + 2 = 3 * j + 5 := by omega
    have heD : 3 * (j + 1) + 1 = 3 * j + 4 := by omega
    simpa only [heA, heD] using he

/-- A reverse list of the first n canonical unit-edge right positions. -/
def prefixPositions : Nat → List Nat
  | 0 => []
  | n + 1 => (3 * n + 1) :: prefixPositions n

theorem prefixPositions_length (n : Nat) : (prefixPositions n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [prefixPositions, List.length_cons, ih]

theorem prefixPositions_member (n u : Nat) (hu : u ∈ prefixPositions n) :
    ∃ j : Nat, j < n ∧ u = 3 * j + 1 := by
  induction n with
  | zero => simp [prefixPositions] at hu
  | succ n ih =>
    rcases List.mem_cons.mp hu with heq | hmem
    · exact ⟨n, by omega, heq⟩
    · rcases ih hmem with ⟨j, hj, heq⟩
      exact ⟨j, by omega, heq⟩

theorem prefixPositions_nodup (n : Nat) : (prefixPositions n).Nodup := by
  induction n with
  | zero => simp [prefixPositions]
  | succ n ih =>
    simp only [prefixPositions, List.nodup_cons]
    refine ⟨?_, ih⟩
    intro hmem
    rcases prefixPositions_member n (3 * n + 1) hmem with ⟨j, hj, heq⟩
    omega

/-- Every clean ternary-chain interval contains the asserted number of actual,
distinct unit edges. The witness is a literal list of right endpoint positions. -/
theorem unit_positions (A D : Nat → Prop) (r m : Nat)
    (hmpos : 0 < m) (hm : MatchingOn A D (TernaryWeights (r + 1)) m)
    (hc : NoHoles A D m) (hleft : A 0 ∧ D 0) (hright : A m ∧ D m) :
    ∃ us : List Nat, us.Nodup ∧ us.length = 3 ^ r ∧
      ∀ u, u ∈ us → u < m ∧ Edge A D (TernaryWeights (r + 1)) (u + 1) u := by
  by_cases hr0 : r = 0
  · subst r
    rcases some_unit_transition A D m hmpos hc hleft.2 hright.1 with
      ⟨u, hu, hA, hD⟩
    refine ⟨[u], by simp, by simp, ?_⟩
    intro v hv
    have heq : v = u := by simpa using hv
    subst v
    exact ⟨hu, hA, hD, Or.inr ⟨1, one_weight 0, rfl⟩⟩
  · have hr : 0 < r := by omega
    let q : Nat := 3 ^ r
    have hq3 : 3 ≤ q := by
      dsimp [q]
      cases r with
      | zero => omega
      | succ s =>
        simp only [Nat.pow_succ]
        have hp := TernaryCover129.three_pow_positive s
        omega
    have hlength := ternary_clean_gap A D (r + 1) m hmpos hm hc hleft hright
    have hsize : 3 * q ≤ m := by
      simpa only [q, Nat.pow_succ, Nat.mul_comm] using hlength
    have hpref := forced_unit_prefix A D r m hr hm hc hleft hright hsize
    have hprevious := hpref (q - 2) (by omega)
    have h3 := three_weight r hr
    have h1 := one_weight r
    have hd : D (3 * q - 2) := by
      have hh := unit_forces_right A D (TernaryWeights (r + 1)) m
        (3 * (q - 2) + 1) hm hc h3 (by omega)
        (by simpa only [Nat.add_assoc] using hprevious)
      have heq : 3 * (q - 2) + 1 + 3 = 3 * q - 2 := by omega
      simpa only [heq] using hh
    have hlast : ∃ v : Nat, 3 * q - 2 ≤ v ∧ v < m ∧
        Edge A D (TernaryWeights (r + 1)) (v + 1) v := by
      by_cases hA : A (3 * q - 1)
      · refine ⟨3 * q - 2, by omega, by omega, ?_⟩
        exact ⟨by simpa only [show 3 * q - 2 + 1 = 3 * q - 1 by omega] using hA,
          hd, Or.inr ⟨1, h1, rfl⟩⟩
      · have hdnext : D (3 * q - 1) := by
          rcases hc (3 * q - 1) (by omega) with hh | hh
          · exact False.elim (hA hh)
          · exact hh
        have hnotlast : ¬ D (3 * q) := by
          intro hD
          have heq1 : 3 * q - 2 + 1 = 3 * q - 1 := by omega
          have heq2 : 3 * q - 2 + 2 = 3 * q := by omega
          exact no_three_right A D (TernaryWeights (r + 1)) m hm hc h1 h3
            hright.1 (3 * q - 2) (by omega)
            ⟨hd, by simpa only [heq1] using hdnext, by simpa only [heq2] using hD⟩
        have halast : A (3 * q) := by
          rcases hc (3 * q) hsize with hh | hh
          · exact hh
          · exact False.elim (hnotlast hh)
        refine ⟨3 * q - 1, by omega, by omega, ?_⟩
        exact ⟨by simpa only [show 3 * q - 1 + 1 = 3 * q by omega] using halast,
          hdnext, Or.inr ⟨1, h1, rfl⟩⟩
    rcases hlast with ⟨v, hvlarge, hvm, hvedge⟩
    have hfresh : v ∉ prefixPositions (q - 1) := by
      intro hmem
      rcases prefixPositions_member (q - 1) v hmem with ⟨j, hj, heq⟩
      omega
    refine ⟨v :: prefixPositions (q - 1), ?_, ?_, ?_⟩
    · exact List.nodup_cons.mpr ⟨hfresh, prefixPositions_nodup (q - 1)⟩
    · simp only [List.length_cons, prefixPositions_length]
      change q - 1 + 1 = q
      omega
    · intro u hu
      rcases List.mem_cons.mp hu with heq | hmem
      · subst u
        exact ⟨hvm, hvedge⟩
      · rcases prefixPositions_member (q - 1) u hmem with ⟨j, hj, heq⟩
        have he := hpref j (by omega)
        subst u
        exact ⟨by omega, by simpa only [Nat.add_assoc] using he⟩

#print axioms no_three_right
#print axioms forced_unit_prefix
#print axioms unit_positions

end UnitPositions129


namespace UnitCount129

open ChainCleanGap129

/-- A covered interval from a right occupation to a later left occupation has
an actual neighboring right-left transition. -/
theorem unit_transition_exists (A D : Nat → Prop) (m : Nat) :
    0 < m → NoHoles A D m → D 0 → A m →
      ∃ u, u < m ∧ D u ∧ A (u + 1) := by
  classical
  induction m with
  | zero => intro hm; omega
  | succ n ih =>
    intro hm hc hD0 hAend
    by_cases hDn : D n
    · exact ⟨n, by omega, hDn, hAend⟩
    · have hAn : A n := by
        rcases hc n (by omega) with hA | hD
        · exact hA
        · exact False.elim (hDn hD)
      have hn : 0 < n := by
        by_cases hn0 : n = 0
        · subst n
          exact False.elim (hDn hD0)
        · omega
      have hcn : NoHoles A D n := by
        intro x hx
        exact hc x (by omega)
      rcases ih hn hcn hD0 hAn with ⟨u, hu, hDu, hAu⟩
      exact ⟨u, by omega, hDu, hAu⟩

/-- The literal number of occupied unit edges within an interval. -/
def unitCount (A D : Nat → Bool) (m : Nat) : Nat :=
  ((List.range m).filter (fun u => D u && A (u + 1))).length

/-- An explicit duplicate-free list of actual unit edges is bounded by the
ordinary filtered-range incidence count. -/
theorem unit_count_of_edges (A D : Nat → Bool) (W : Nat → Prop)
    (m : Nat) (us : List Nat) (hnd : us.Nodup)
    (hedges : ∀ u, u ∈ us → u < m ∧
      Edge (fun i => A i = true) (fun i => D i = true) W (u + 1) u) :
    us.length ≤ unitCount A D m := by
  apply hnd.length_le_of_subset
  intro u hu
  have he := hedges u hu
  apply List.mem_filter.mpr
  refine ⟨List.mem_range.mpr he.1, ?_⟩
  rw [he.2.1, he.2.2.1]
  rfl

#print axioms unit_transition_exists
#print axioms unit_count_of_edges

end UnitCount129


namespace UnitCount129

open ChainCleanGap129

/-- The uniform all-chain descent bound in the literal filtered-range edge count.
The interval may contain further centers; arbitrary length and chain size are allowed. -/
theorem clean_unit_count (A D : Nat → Bool) (r m : Nat)
    (hmpos : 0 < m)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights (r + 1)) m)
    (hc : NoHoles (fun i => A i = true) (fun i => D i = true) m)
    (hleft : A 0 = true ∧ D 0 = true) (hright : A m = true ∧ D m = true) :
    3 ^ r ≤ ((List.range m).filter (fun u => D u && A (u + 1))).length := by
  rcases UnitPositions129.unit_positions (fun i => A i = true) (fun i => D i = true)
      r m hmpos hm hc hleft hright with ⟨us, hnd, hlen, hedges⟩
  have hcount := unit_count_of_edges A D (TernaryWeights (r + 1)) m us hnd hedges
  simpa only [hlen, unitCount] using hcount

#print axioms clean_unit_count

end UnitCount129


namespace ChainRepresentation129

open ChainCleanGap129 ChainWindow129

/-- Count actual unit edges by their starting right coordinates. -/
def unitPrefix (A D : Nat → Bool) (n : Nat) : Nat :=
  countTrue (fun u => D u && A (u + 1)) n

theorem countTrue_shift (B : Nat → Bool) (j n : Nat) :
    countTrue B (j + n) = countTrue B j + countTrue (fun i => B (j + i)) n := by
  induction n with
  | zero => simp [countTrue]
  | succ n ih =>
    change countTrue B (j + n) + (if B (j + n) then 1 else 0) =
      countTrue B j + (countTrue (fun i => B (j + i)) n + (if B (j + n) then 1 else 0))
    omega

theorem countTrue_mono (B : Nat → Bool) {a b : Nat} (hab : a ≤ b) :
    countTrue B a ≤ countTrue B b := by
  have h := countTrue_shift B a (b - a)
  have he : a + (b - a) = b := by omega
  rw [he] at h
  omega

theorem unitPrefix_mono (A D : Nat → Bool) {a b : Nat} (hab : a ≤ b) :
    unitPrefix A D a ≤ unitPrefix A D b :=
  countTrue_mono (fun u => D u && A (u + 1)) hab

theorem unitPrefix_shift (A D : Nat → Bool) (j n : Nat) :
    unitPrefix A D (j + n) = unitPrefix A D j +
      unitPrefix (fun i => A (j + i)) (fun i => D (j + i)) n := by
  simpa only [unitPrefix, Nat.add_assoc] using
    countTrue_shift (fun u => D u && A (u + 1)) j n

theorem countTrue_eq_filter_range (B : Nat → Bool) (n : Nat) :
    countTrue B n = ((List.range n).filter B).length := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.range_succ, List.filter_append, List.length_append]
    cases hB : B n <;> simp [countTrue, hB, ih]

theorem unitPrefix_eq_range (A D : Nat → Bool) (n : Nat) :
    unitPrefix A D n = ((List.range n).filter (fun u => D u && A (u + 1))).length :=
  countTrue_eq_filter_range (fun u => D u && A (u + 1)) n

/-- A covered positive center interval pays at least the full uniform unit-edge
cost; the endpoint-completion proof supplies the cost rather than a hypothesis. -/
theorem shifted_clean_unit_count (A D : Nat → Bool) (r M j n : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights (r + 1)) M)
    (hjn : j < n) (hn : n ≤ M)
    (hjcenter : A j = true ∧ D j = true) (hncenter : A n = true ∧ D n = true)
    (hc : ∀ k, j ≤ k → k ≤ n → A k = true ∨ D k = true) :
    3 ^ r + unitPrefix A D j ≤ unitPrefix A D n := by
  have hms := ChainWindow129.shifted_matching
    (fun i => A i = true) (fun i => D i = true) (TernaryWeights (r + 1))
    M j (n - j) (by omega) hm
  have hcs : NoHoles (fun i => A (j + i) = true)
      (fun i => D (j + i) = true) (n - j) := by
    intro i hi
    exact hc (j + i) (by omega) (by omega)
  have hl : A (j + 0) = true ∧ D (j + 0) = true := by simpa using hjcenter
  have he : j + (n - j) = n := by omega
  have hr : A (j + (n - j)) = true ∧ D (j + (n - j)) = true := by
    simpa only [he] using hncenter
  have hlocal := UnitCount129.clean_unit_count
    (fun i => A (j + i)) (fun i => D (j + i)) r (n - j)
    (by omega) hms hcs hl hr
  rw [← unitPrefix_eq_range (fun i => A (j + i)) (fun i => D (j + i)) (n - j)] at hlocal
  have hsum := unitPrefix_shift A D j (n - j)
  rw [he] at hsum
  omega

#print axioms countTrue_shift
#print axioms unitPrefix_shift
#print axioms unitPrefix_eq_range
#print axioms shifted_clean_unit_count

end ChainRepresentation129


namespace ChainRepresentation129

open ChainCleanGap129 ChainWindow129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-!
The unit counter at length n counts the n starts 0,...,n-1, and therefore may
include one edge crossing the boundary of the n occupied sites. This is
intentional: the extra nonnegative edge only weakens the local bound, and
exactly n translated edge counts occur when windows are averaged globally.
-/

/-- Surplus already paid for by unit edges, or a single unspent center with a
hole-free suffix. A later center pays the previous credit by a clean gap. -/
theorem representation_prefix_invariant (A D : Nat → Bool) (r M : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights (r + 1)) M) (n : Nat) :
    n ≤ M + 1 →
      ((3 ^ r : Nat) : Int) * prefixSurplus A D n ≤ (unitPrefix A D n : Int) ∨
      (∃ j : Nat, j < n ∧ A j = true ∧ D j = true ∧
        (∀ k : Nat, j ≤ k → k < n → A k = true ∨ D k = true) ∧
        ((3 ^ r : Nat) : Int) * prefixSurplus A D n ≤
          (unitPrefix A D j : Int) + ((3 ^ r : Nat) : Int)) := by
  induction n with
  | zero =>
    intro _
    left
    simp [prefixSurplus, unitPrefix, countTrue]
  | succ n ih =>
    intro hn
    have hi := ih (by omega)
    have hW : (0 : Int) ≤ ((3 ^ r : Nat) : Int) := Int.natCast_nonneg (3 ^ r)
    have hmonoNat := unitPrefix_mono A D (a := n) (b := n + 1) (by omega)
    have hmono : (unitPrefix A D n : Int) ≤ (unitPrefix A D (n + 1) : Int) := by
      omega
    cases hA : A n <;> cases hD : D n
    · have he : prefixSurplus A D (n + 1) = prefixSurplus A D n - 1 := by
        simp [prefixSurplus, weight, hA, hD] <;> omega
      left
      rw [he, Int.mul_sub, Int.mul_one]
      rcases hi with hs | ⟨j, hj, hjA, hjD, hcov, hs⟩
      · omega
      · have hjmon := unitPrefix_mono A D (a := j) (b := n + 1) (by omega)
        have hjmonInt : (unitPrefix A D j : Int) ≤ (unitPrefix A D (n + 1) : Int) := by
          omega
        omega
    · have he : prefixSurplus A D (n + 1) = prefixSurplus A D n := by
        simp [prefixSurplus, weight, hA, hD]
      rcases hi with hs | ⟨j, hj, hjA, hjD, hcov, hs⟩
      · left
        rw [he]
        omega
      · right
        refine ⟨j, by omega, hjA, hjD, ?_, ?_⟩
        · intro k hjk hkn
          by_cases hkn0 : k < n
          · exact hcov k hjk hkn0
          · have hk : k = n := by omega
            subst k
            exact Or.inr hD
        · simpa only [he] using hs
    · have he : prefixSurplus A D (n + 1) = prefixSurplus A D n := by
        simp [prefixSurplus, weight, hA, hD]
      rcases hi with hs | ⟨j, hj, hjA, hjD, hcov, hs⟩
      · left
        rw [he]
        omega
      · right
        refine ⟨j, by omega, hjA, hjD, ?_, ?_⟩
        · intro k hjk hkn
          by_cases hkn0 : k < n
          · exact hcov k hjk hkn0
          · have hk : k = n := by omega
            subst k
            exact Or.inl hA
        · simpa only [he] using hs
    · have he : prefixSurplus A D (n + 1) = prefixSurplus A D n + 1 := by
        simp [prefixSurplus, weight, hA, hD]
      right
      refine ⟨n, by omega, hA, hD, ?_, ?_⟩
      · intro k hnk hkn
        have hk : k = n := by omega
        subst k
        exact Or.inl hA
      · rw [he, Int.mul_add, Int.mul_one]
        rcases hi with hs | ⟨j, hj, hjA, hjD, hcov, hs⟩
        · omega
        · have hcover : ∀ k : Nat, j ≤ k → k ≤ n → A k = true ∨ D k = true := by
            intro k hjk hkn
            by_cases hkn0 : k < n
            · exact hcov k hjk hkn0
            · have hk : k = n := by omega
              subst k
              exact Or.inl hA
          have hgap := shifted_clean_unit_count A D r M j n hm hj (by omega)
            ⟨hjA, hjD⟩ ⟨hA, hD⟩ hcover
          have hgapInt : ((3 ^ r : Nat) : Int) + (unitPrefix A D j : Int) ≤
              (unitPrefix A D n : Int) := by omega
          omega

/-- Arbitrary holes cost at most one unit of center credit each. The sole
remaining boundary credit is precisely one, independently of window length. -/
theorem representation_prefix_bound (A D : Nat → Bool) (r M n : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights (r + 1)) M) (hn : n ≤ M + 1) :
    ((3 ^ r : Nat) : Int) * (prefixSurplus A D n - 1) ≤
      (unitPrefix A D n : Int) := by
  have hi := representation_prefix_invariant A D r M hm n hn
  have hW : (0 : Int) ≤ ((3 ^ r : Nat) : Int) := Int.natCast_nonneg (3 ^ r)
  rw [Int.mul_sub, Int.mul_one]
  rcases hi with hs | ⟨j, hj, hjA, hjD, hcov, hs⟩
  · omega
  · have hmonoNat := unitPrefix_mono A D (a := j) (b := n) (by omega)
    have hmono : (unitPrefix A D j : Int) ≤ (unitPrefix A D n : Int) := by omega
    omega

/-- The same weighted bound in literal occupancy and unit-edge counters. -/
theorem weighted_window_count (A D : Nat → Bool) (r M n : Nat)
    (hm : MatchingOn (fun i => A i = true) (fun i => D i = true)
      (TernaryWeights (r + 1)) M) (hn : n ≤ M + 1) :
    ((3 ^ r : Nat) : Int) *
      ((countTrue A n : Int) + (countTrue D n : Int) - (n : Int) - 1) ≤
      (unitPrefix A D n : Int) := by
  have h := representation_prefix_bound A D r M n hm hn
  rw [prefixSurplus_eq_counts] at h
  exact h

#print axioms representation_prefix_invariant
#print axioms representation_prefix_bound
#print axioms weighted_window_count

end ChainRepresentation129


namespace ChainRepresentation129

open ChainCleanGap129 ChainWindow129 ChainAverage129 ChainAction129

universe u

/-- The actual indicator of a unit-label representation at a physical right vertex. -/
def unitIndicator {α : Type u} (T : α → α) (A D : α → Bool) (x : α) : Int :=
  if D x && A (T x) then 1 else 0

theorem step_successor {α : Type u} (T : α → α) (n : Nat) (x : α) :
    step T (n + 1) x = T (step T n x) := by
  calc
    step T (n + 1) x = step T (1 + n) x :=
      congrArg (fun k => step T k x) (by omega)
    _ = step T 1 (step T n x) := step_add T 1 n x
    _ = T (step T n x) := rfl

theorem isum_map_sub {α : Type u} (xs : List α) (f g : α → Int) :
    isum (xs.map (fun x => f x - g x)) = isum (xs.map f) - isum (xs.map g) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum, ih]
    omega

theorem isum_map_mul {α : Type u} (xs : List α) (f : α → Int) (a : Int) :
    isum (xs.map (fun x => a * f x)) = a * isum (xs.map f) := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih => simp only [List.map_cons, isum, ih, Int.mul_add]

/-- Exact averaging of actual unit-edge indicators, including the boundary start. -/
theorem unit_average {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (hshift : (xs.map T).Perm xs) (n : Nat) :
    isum (xs.map (fun x => (unitPrefix
      (fun i => A (step T i x)) (fun i => D (step T i x)) n : Int))) =
    (n : Int) * isum (xs.map (unitIndicator T A D)) := by
  induction n with
  | zero =>
    simp only [unitPrefix, countTrue, Int.ofNat_zero, Int.zero_mul]
    exact isum_zeros xs
  | succ n ih =>
    have hp : ∀ x : α,
        (unitPrefix (fun i => A (step T i x))
          (fun i => D (step T i x)) (n + 1) : Int) =
        (unitPrefix (fun i => A (step T i x))
          (fun i => D (step T i x)) n : Int) + unitIndicator T A D (step T n x) := by
      intro x
      simp only [unitPrefix, countTrue, Int.natCast_add, step_successor]
      cases hB : D (step T n x) && A (T (step T n x)) <;>
        simp [unitIndicator, hB]
    have hmap := congrArg (fun f : α → Int => isum (xs.map f)) (funext hp)
    rw [hmap, isum_map_add, ih, sum_iter hshift (unitIndicator T A D) n]
    have hn : ((n + 1 : Nat) : Int) = (n : Int) + 1 := by omega
    rw [hn, Int.add_mul, Int.one_mul]

/-- Rearrangement of the exact averaged local inequality. -/
theorem average_rearrange (W L delta R N : Int)
    (h : W * (L * delta - N) ≤ L * R) :
    L * (W * delta - R) ≤ W * N := by
  have he : L * (W * delta - R) = W * (L * delta - N) - L * R + W * N := by
    grind
  rw [he]
  omega

/-- The boundary credit disappears by choosing one explicit sufficiently long
integer window. No limiting or unproved asymptotic argument is used. -/
theorem integer_window_limit (W N : Nat) (delta R : Int)
    (h : ∀ L : Nat, 0 < L →
      (L : Int) * ((W : Int) * delta - R) ≤ (W : Int) * (N : Int)) :
    (W : Int) * delta ≤ R := by
  let L : Nat := W * N + 1
  have hLpos : 0 < L := by dsimp [L]; omega
  have hbound := h L hLpos
  by_cases hgoal : (W : Int) * delta ≤ R
  · exact hgoal
  · have hgap : (1 : Int) ≤ (W : Int) * delta - R := by omega
    have hprod := Int.mul_le_mul_of_nonneg_left hgap (show (0 : Int) ≤ (L : Int) by omega)
    have hL : (L : Int) = (W : Int) * (N : Int) + 1 := by
      simp [L, Int.natCast_add, Int.natCast_mul]
    simp only [Int.mul_one] at hprod
    omega

/-- Every length window obeys the weighted inequality, from the literal physical
matching and distinct labels; all wraparound is handled by the window pullback. -/
theorem averaged_representation_window {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (r : Nat) (hshift : (xs.map T).Perm xs)
    (hm : ActionMatching T A D (r + 1)) (hl : DistinctLabels T (r + 1))
    (L : Nat) (hL : 0 < L) :
    (L : Int) *
      (((3 ^ r : Nat) : Int) * isum (xs.map (fun x => weight (A x) (D x))) -
        isum (xs.map (unitIndicator T A D))) ≤
      ((3 ^ r : Nat) : Int) * (xs.length : Int) := by
  have hp : ∀ x ∈ xs,
      ((3 ^ r : Nat) : Int) * (prefixSurplus
        (fun i => A (step T i x)) (fun i => D (step T i x)) L - 1) ≤
      (unitPrefix (fun i => A (step T i x)) (fun i => D (step T i x)) L : Int) := by
    intro x hx
    exact representation_prefix_bound
      (fun i => A (step T i x)) (fun i => D (step T i x)) r (L - 1) L
      (action_window_matching T A D (r + 1) hm hl x (L - 1)) (by omega)
  have hs := isum_map_mono xs
    (fun x => ((3 ^ r : Nat) : Int) * (prefixSurplus
      (fun i => A (step T i x)) (fun i => D (step T i x)) L - 1))
    (fun x => (unitPrefix
      (fun i => A (step T i x)) (fun i => D (step T i x)) L : Int)) hp
  rw [isum_map_mul, isum_map_sub, prefix_average xs T A D hshift L, isum_ones,
    unit_average xs T A D hshift L] at hs
  simp only [Int.ofNat_eq_natCast] at hs
  exact average_rearrange _ _ _ _ _ hs

theorem indicator_sum_eq_count {α : Type u} (xs : List α) (B : α → Bool) :
    isum (xs.map (fun x => (if B x then (1 : Int) else 0))) =
      ((xs.filter B).length : Int) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, isum]
    rw [ih]
    cases hB : B x <;> simp [hB] <;> omega

/-- The sharp all-chain first-label representation theorem in actual finite-list
occupancy and representation counts, for arbitrary holes and arbitrary periods. -/
theorem unit_representation_global {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (r : Nat) (hshift : (xs.map T).Perm xs)
    (hm : ActionMatching T A D (r + 1)) (hl : DistinctLabels T (r + 1)) :
    ((3 ^ r : Nat) : Int) *
      (((xs.filter A).length : Int) + ((xs.filter D).length : Int) - (xs.length : Int)) ≤
      ((xs.filter (fun x => D x && A (T x))).length : Int) := by
  let delta : Int := isum (xs.map (fun x => weight (A x) (D x)))
  let R : Int := isum (xs.map (unitIndicator T A D))
  have hall : ∀ L : Nat, 0 < L →
      (L : Int) * (((3 ^ r : Nat) : Int) * delta - R) ≤
        ((3 ^ r : Nat) : Int) * (xs.length : Int) := by
    intro L hL
    exact averaged_representation_window xs T A D r hshift hm hl L hL
  have h := integer_window_limit (3 ^ r) xs.length delta R hall
  have hd : delta = ((xs.filter A).length : Int) + ((xs.filter D).length : Int) -
      (xs.length : Int) := by
    dsimp [delta]
    simpa only [Int.ofNat_eq_natCast] using surplus_eq_occupancy xs A D
  have hr : R = ((xs.filter (fun x => D x && A (T x))).length : Int) := by
    exact indicator_sum_eq_count xs (fun x => D x && A (T x))
  simpa only [hd, hr] using h

#print axioms unit_average
#print axioms integer_window_limit
#print axioms averaged_representation_window
#print axioms unit_representation_global

end ChainRepresentation129


namespace ChainRepresentation129

open ChainCleanGap129 ChainWindow129 ChainAverage129 ChainAction129

universe u

/-- Iterating a fixed translation block multiplies the integer offset. -/
theorem step_iterate_mul {α : Type u} (T : α → α) (k n : Nat) (x : α) :
    step (step T k) n x = step T (k * n) x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    change step (step T k) n (step T k x) = _
    rw [ih]
    symm
    simpa only [Nat.mul_succ] using step_add T (k * n) k x

/-- Retaining a consecutive tail of the ternary chain preserves its actual labels. -/
theorem scaled_allowed_label (R j n w : Nat) (hbound : j + n ≤ R)
    (hw : AllowedLabel n w) : AllowedLabel R (3 ^ j * w) := by
  rcases hw with hw | ⟨i, hin, hwi⟩
  · exact Or.inl (by simp [hw])
  · refine Or.inr ⟨j + i, by omega, ?_⟩
    rw [hwi]
    exact (Nat.pow_add 3 j i).symm

theorem retained_action_edge {α : Type u} (T : α → α) (A D : α → Bool)
    (R j n : Nat) (hbound : j + n ≤ R) (a d : α)
    (he : ActionEdge (step T (3 ^ j)) A D n a d) :
    ActionEdge T A D R a d := by
  rcases he with ⟨hA, hD, w, hw, he⟩
  exact ⟨hA, hD, 3 ^ j * w, scaled_allowed_label R j n w hbound hw,
    he.trans (step_iterate_mul T (3 ^ j) w d)⟩

theorem retained_action_matching {α : Type u} (T : α → α) (A D : α → Bool)
    (R j n : Nat) (hbound : j + n ≤ R) (hm : ActionMatching T A D R) :
    ActionMatching (step T (3 ^ j)) A D n := by
  constructor
  · intro a d₁ d₂ he₁ he₂
    exact hm.1 a d₁ d₂
      (retained_action_edge T A D R j n hbound a d₁ he₁)
      (retained_action_edge T A D R j n hbound a d₂ he₂)
  · intro d a₁ a₂ he₁ he₂
    exact hm.2 d a₁ a₂
      (retained_action_edge T A D R j n hbound a₁ d he₁)
      (retained_action_edge T A D R j n hbound a₂ d he₂)

theorem retained_distinct_labels {α : Type u} (T : α → α)
    (R j n : Nat) (hbound : j + n ≤ R) (hl : DistinctLabels T R) :
    DistinctLabels (step T (3 ^ j)) n := by
  intro x a b ha hb he
  have hscaled : step T (3 ^ j * a) x = step T (3 ^ j * b) x := by
    simpa only [step_iterate_mul] using he
  have hab := hl x (3 ^ j * a) (3 ^ j * b)
    (scaled_allowed_label R j n a hbound ha)
    (scaled_allowed_label R j n b hbound hb) hscaled
  exact Nat.mul_left_cancel (TernaryCover129.three_pow_positive j) hab

theorem iterated_shift_perm {α : Type u} (xs : List α) (T : α → α)
    (hshift : (xs.map T).Perm xs) (n : Nat) :
    (xs.map (step T n)).Perm xs := by
  induction n with
  | zero => simpa [step] using List.Perm.refl xs
  | succ n ih =>
    have hp := (hshift.map (step T n)).trans ih
    simpa only [List.map_map, Function.comp_def, step] using hp

/-- Every representation inequality for the complete ternary chain, in the
original physical graph and actual finite-list cardinalities. -/
theorem all_label_representation_global {α : Type u} (xs : List α) (T : α → α)
    (A D : α → Bool) (R j : Nat) (hshift : (xs.map T).Perm xs)
    (hm : ActionMatching T A D R) (hl : DistinctLabels T R) (hj : j < R) :
    ((3 ^ (R - 1 - j) : Nat) : Int) *
      (((xs.filter A).length : Int) + ((xs.filter D).length : Int) - (xs.length : Int)) ≤
      ((xs.filter (fun x => D x && A (step T (3 ^ j) x))).length : Int) := by
  let n : Nat := R - j
  have hn : 0 < n := by dsimp [n]; omega
  have hbound : j + n ≤ R := by dsimp [n]; omega
  have hmret := retained_action_matching T A D R j n hbound hm
  have hlret := retained_distinct_labels T R j n hbound hl
  have hperm := iterated_shift_perm xs T hshift (3 ^ j)
  have he : n - 1 + 1 = n := by omega
  have hm' : ActionMatching (step T (3 ^ j)) A D (n - 1 + 1) := by
    simpa only [he] using hmret
  have hl' : DistinctLabels (step T (3 ^ j)) (n - 1 + 1) := by
    simpa only [he] using hlret
  have h := unit_representation_global xs (step T (3 ^ j)) A D (n - 1)
    hperm hm' hl'
  have hexp : n - 1 = R - 1 - j := by dsimp [n]; omega
  simpa only [hexp] using h

#print axioms step_iterate_mul
#print axioms retained_action_matching
#print axioms retained_distinct_labels
#print axioms iterated_shift_perm
#print axioms all_label_representation_global

end ChainRepresentation129
