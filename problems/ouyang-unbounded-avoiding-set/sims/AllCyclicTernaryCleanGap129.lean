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

namespace ChainCleanGap129

/-- Actual edges between the q residue vertices; offsets are reduced modulo q. -/
def ModularEdge (A D W : Nat → Prop) (q a d : Nat) : Prop :=
  A a ∧ D d ∧ (a = d ∨ ∃ w, W w ∧ a = (d + w) % q)

def CyclicMatchingOn (A D W : Nat → Prop) (q : Nat) : Prop :=
  (∀ a d₁ d₂, a < q → d₁ < q → d₂ < q →
    ModularEdge A D W q a d₁ → ModularEdge A D W q a d₂ → d₁ = d₂) ∧
  (∀ d a₁ a₂, d < q → a₁ < q → a₂ < q →
    ModularEdge A D W q a₁ d → ModularEdge A D W q a₂ d → a₁ = a₂)

/-- An interval edge maps to a genuine edge of the residue-class graph. -/
theorem edge_mod (A D W : Nat → Prop) (q a d : Nat)
    (he : Edge (fun x => A (x % q)) (fun x => D (x % q)) W a d) :
    ModularEdge A D W q (a % q) (d % q) := by
  rcases he with ⟨hA, hD, he⟩
  refine ⟨hA, hD, ?_⟩
  rcases he with he | ⟨w, hw, he⟩
  · exact Or.inl (congrArg (fun x => x % q) he)
  · refine Or.inr ⟨w, hw, ?_⟩
    subst a
    simp only [Nat.add_mod, Nat.mod_mod]

/-- The only possible duplicate coordinates in the closed interval are 0,q. -/
theorem closed_interval_mod_fiber (q x y : Nat) (hq : 0 < q)
    (hx : x ≤ q) (hy : y ≤ q) (he : x % q = y % q) :
    x = y ∨ (x = 0 ∧ y = q) ∨ (x = q ∧ y = 0) := by
  by_cases hxq : x = q
  · by_cases hyq : y = q
    · exact Or.inl (by omega)
    · have hyl : y < q := by omega
      have hyzero : y = 0 := by
        rw [hxq, Nat.mod_self, Nat.mod_eq_of_lt hyl] at he
        omega
      exact Or.inr (Or.inr ⟨hxq, hyzero⟩)
  · have hxl : x < q := by omega
    by_cases hyq : y = q
    · have hxzero : x = 0 := by
        rw [hyq, Nat.mod_self, Nat.mod_eq_of_lt hxl] at he
        exact he
      exact Or.inr (Or.inl ⟨hxzero, hyq⟩)
    · have hyl : y < q := by omega
      exact Or.inl (by simpa only [Nat.mod_eq_of_lt hxl, Nat.mod_eq_of_lt hyl] using he)

/-- Two interval copies of the right endpoint cannot be neighbors of one vertex
unless the full period itself is an allowed positive offset. -/
theorem no_right_endpoint_pair (A D W : Nat → Prop) (q a : Nat)
    (hq : 0 < q) (ha : a ≤ q) (hW : ¬ W q)
    (hzero : Edge A D W a 0) (hperiod : Edge A D W a q) : False := by
  have haq : a = q := by
    rcases hperiod.2.2 with he | ⟨w, hw, he⟩
    · exact he
    · omega
  rcases hzero.2.2 with he | ⟨w, hw, he⟩
  · omega
  · have hwq : w = q := by omega
    exact hW (by simpa only [hwq] using hw)

theorem no_left_endpoint_pair (A D W : Nat → Prop) (q d : Nat)
    (hq : 0 < q) (hW : ¬ W q)
    (hzero : Edge A D W 0 d) (hperiod : Edge A D W q d) : False := by
  have hd : d = 0 := by
    rcases hzero.2.2 with he | ⟨w, hw, he⟩ <;> omega
  rcases hperiod.2.2 with he | ⟨w, hw, he⟩
  · omega
  · have hwq : w = q := by omega
    exact hW (by simpa only [hwq] using hw)

