import Std

/-! Prefix/suffix strengthening of the ordered geodesic sampling argument.
The foundational sampling definitions and separation proofs follow Agent 39's
`full-packing-agent39.lean` (the same discrete geodesic interface). -/
namespace PrefixSuffixPacking
universe v
variable {α : Type v}

structure DiscreteGeodesic (α : Type v) where
  d : α → α → Nat
  self : ∀ a, d a a = 0
  sym : ∀ a b, d a b = d b a
  tri : ∀ a b c, d a c ≤ d a b + d b c
  point : ∀ a b n, n ≤ d a b → ∃ z, d a z = n ∧ d z b = d a b - n

variable (D : DiscreteGeodesic α) (L : Nat)

def q (a b : α) : Nat := D.d a b / L
def res (a b : α) : Nat := D.d a b % L

theorem div_decomp (a b : α) : D.d a b = L*q D L a b + res D L a b := by
  unfold q res
  have h := Nat.mod_add_div (D.d a b) L
  omega

theorem qsym (a b : α) : q D L a b = q D L b a := by
  simp [q, D.sym a b]

theorem qtri (hL : 0 < L) (a b c : α) : q D L a c ≤ q D L a b + q D L b c + 1 := by
  have h := D.tri a b c
  have hab := div_decomp D L a b
  have hbc := div_decomp D L b c
  have rab : res D L a b < L := Nat.mod_lt _ hL
  have rbc : res D L b c < L := Nat.mod_lt _ hL
  have hh : D.d a c < L*(q D L a b + q D L b c + 2) := by
    simp only [Nat.mul_add]
    rw [show L*2 = L+L by omega]
    omega
  have hh' : D.d a c < (q D L a b + q D L b c + 2)*L := by
    simpa [Nat.mul_comm L] using hh
  have hq := (Nat.div_lt_iff_lt_mul hL).mpr hh'
  unfold q at *
  omega

-- Number of blocked levels: floor((h_b+h_c-q_bc)/2)+1.
def block (a b c : α) : Nat := (q D L a b + q D L a c + 2 - q D L b c)/2

theorem block_sym (a b c : α) : block D L a b c = block D L a c b := by
  unfold block
  rw [qsym D L b c]
  omega

theorem block_le_left (hL : 0 < L) (a b c : α) : block D L a b c ≤ q D L a b + 1 := by
  have h := qtri D L hL a b c
  unfold block
  omega

theorem block_le_right (hL : 0 < L) (a b c : α) : block D L a b c ≤ q D L a c + 1 := by
  rw [block_sym D L a b c]
  exact block_le_left D L hL a c b

theorem block_double_le (hL : 0 < L) (a b c : α) :
    2*block D L a b c + q D L b c ≤ q D L a b + q D L a c + 2 := by
  have h := qtri D L hL b a c
  rw [qsym D L b a] at h
  unfold block
  omega

theorem block_strict (a b c : α) (u : Nat) (hu : block D L a b c ≤ u) :
    q D L a b + q D L a c + 1 ≤ q D L b c + 2*u := by
  unfold block at hu
  omega

def depth (a b : α) (t : Nat) : Nat := L*t + res D L a b

theorem depth_le (a b : α) (t : Nat) (ht : t ≤ q D L a b) : depth D L a b t ≤ D.d a b := by
  have h := Nat.mul_le_mul_left L ht
  have he := div_decomp D L a b
  unfold depth
  omega

noncomputable def sample (a b : α) (t : Nat) : α :=
  if h : t ≤ q D L a b then
    Classical.choose (D.point a b (depth D L a b t) (depth_le D L a b t h))
  else a

theorem sample_root (a b : α) (t : Nat) (ht : t ≤ q D L a b) :
    D.d a (sample D L a b t) = L*t + res D L a b := by
  unfold sample
  rw [dite_eq_left ht]
  exact (Classical.choose_spec (D.point a b (depth D L a b t) (depth_le D L a b t ht))).1

theorem sample_end (a b : α) (t : Nat) (ht : t ≤ q D L a b) :
    D.d (sample D L a b t) b + L*t = L*q D L a b := by
  have hr := depth_le D L a b t ht
  have he := div_decomp D L a b
  unfold sample
  rw [dite_eq_left ht, (Classical.choose_spec (D.point a b (depth D L a b t) (depth_le D L a b t ht))).2]
  unfold depth at *
  omega

