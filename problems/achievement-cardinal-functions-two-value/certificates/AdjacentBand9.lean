import Std

/-! Independent finite/combinatorial support for A17's adjacent-spectrum proof and
its band generalization. Analytic compactness, Baire arguments and real-series
limits are proved separately in the manuscript. -/
namespace AdjacentBand9

def Allowed (k r n : Nat) : Prop := n = 1 ∨ (k ≤ n ∧ n ≤ k+r)

def Weight (l : List Nat) := l.sum

theorem sum_ge_length (l : List Nat) (h : ∀ a ∈ l, 1 ≤ a) : l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons, List.sum_cons]
    omega

theorem sum_ge_large (l : List Nat) (h : ∀ a ∈ l, 1 ≤ a)
    (a : Nat) (ha : a ∈ l) : a + l.length - 1 ≤ l.sum := by
  induction l with
  | nil => simp at ha
  | cons b t ih =>
    have hb := h b (by simp)
    have ht : ∀ c ∈ t, 1 ≤ c := fun c hc => h c (by simp [hc])
    simp only [List.mem_cons] at ha
    simp only [List.length_cons, List.sum_cons]
    rcases ha with rfl | ha
    · have hst := sum_ge_length t ht
      omega
    · have hp := ih ht ha
      have hn : 1 ≤ t.length := by
        cases t <;> simp_all
      omega

theorem sum_eq_length_of_all_ones (l : List Nat) (h : ∀ a ∈ l, a = 1) : l.sum = l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    rw [List.sum_cons, List.length_cons, ha, ih (fun b hb => h b (by simp [hb]))]
    omega

theorem positive_entry {k r a : Nat} (hk : 1 ≤ k) (h : Allowed k r a) : 1 ≤ a := by
  unfold Allowed at h
  omega

/-- High means at least r+2 occupied indexed prefix masks. No mask can have
multiple tail representations, since the total would exceed k+r. -/
theorem high_singletons (l : List Nat) (k r : Nat) (hk : 1 ≤ k)
    (h : ∀ a ∈ l, Allowed k r a) (hhigh : r+2 ≤ l.length)
    (htotal : l.sum ≤ k+r) : ∀ a ∈ l, a = 1 := by
  intro a ha
  have hl := sum_ge_large l (fun b hb => positive_entry hk (h b hb)) a ha
  have hab := h a ha
  unfold Allowed at hab
  omega

/-- Low points reached by simultaneously flipping r+1 singleton rows are
saturated: all occupied masks are precisely those r+1 rows, and the total
is k+r. This is the numerical premise of the disjoint bad-flip Baire proof. -/
theorem low_saturated (l : List Nat) (k r : Nat) (hr : 1 ≤ r)
    (hk : r+1 < k) (h : ∀ a ∈ l, Allowed k r a)
    (hlower : r+1 ≤ l.length) (hlow : l.length < r+2)
    (htotal : Allowed k r l.sum) : l.length = r+1 ∧ l.sum = k+r := by
  have hlen : l.length = r+1 := by omega
  have hpos : ∀ a ∈ l, 1 ≤ a := fun a ha => positive_entry (by omega) (h a ha)
  have hnot : ¬ (∀ a ∈ l, a = 1) := by
    intro hall
    have he := sum_eq_length_of_all_ones l hall
    unfold Allowed at htotal
    omega
  have hex : ∃ a ∈ l, a ≠ 1 := by
    classical
    apply Classical.byContradiction
    intro hn
    apply hnot
    intro a ha
    apply Classical.byContradiction
    intro hne
    exact hn ⟨a, ha, hne⟩
  obtain ⟨a, ha, hne⟩ := hex
  have hab := h a ha
  have hsum := sum_ge_large l hpos a ha
  unfold Allowed at hab htotal
  omega

def cnt (rows : List α) (f : α → Bool) (b : Bool) : Nat :=
  rows.countP (fun a => f a == b)

def errors (rows : List α) (f : α → Bool) (b : Bool) : Nat := cnt rows f (!b)

def changes (rows : List α) (f g : α → Bool) : Nat :=
  rows.countP (fun a => f a != g a)

theorem cnt_complement (rows : List α) (f : α → Bool) (b : Bool) :
    cnt rows f b + cnt rows f (!b) = rows.length := by
  induction rows with
  | nil => simp [cnt]
  | cons a t ih =>
    simp only [cnt, List.countP_cons, List.length_cons] at *
    cases hf : f a <;> cases b <;> simp_all <;> omega

theorem count_transport (rows : List α) (f g : α → Bool) (b : Bool)
    (h : ∀ a ∈ rows, f a = b → g a = !b) :
    cnt rows f b ≤ cnt rows g (!b) := by
  apply List.countP_mono_left
  intro a ha hb
  have he : f a = b := by simpa using hb
  simpa using h a ha he

