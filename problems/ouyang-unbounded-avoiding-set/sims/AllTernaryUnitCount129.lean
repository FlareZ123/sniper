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
  simp only [he.2.1, he.2.2.1]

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