theorem sep_radial (a b c : α) (t u : Nat)
    (ht : t ≤ q D L a b) (hu : u ≤ q D L a c)
    (hs : res D L a b ≤ res D L a c) (htu : t < u) :
    L ≤ D.d (sample D L a b t) (sample D L a c u) := by
  have h := D.tri a (sample D L a b t) (sample D L a c u)
  rw [sample_root D L a b t ht, sample_root D L a c u hu] at h
  have hmul := Nat.mul_le_mul_left L (show t+1 ≤ u by omega)
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

theorem sep_terminal (a b c : α) (t u : Nat)
    (ht : t ≤ q D L a b) (hu : u ≤ q D L a c)
    (hblock : block D L a b c ≤ u) (htu : u ≤ t) :
    L ≤ D.d (sample D L a b t) (sample D L a c u) := by
  have hstrict := block_strict D L a b c u hblock
  have hcount : q D L a b + q D L a c + 1 ≤ q D L b c + t + u := by omega
  have hm := Nat.mul_le_mul_left L hcount
  simp only [Nat.mul_add, Nat.mul_one] at hm
  have hb := sample_end D L a b t ht
  have hc := sample_end D L a c u hu
  have h1 := D.tri b (sample D L a b t) c
  have h2 := D.tri (sample D L a b t) (sample D L a c u) c
  rw [D.sym b (sample D L a b t)] at h1
  have hdecomp := div_decomp D L b c
  omega

theorem sep_ordered (a b c : α) (t u : Nat)
    (ht : t ≤ q D L a b) (hu : u ≤ q D L a c)
    (hs : res D L a b ≤ res D L a c) (hblock : block D L a b c ≤ u) :
    L ≤ D.d (sample D L a b t) (sample D L a c u) := by
  by_cases h : t < u
  · exact sep_radial D L a b c t u ht hu hs h
  · exact sep_terminal D L a b c t u ht hu hblock (by omega)

def levels (a b : α) (start : Nat) : List Nat :=
  List.range' start (q D L a b + 1 - start)

noncomputable def arm (a b : α) (start : Nat) : List α :=
  (levels D L a b start).map (sample D L a b)

theorem arm_length (a b : α) (start : Nat) :
    (arm D L a b start).length = q D L a b + 1 - start := by
  simp [arm, levels]

theorem level_bounds (a b : α) (start t : Nat) (ht : t ∈ levels D L a b start) :
    start ≤ t ∧ t ≤ q D L a b := by
  unfold levels at ht
  simp only [List.mem_range'_1] at ht
  omega

theorem arm_separated (a b : α) (start : Nat) :
    (arm D L a b start).Pairwise (fun x y => L ≤ D.d x y) := by
  unfold arm
  rw [List.pairwise_map]
  have h : (levels D L a b start).Pairwise (· < ·) := List.pairwise_lt_range'
  apply h.imp_of_mem
  intro t u ht hu htu
  exact sep_radial D L a b b t u (level_bounds D L a b start t ht).2
    (level_bounds D L a b start u hu).2 (Nat.le_refl _) htu

theorem arms_cross (a b c : α) (start finish : Nat)
    (hs : res D L a b ≤ res D L a c) (hb : block D L a b c ≤ finish) :
    ∀ x ∈ arm D L a b start, ∀ y ∈ arm D L a c finish, L ≤ D.d x y := by
  intro x hx y hy
  unfold arm at hx hy
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hx
  obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hy
  obtain ⟨_, ht'⟩ := level_bounds D L a b start t ht
  obtain ⟨hu', hu''⟩ := level_bounds D L a c finish u hu
  exact sep_ordered D L a b c t u ht' hu'' hs (Nat.le_trans hb hu')

def PackingBound (ρ : Nat) : Prop :=
  ∀ xs : List α, xs.Pairwise (fun x y => L ≤ D.d x y) → xs.length ≤ ρ

theorem pair_bound (ρ : Nat) (hp : PackingBound D L ρ) (a b : α) :
    q D L a b + 1 ≤ ρ := by
  have h := hp (arm D L a b 0) (arm_separated D L a b 0)
  simpa [arm_length] using h