/-- At the left endpoint of an agreement-edge component, at most r ones
occur. Pure transport of all zero rows forces at most r zeros at its
successor; there is no further positive agreement edge. -/
theorem endpoint_step (rows : List α) (f g : α → Bool) (r : Nat)
    (hq : 2*r+1 ≤ rows.length) (hleft : cnt rows f true ≤ r)
    (htransport : ∀ a ∈ rows, f a = false → g a = true) :
    r+1 ≤ cnt rows f false ∧ cnt rows g false ≤ r := by
  have hf := cnt_complement rows f false
  have hg := cnt_complement rows g false
  have ht := count_transport rows f g false (by simpa using htransport)
  simp at hf hg ht
  omega

theorem component_has_edge (rows : List α) (f : α → Bool) (r : Nat)
    (hq : 2*r+1 ≤ rows.length) :
    r+1 ≤ cnt rows f false ∨ r+1 ≤ cnt rows f true := by
  have h := cnt_complement rows f false
  simp at h
  omega

/-- Numerical form of a finite path: every forward edge requires r+1
zero rows and transports all of them. A left endpoint forces length one. -/
theorem path_exactly_one_edge (q r m : Nat) (z : Nat → Nat)
    (hq : 2*r+1 ≤ q) (hm : 1 ≤ m) (hleft : q-r ≤ z 0)
    (hedge : ∀ i, i < m → r+1 ≤ z i ∧ z (i+1) + z i ≤ q) :
    m = 1 := by
  have h0 := hedge 0 (by omega)
  simp only [Nat.zero_add] at h0
  apply Classical.byContradiction
  intro hn
  have h1 := hedge 1 (by omega)
  omega

theorem countP_or_le (rows : List α) (f g : α → Bool) :
    rows.countP (fun a => f a || g a) ≤ rows.countP f + rows.countP g := by
  induction rows with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons]
    cases hf : f a <;> cases hg : g a <;> simp_all <;> omega

theorem countP_or3_le (rows : List α) (f g h : α → Bool) :
    rows.countP (fun a => (f a || g a) || h a) ≤
      rows.countP f + rows.countP g + rows.countP h := by
  have h1 := countP_or_le rows (fun a => f a || g a) h
  have h2 := countP_or_le rows f g
  omega

/-- If the decoded majority differs in two columns, each row must be
an old error, a changed row, or a new error. q>=3r+1 prohibits this. -/
theorem stable_majority (rows : List α) (f g : α → Bool) (b c : Bool) (r : Nat)
    (hq : 3*r+1 ≤ rows.length) (hf : errors rows f b ≤ r)
    (hg : errors rows g c ≤ r) (hc : changes rows f g ≤ r) : b = c := by
  apply Classical.byContradiction
  intro hne
  have hcover : ∀ a ∈ rows, ((f a == !b) || (f a != g a)) || (g a == !c) := by
    intro a _
    cases b <;> cases c <;> cases hfa : f a <;> cases hga : g a <;> simp_all
  have hall := (List.countP_eq_length.mpr hcover)
  have hsum := countP_or3_le rows (fun a => f a == !b) (fun a => f a != g a) (fun a => g a == !c)
  unfold errors cnt at hf hg
  unfold changes at hc
  rw [hall] at hsum
  omega

/-- Transporting every majority row purely changes only minority rows
at a different coordinate. -/
theorem changed_bound (rows : List α) (f g h : α → Bool) (b : Bool) (r : Nat)
    (herr : errors rows f b ≤ r)
    (hpure : ∀ a ∈ rows, f a = b → g a = h a) : changes rows g h ≤ r := by
  have hle : changes rows g h ≤ errors rows f b := by
    unfold changes errors cnt
    apply List.countP_mono_left
    intro a ha hd
    cases hf : f a <;> cases b <;> simp_all
    all_goals
      have := hpure a ha (by assumption)
      simp_all
  omega

/-- The selected coordinate really toggles its decoded majority. -/
theorem flipped_majority (rows : List α) (f g : α → Bool) (b c : Bool) (r : Nat)
    (hq : 2*r+1 ≤ rows.length) (hf : errors rows f b ≤ r)
    (hg : errors rows g c ≤ r)
    (hpure : ∀ a ∈ rows, f a = b → g a = !b) : c = !b := by
  have ht := count_transport rows f g b hpure
  have hsum := cnt_complement rows f b
  unfold errors at hf hg
  apply Classical.byContradiction
  intro hn
  have he : c = b := by cases b <;> cases c <;> simp_all
  rw [he] at hg
  omega

/-- Abstract finite encoding. `toggle` acts on the localized compact high
piece, `bit` is its decoded majority. Real convergence is not assumed. -/
def runToggle (toggle : Nat → X → X) (x : X) : List Nat → X
  | [] => x
  | i :: l => toggle i (runToggle toggle x l)