/-- Pullback along reduction modulo q retains both literal matching conditions
on every closed interval of length at most q, including the wraparound case. -/
theorem cyclic_matching_lift (A D W : Nat → Prop) (q m : Nat)
    (hq : 0 < q) (hmq : m ≤ q) (hW : ¬ W q)
    (hm : CyclicMatchingOn A D W q) :
    MatchingOn (fun x => A (x % q)) (fun x => D (x % q)) W m := by
  constructor
  · intro a d₁ d₂ ha hd₁ hd₂ he₁ he₂
    have heq := hm.1 (a % q) (d₁ % q) (d₂ % q)
      (Nat.mod_lt a hq) (Nat.mod_lt d₁ hq) (Nat.mod_lt d₂ hq)
      (edge_mod A D W q a d₁ he₁) (edge_mod A D W q a d₂ he₂)
    rcases closed_interval_mod_fiber q d₁ d₂ hq
        (Nat.le_trans hd₁ hmq) (Nat.le_trans hd₂ hmq) heq with heq | h0q | hq0
    · exact heq
    · rcases h0q with ⟨hd₁0, hd₂q⟩
      subst d₁
      subst d₂
      exact False.elim (no_right_endpoint_pair (fun x => A (x % q))
        (fun x => D (x % q)) W q a hq (Nat.le_trans ha hmq) hW he₁ he₂)
    · rcases hq0 with ⟨hd₁q, hd₂0⟩
      subst d₁
      subst d₂
      exact False.elim (no_right_endpoint_pair (fun x => A (x % q))
        (fun x => D (x % q)) W q a hq (Nat.le_trans ha hmq) hW he₂ he₁)
  · intro d a₁ a₂ hd ha₁ ha₂ he₁ he₂
    have heq := hm.2 (d % q) (a₁ % q) (a₂ % q)
      (Nat.mod_lt d hq) (Nat.mod_lt a₁ hq) (Nat.mod_lt a₂ hq)
      (edge_mod A D W q a₁ d he₁) (edge_mod A D W q a₂ d he₂)
    rcases closed_interval_mod_fiber q a₁ a₂ hq
        (Nat.le_trans ha₁ hmq) (Nat.le_trans ha₂ hmq) heq with heq | h0q | hq0
    · exact heq
    · rcases h0q with ⟨ha₁0, ha₂q⟩
      subst a₁
      subst a₂
      exact False.elim (no_left_endpoint_pair (fun x => A (x % q))
        (fun x => D (x % q)) W q d hq hW he₁ he₂)
    · rcases hq0 with ⟨ha₁q, ha₂0⟩
      subst a₁
      subst a₂
      exact False.elim (no_left_endpoint_pair (fun x => A (x % q))
        (fun x => D (x % q)) W q d hq hW he₂ he₁)

/-- The all-chain clean-gap bound on an actual finite cyclic matching, including
an interval whose endpoints are the same residue vertex. -/
theorem cyclic_ternary_clean_gap (A D : Nat → Prop) (r q m : Nat)
    (hq : 0 < q) (hmpos : 0 < m) (hmq : m ≤ q)
    (hlabels : ∀ i, i < r → (3 ^ i) % q ≠ 0)
    (hm : CyclicMatchingOn A D (TernaryWeights r) q)
    (hc : ∀ x, x ≤ m → A (x % q) ∨ D (x % q))
    (hleft : A 0 ∧ D 0) (hright : A (m % q) ∧ D (m % q)) :
    3 ^ r ≤ m := by
  have hW : ¬ TernaryWeights r q := by
    rintro ⟨i, hir, hqi⟩
    have hz : (3 ^ i) % q = 0 := by
      rw [← hqi]
      exact Nat.mod_self q
    exact hlabels i hir hz
  have hmlift := cyclic_matching_lift A D (TernaryWeights r) q m hq hmq hW hm
  have hlift : (fun x => A (x % q)) 0 ∧ (fun x => D (x % q)) 0 := by
    simpa using hleft
  exact ternary_clean_gap (fun x => A (x % q)) (fun x => D (x % q))
    r m hmpos hmlift hc hlift hright

#print axioms edge_mod
#print axioms closed_interval_mod_fiber
#print axioms cyclic_matching_lift
#print axioms cyclic_ternary_clean_gap

end ChainCleanGap129