/-! New geometry: every selected point of a rooted arm of maximum floor depth
Y is at distance at least L*(q_ab-Y) from b, provided a terminal at depth Y
has that property. The selected tail of the a-b geodesic is then separated. -/
theorem prefix_far (hL : 0 < L) (a b v : α) (Y t : Nat)
    (ht : t ≤ q D L a v) (hv : q D L a v ≤ Y)
    (hdeep : q D L a v = Y → q D L a b ≤ Y + q D L b v) :
    L * (q D L a b - Y) ≤ D.d b (sample D L a v t) := by
  by_cases hY : q D L a b ≤ Y
  · have hzero : q D L a b - Y = 0 := by omega
    simp [hzero]
  have hsub : q D L a b = (q D L a b - Y) + Y := by omega
  have hab := div_decomp D L a b
  have hm := congrArg (fun n : Nat => L*n) hsub
  rw [Nat.mul_add] at hm
  by_cases h : t < Y
  · have hmul := Nat.mul_le_mul_left L (show t+1 ≤ Y by omega)
    rw [Nat.mul_add, Nat.mul_one] at hmul
    have hr := sample_root D L a v t ht
    have hres : res D L a v < L := Nat.mod_lt _ hL
    have hh := D.tri a (sample D L a v t) b
    rw [D.sym (sample D L a v t) b] at hh
    omega
  · have heq : t = q D L a v := by omega
    have heqY : q D L a v = Y := by omega
    have hc := hdeep heqY
    have hc' : q D L a b - Y ≤ q D L b v := by omega
    have hmul := Nat.mul_le_mul_left L hc'
    have hbv := div_decomp D L b v
    have hend := sample_end D L a v t ht
    have hprod := congrArg (fun n : Nat => L*n) heq
    have hz : D.d (sample D L a v t) v = 0 := by omega
    have hh := D.tri b (sample D L a v t) v
    omega

theorem prefix_tail_cross (hL : 0 < L) (a b v : α) (Y start : Nat)
    (hv : q D L a v ≤ Y)
    (hdeep : q D L a v = Y → q D L a b ≤ Y + q D L b v) :
    ∀ x ∈ arm D L a v start, ∀ z ∈ arm D L a b (Y+1), L ≤ D.d x z := by
  intro x hx z hz
  unfold arm at hx hz
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hx
  obtain ⟨u, hu, rfl⟩ := List.mem_map.mp hz
  obtain ⟨_, ht'⟩ := level_bounds D L a v start t ht
  obtain ⟨hu', hu''⟩ := level_bounds D L a b (Y+1) u hu
  have hfar := prefix_far D L hL a b v Y t ht' hv hdeep
  have hend := sample_end D L a b u hu''
  have hsub : q D L a b = (q D L a b - Y) + Y := by omega
  have hm := congrArg (fun n : Nat => L*n) hsub
  rw [Nat.mul_add] at hm
  have hmul := Nat.mul_le_mul_left L hu'
  rw [Nat.mul_add, Nat.mul_one] at hmul
  have hh := D.tri b (sample D L a b u) (sample D L a v t)
  rw [D.sym b (sample D L a b u), D.sym (sample D L a b u) (sample D L a v t)] at hh
  omega

theorem ordered_prefix_suffix (hL : 0 < L) (ρ : Nat) (hp : PackingBound D L ρ)
    (a b v w : α) (Y : Nat)
    (hv : q D L a v ≤ Y) (hw : q D L a w ≤ Y)
    (hdv : q D L a v = Y → q D L a b ≤ Y + q D L b v)
    (hdw : q D L a w = Y → q D L a b ≤ Y + q D L b w)
    (hs : res D L a v ≤ res D L a w) :
    q D L a v + 1 + (q D L a w + 1 - block D L a v w) +
      (q D L a b - Y) ≤ ρ := by
  let V := arm D L a v 0
  let W := arm D L a w (block D L a v w)
  let T := arm D L a b (Y+1)
  have hVW : (V++W).Pairwise (fun x y => L ≤ D.d x y) := by
    rw [List.pairwise_append]
    exact ⟨arm_separated D L a v 0, arm_separated D L a w _,
      arms_cross D L a v w 0 _ hs (Nat.le_refl _)⟩
  have hAll : ((V++W)++T).Pairwise (fun x y => L ≤ D.d x y) := by
    rw [List.pairwise_append]
    refine ⟨hVW, arm_separated D L a b _, ?_⟩
    intro x hx z hz
    rcases List.mem_append.mp hx with hx | hx
    · exact prefix_tail_cross D L hL a b v Y 0 hv hdv x hx z hz
    · exact prefix_tail_cross D L hL a b w Y _ hw hdw x hx z hz
  have h := hp ((V++W)++T) hAll
  simp only [V,W,T,List.length_append,arm_length] at h
  omega