theorem toggle_encode (toggle : Nat → X → X) (bit : X → Nat → Bool)
    (self : ∀ x i, bit (toggle i x) i = !(bit x i))
    (other : ∀ x i j, i ≠ j → bit (toggle i x) j = bit x j)
    (x : X) (l : List Nat) (hn : l.Nodup) (j : Nat) :
    bit (runToggle toggle x l) j = if j ∈ l then !(bit x j) else bit x j := by
  induction l with
  | nil => simp [runToggle]
  | cons i l ih =>
    have hnd := List.nodup_cons.mp hn
    have hrec := ih hnd.2
    simp only [runToggle, List.mem_cons]
    by_cases hij : i = j
    · subst j
      rw [self, hrec]
      simp [hnd.1]
    · rw [other _ _ _ hij, hrec]
      have hji : j ≠ i := Ne.symm hij
      simp [hji]

theorem finite_encoding_from_zero (toggle : Nat → X → X) (bit : X → Nat → Bool)
    (self : ∀ x i, bit (toggle i x) i = !(bit x i))
    (other : ∀ x i j, i ≠ j → bit (toggle i x) j = bit x j)
    (x : X) (hzero : ∀ j, bit x j = false)
    (l : List Nat) (hn : l.Nodup) (j : Nat) :
    bit (runToggle toggle x l) j = decide (j ∈ l) := by
  rw [toggle_encode toggle bit self other x l hn j, hzero]
  by_cases h : j ∈ l <;> simp [h]

/-- The exact finite translated sum over rational weights, as a scalar
model of the same analytic identity in the manuscript. -/
theorem finite_value (toggle : Nat → X → X) (bit : X → Nat → Bool)
    (value : X → Rat) (a : Nat → Rat)
    (self : ∀ x i, bit (toggle i x) i = !(bit x i))
    (other : ∀ x i j, i ≠ j → bit (toggle i x) j = bit x j)
    (plus : ∀ x i, bit x i = false → value (toggle i x) = value x + a i)
    (x : X) (hzero : ∀ j, bit x j = false)
    (l : List Nat) (hn : l.Nodup) :
    value (runToggle toggle x l) = value x + (l.map a).sum := by
  induction l with
  | nil => simp [runToggle, Rat.add_zero]
  | cons i l ih =>
    have hnd := List.nodup_cons.mp hn
    have hb := finite_encoding_from_zero toggle bit self other x hzero l hnd.2 i
    rw [decide_eq_false hnd.1] at hb
    simp only [runToggle, List.map_cons, List.sum_cons]
    rw [plus _ _ hb, ih hnd.2]
    grind

/-- Equality of finite sums forces equality of the indexed finite subsets.
This conclusion uses injectivity of `value` (the real target itself). -/
theorem finite_subsum_injective (toggle : Nat → X → X) (bit : X → Nat → Bool)
    (value : X → Rat) (a : Nat → Rat)
    (valueInjective : ∀ x y, value x = value y → x = y)
    (self : ∀ x i, bit (toggle i x) i = !(bit x i))
    (other : ∀ x i j, i ≠ j → bit (toggle i x) j = bit x j)
    (plus : ∀ x i, bit x i = false → value (toggle i x) = value x + a i)
    (x : X) (hzero : ∀ j, bit x j = false)
    (l t : List Nat) (hl : l.Nodup) (ht : t.Nodup)
    (heq : (l.map a).sum = (t.map a).sum) : ∀ j, j ∈ l ↔ j ∈ t := by
  have hv := finite_value toggle bit value a self other plus x hzero l hl
  have hw := finite_value toggle bit value a self other plus x hzero t ht
  have hy : runToggle toggle x l = runToggle toggle x t := valueInjective _ _ (by rw [hv,hw,heq])
  intro j
  have hb := finite_encoding_from_zero toggle bit self other x hzero l hl j
  have hc := finite_encoding_from_zero toggle bit self other x hzero t ht j
  rw [hy, hc] at hb
  simpa using hb.symm

/-- For the band extension, the least-collision pair count is strictly
larger than the maximum allowed cardinality. The doubled form avoids
Nat division or hidden rounding assumptions. -/
theorem band_pair_bound (k r q : Nat) (hr : 1 ≤ r) (hk : 3*r+1 ≤ k) (hq : k ≤ q) :
    2*(k+r) < q*(q-1) := by
  have hq4 : 4 ≤ q := by omega
  have h : q*3 ≤ q*(q-1) := Nat.mul_le_mul_left q (by omega)
  omega

end AdjacentBand9

#print axioms AdjacentBand9.high_singletons
#print axioms AdjacentBand9.low_saturated
#print axioms AdjacentBand9.endpoint_step
#print axioms AdjacentBand9.component_has_edge
#print axioms AdjacentBand9.path_exactly_one_edge
#print axioms AdjacentBand9.stable_majority
#print axioms AdjacentBand9.changed_bound
#print axioms AdjacentBand9.flipped_majority
#print axioms AdjacentBand9.toggle_encode
#print axioms AdjacentBand9.finite_encoding_from_zero
#print axioms AdjacentBand9.finite_value
#print axioms AdjacentBand9.finite_subsum_injective
#print axioms AdjacentBand9.band_pair_bound