-- No restriction Y <= q_ab is needed; an empty tail is allowed.
theorem prefix_suffix_bound (hL : 0 < L) (M : Nat) (hp : PackingBound D L (M+1))
    (a b v w : α) (hxy : q D L a v ≤ q D L a w)
    (hdv : q D L a v = q D L a w → q D L a b ≤ q D L a w + q D L b v)
    (hdw : q D L a b ≤ q D L a w + q D L b w) :
    q D L v w ≤ q D L a w - q D L a v + 2*(M-q D L a b) := by
  have hj := pair_bound D L (M+1) hp a b
  have hbl := block_le_right D L hL a v w
  have hdb := block_double_le D L hL a v w
  have hh : q D L a v + 1 + (q D L a w + 1 - block D L a v w) +
      (q D L a b - q D L a w) ≤ M+1 := by
    by_cases hs : res D L a v ≤ res D L a w
    · exact ordered_prefix_suffix D L hL (M+1) hp a b v w (q D L a w)
        hxy (Nat.le_refl _) hdv (fun _ => hdw) hs
    · have h := ordered_prefix_suffix D L hL (M+1) hp a b w v (q D L a w)
          (Nat.le_refl _) hxy (fun _ => hdw) hdv (by omega)
      rw [block_sym D L a w v] at h
      have hb := block_le_left D L hL a v w
      omega
  omega

-- With no complement hypothesis, one extra empty depth level makes the
-- suffix construction valid.  The resulting additive loss is at most two.
theorem prefix_suffix_relaxed (hL : 0 < L) (M : Nat) (hp : PackingBound D L (M+1))
    (a b v w : α) (hxy : q D L a v ≤ q D L a w) :
    q D L v w ≤ q D L a w - q D L a v + 2*(M-q D L a b) + 2 := by
  have hj := pair_bound D L (M+1) hp a b
  have hbl := block_le_right D L hL a v w
  have hdb := block_double_le D L hL a v w
  have hh : q D L a v + 1 + (q D L a w + 1 - block D L a v w) +
      (q D L a b - (q D L a w+1)) ≤ M+1 := by
    by_cases hs : res D L a v ≤ res D L a w
    · exact ordered_prefix_suffix D L hL (M+1) hp a b v w (q D L a w+1)
        (by omega) (by omega) (by omega) (by omega) hs
    · have h := ordered_prefix_suffix D L hL (M+1) hp a b w v (q D L a w+1)
          (by omega) (by omega) (by omega) (by omega) (by omega)
      rw [block_sym D L a w v] at h
      have hb := block_le_left D L hL a v w
      omega
  omega

-- A pseudometric floor matrix satisfies the complement hypotheses for
-- every base pair and every pair of arm terminals.
theorem prefix_suffix_metric (hL : 0 < L) (M : Nat) (hp : PackingBound D L (M+1))
    (a b v w : α) (hxy : q D L a v ≤ q D L a w)
    (hv : q D L a b ≤ q D L a v + q D L b v)
    (hw : q D L a b ≤ q D L a w + q D L b w) :
    q D L v w ≤ q D L a w - q D L a v + 2*(M-q D L a b) :=
  prefix_suffix_bound D L hL M hp a b v w hxy (by omega) hw

-- Equality around a diameter: the complement relations imply the cap
-- without assuming any triangle inequality on the floor distances.
theorem diametral_line_cap (hL : 0 < L) (M : Nat) (hp : PackingBound D L (M+1))
    (a b v w : α) (hab : q D L a b = M)
    (hv : q D L a v + q D L b v = M)
    (hw : q D L a w + q D L b w = M) :
    q D L v w ≤ (q D L a v - q D L a w) + (q D L a w - q D L a v) := by
  by_cases hxy : q D L a v ≤ q D L a w
  · have h := prefix_suffix_bound D L hL M hp a b v w hxy (by omega) (by omega)
    omega
  · have h := prefix_suffix_bound D L hL M hp a b w v (by omega) (by omega) (by omega)
    rw [qsym D L w v] at h
    omega

#print axioms prefix_suffix_bound
#print axioms prefix_suffix_relaxed
#print axioms prefix_suffix_metric
#print axioms diametral_line_cap
end PrefixSuffixPacking
