import Std

namespace UnionClosedCover17
universe u
variable {α : Type u} {n : Nat}

def Below (U : List α) (M : Fin n → α → Bool) (i j : Fin n) : Prop :=
  ∀ x ∈ U, M i x = true → M j x = true

def Separates (U : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ i j, (∀ x ∈ U, M i x = M j x) → i = j

def Closed (U : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ i j, ∃ k, ∀ x ∈ U, M k x = (M i x || M j x)

def Diff (U : List α) (M : Fin n → α → Bool) (i j : Fin n) (x : α) : Prop :=
  x ∈ U ∧ M i x = true ∧ M j x = false

def InDiff (U : List α) (M : Fin n → α → Bool) (i j k : Fin n) : Prop :=
  ∀ x, Diff U M i j x → M k x = true

def LeastCover (U : List α) (M : Fin n → α → Bool) (m q : Fin n) : Prop :=
  Below U M m q ∧ m ≠ q ∧ ∀ k, Below U M m k → m ≠ k → Below U M q k

variable {U : List α} {M : Fin n → α → Bool}

theorem below_refl (a : Fin n) : Below U M a a := by
  intro x hx h; exact h

theorem below_trans {a b c : Fin n} (hab : Below U M a b) (hbc : Below U M b c) : Below U M a c := by
  intro x hx h; exact hbc x hx (hab x hx h)

theorem below_antisymm (hs : Separates U M) {a b : Fin n}
    (hab : Below U M a b) (hba : Below U M b a) : a = b := by
  apply hs a b
  intro x hx
  cases ha : M a x <;> cases hb : M b x <;> simp_all [Below]

theorem not_below_diff {a b : Fin n} (h : ¬ Below U M a b) : ∃ x, Diff U M a b x := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  intro x hx ha
  cases hb : M b x
  · exact False.elim (hn ⟨x,hx,ha,hb⟩)
  · rfl

theorem diff_not_below {a b : Fin n} (h : ∃ x, Diff U M a b x) : ¬ Below U M a b := by
  rintro hle
  obtain ⟨x,hx,ha,hb⟩ := h
  have h' := hle x hx ha
  simp_all

theorem join_left {a b c : Fin n} (h : ∀ x ∈ U, M c x = (M a x || M b x)) : Below U M a c := by
  intro x hx ha; simp [h x hx,ha]

theorem join_right {a b c : Fin n} (h : ∀ x ∈ U, M c x = (M a x || M b x)) : Below U M b c := by
  intro x hx hb; simp [h x hx,hb]

theorem join_le {a b c d : Fin n} (h : ∀ x ∈ U, M c x = (M a x || M b x))
    (ha : Below U M a d) (hb : Below U M b d) : Below U M c d := by
  intro x hx hc
  have hh := h x hx
  cases hax : M a x <;> cases hbx : M b x <;> simp_all
  · exact hb x hx hbx
  · exact ha x hx hax
  · exact ha x hx hax

theorem count_mono {β : Type u} (L : List β) (p q : β → Bool)
    (h : ∀ x ∈ L, p x = true → q x = true) : L.countP p ≤ L.countP q := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    have hh := h a (by simp)
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

theorem count_strict {β : Type u} (L : List β) (p q : β → Bool)
    (h : ∀ x ∈ L, p x = true → q x = true)
    (w : ∃ x ∈ L, p x = false ∧ q x = true) : L.countP p < L.countP q := by
  induction L with
  | nil => simp at w
  | cons a L ih =>
    have ht : ∀ x ∈ L, p x = true → q x = true := fun x hx => h x (List.mem_cons_of_mem _ hx)
    have hh := h a (by simp)
    have hm := count_mono L p q ht
    obtain ⟨x,hx,hpx,hqx⟩ := w
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · simp [hpx,hqx]; omega
    · have hlt := ih ht ⟨x,hx,hpx,hqx⟩
      simp only [List.countP_cons]
      cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

-- A finite nonempty subset of rows has a maximum-rank element.
theorem max_list {β : Type u} (L : List β) (P : β → Prop) (v : β → Nat)
    (h : ∃ a ∈ L, P a) : ∃ m ∈ L, P m ∧ ∀ k ∈ L, P k → v k ≤ v m := by
  classical
  induction L with
  | nil => simp at h
  | cons a L ih =>
    by_cases htail : ∃ x ∈ L, P x
    · obtain ⟨m,hm,hpm,hmax⟩ := ih htail
      by_cases ha : P a ∧ v m < v a
      · refine ⟨a,by simp,ha.1,?_⟩
        intro k hk hp
        rcases List.mem_cons.mp hk with rfl | hk
        · omega
        · have hv := hmax k hk hp; omega
      · refine ⟨m,List.mem_cons_of_mem _ hm,hpm,?_⟩
        intro k hk hp
        rcases List.mem_cons.mp hk with rfl | hk
        · apply Classical.byContradiction; intro h'; exact ha ⟨hp,by omega⟩
        · exact hmax k hk hp
    · have ha : P a := by
        obtain ⟨k,hk,hp⟩ := h
        rcases List.mem_cons.mp hk with rfl | hk
        · exact hp
        · exact False.elim (htail ⟨k,hk,hp⟩)
      refine ⟨a,by simp,ha,?_⟩
      intro k hk hp
      rcases List.mem_cons.mp hk with rfl | hk
      · omega
      · exact False.elim (htail ⟨k,hk,hp⟩)

def rank (U : List α) (M : Fin n → α → Bool) (i : Fin n) : Nat := U.countP (M i)

theorem rank_strict (hs : Separates U M) {a b : Fin n}
    (h : Below U M a b) (hne : a ≠ b) : rank U M a < rank U M b := by
  have hnot : ¬ Below U M b a := fun h' => hne (below_antisymm hs h h')
  obtain ⟨x,hx,hb,ha⟩ := not_below_diff hnot
  exact count_strict U (M a) (M b) h ⟨x,hx,ha,hb⟩

-- Every noncontainment contains a least-cover difference.
theorem cover_replacement (hs : Separates U M) (hc : Closed U M)
    {a b : Fin n} (hab : ¬ Below U M a b) :
    ∃ m q, Below U M b m ∧ LeastCover U M m q ∧
      (∃ x, Diff U M q m x) ∧
      (∀ x, Diff U M q m x → Diff U M a b x) := by
  let P := fun i => Below U M b i ∧ ¬ Below U M a i
  have hP : ∃ i ∈ List.finRange n, P i := ⟨b,by simp,below_refl b,hab⟩
  obtain ⟨m,hm,hpm,hmax⟩ := max_list (List.finRange n) P (rank U M) hP
  obtain ⟨q,hq⟩ := hc m a
  have hmq := join_left hq
  have haq := join_right hq
  have hne : m ≠ q := by
    intro h; exact hpm.2 (h ▸ haq)
  have hcover : LeastCover U M m q := by
    refine ⟨hmq,hne,?_⟩
    intro k hmk hn
    have hak : Below U M a k := by
      classical
      apply Classical.byContradiction
      intro hnot
      have hp : P k := ⟨below_trans hpm.1 hmk,hnot⟩
      have hr := rank_strict hs hmk hn
      have hv := hmax k (by simp) hp
      omega
    exact join_le hq hmk hak
  have hnot : ¬ Below U M q m := fun h => hne (below_antisymm hs hmq h)
  refine ⟨m,q,hpm.1,hcover,not_below_diff hnot,?_⟩
  intro x hx
  obtain ⟨hu,hqx,hmx⟩ := hx
  have hax : M a x = true := by
    have hh := hq x hu
    simp [hqx,hmx] at hh
    exact hh
  have hbx : M b x = false := by
    cases hbx : M b x
    · rfl
    · have hh := hpm.1 x hu hbx; simp_all
  exact ⟨hu,hax,hbx⟩

-- Every element of a least-cover difference has exactly the same membership pattern.
theorem cover_membership (_hs : Separates U M) (hc : Closed U M)
    {m q c : Fin n} (hcover : LeastCover U M m q) {x : α}
    (hx : Diff U M q m x) : M c x = true ↔ ¬ Below U M c m := by
  constructor
  · intro h hcm
    have hh := hcm x hx.1 h
    simp [hx.2.2] at hh
  · intro hnot
    obtain ⟨k,hk⟩ := hc m c
    have hmk := join_left hk
    have hck := join_right hk
    have hne : m ≠ k := by
      intro h; exact hnot (h ▸ hck)
    have hqk := hcover.2.2 k hmk hne
    have hxk := hqk x hx.1 hx.2.1
    have hh := hk x hx.1
    simp [hxk,hx.2.2] at hh
    exact hh

theorem cover_contained (hs : Separates U M) (hc : Closed U M)
    {m q c : Fin n} (hcover : LeastCover U M m q) :
    InDiff U M q m c ↔ ¬ Below U M c m := by
  constructor
  · intro h
    have hnot : ¬ Below U M q m := fun hqm => hcover.2.1 (below_antisymm hs hcover.1 hqm)
    obtain ⟨x,hx⟩ := not_below_diff hnot
    exact (cover_membership hs hc hcover hx).mp (h x hx)
  · intro h x hx
    exact (cover_membership hs hc hcover hx).mpr h

-- Different least-cover blocks are disjoint, and the block determines its lower row.
theorem blocks_disjoint (hs : Separates U M) (hc : Closed U M)
    {m q m' q' : Fin n} (h : LeastCover U M m q) (h' : LeastCover U M m' q')
    {x : α} (hx : Diff U M q m x) (hx' : Diff U M q' m' x) : m = m' := by
  classical
  apply below_antisymm hs
  · apply Classical.byContradiction
    intro hn
    have hh := (cover_membership hs hc h' hx').mpr hn
    simp [hx.2.2] at hh
  · apply Classical.byContradiction
    intro hn
    have hh := (cover_membership hs hc h hx).mpr hn
    simp [hx'.2.2] at hh

def HitsCovers (S : List α) (U : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ m q, LeastCover U M m q → ∃ x ∈ S, Diff U M q m x

-- A coordinate projection separates the rows iff it hits every least-cover block.
theorem separates_iff_hits (hs : Separates U M) (hc : Closed U M)
    (S : List α) (hsub : ∀ x ∈ S, x ∈ U) : Separates S M ↔ HitsCovers S U M := by
  classical
  constructor
  · intro hS m q hcov
    apply Classical.byContradiction
    intro hnone
    have heq : ∀ x ∈ S, M m x = M q x := by
      intro x hx
      have h := hcov.1 x (hsub x hx)
      cases hm : M m x <;> cases hq : M q x
      · rfl
      · exact False.elim (hnone ⟨x,hx,hsub x hx,hq,hm⟩)
      · have hh := h hm; simp [hq] at hh
      · rfl
    exact hcov.2.1 (hS m q heq)
  · intro hit a b hab
    apply below_antisymm hs
    · apply Classical.byContradiction
      intro hn
      obtain ⟨m,q,_,hcov,_,hinc⟩ := cover_replacement hs hc hn
      obtain ⟨x,hx,hd⟩ := hit m q hcov
      have hh := hinc x hd
      have he := hab x hx
      simp [hh.2.1,hh.2.2] at he
    · apply Classical.byContradiction
      intro hn
      obtain ⟨m,q,_,hcov,_,hinc⟩ := cover_replacement hs hc hn
      obtain ⟨x,hx,hd⟩ := hit m q hcov
      have hh := hinc x hd
      have he := hab x hx
      simp [hh.2.1,hh.2.2] at he

-- Direct quantitative domination: for every nonempty difference a cover difference
-- exists whose containing members include all members containing the old difference.
theorem domination (hs : Separates U M) (hc : Closed U M) {a b : Fin n}
    (hd : ∃ x, Diff U M a b x) :
    ∃ m q, LeastCover U M m q ∧ (∃ x, Diff U M q m x) ∧
      ∀ c, InDiff U M a b c → InDiff U M q m c := by
  obtain ⟨m,q,_,hcov,hnon,hinc⟩ := cover_replacement hs hc (diff_not_below hd)
  exact ⟨m,q,hcov,hnon,fun c h x hx => h x (hinc x hx)⟩

-- Every member of a minimal separating projection is the unique
-- representative of exactly one least-cover block (at the level of sets).
def Essential (S : List α) (M : Fin n → α → Bool) : Prop :=
  ∀ x ∈ S, ∃ a b, a ≠ b ∧ ∀ y ∈ S, y ≠ x → M a y = M b y

theorem essential_blocks (hs : Separates U M) (hc : Closed U M)
    {S : List α} (hsub : ∀ x ∈ S, x ∈ U) (hS : Separates S M)
    (he : Essential S M) {x : α} (hx : x ∈ S) :
    ∃ m q, LeastCover U M m q ∧ Diff U M q m x ∧
      ∀ y ∈ S, Diff U M q m y → y = x := by
  classical
  obtain ⟨a,b,hn,hab⟩ := he x hx
  have hdiff : M a x ≠ M b x := by
    intro heq; apply hn; apply hS
    intro y hy
    by_cases h : y = x
    · simpa [h] using heq
    · exact hab y hy h
  have h : ∃ a' b', Diff U M a' b' x ∧
      ∀ y ∈ S, y ≠ x → M a' y = M b' y := by
    cases ha : M a x <;> cases hb : M b x
    · exact False.elim (hdiff (ha.trans hb.symm))
    · exact ⟨b,a,⟨hsub x hx,hb,ha⟩,fun y hy hne => (hab y hy hne).symm⟩
    · exact ⟨a,b,⟨hsub x hx,ha,hb⟩,hab⟩
    · exact False.elim (hdiff (ha.trans hb.symm))
  obtain ⟨a',b',hd,hagree⟩ := h
  obtain ⟨m,q,_,hcov,_,hinc⟩ := cover_replacement hs hc (diff_not_below ⟨x,hd⟩)
  obtain ⟨y,hy,hyD⟩ := (separates_iff_hits hs hc S hsub).mp hS m q hcov
  have hone : ∀ z ∈ S, Diff U M q m z → z = x := by
    intro z hz hdz
    apply Classical.byContradiction
    intro hne
    have hh := hinc z hdz
    have heq := hagree z hz hne
    simp [hh.2.1,hh.2.2] at heq
  have hyx := hone y hy hyD
  exact ⟨m,q,hcov,hyx ▸ hyD,hone⟩

-- If each chosen coordinate is the sole representative of some cover block,
-- removing it destroys separation.
theorem unique_reps_essential {S : List α}
    (h : ∀ x ∈ S, ∃ m q, LeastCover U M m q ∧ Diff U M q m x ∧
      ∀ y ∈ S, Diff U M q m y → y = x)
    (hsub : ∀ x ∈ S, x ∈ U) : Essential S M := by
  intro x hx
  obtain ⟨m,q,hcov,_,hu⟩ := h x hx
  refine ⟨m,q,hcov.2.1,?_⟩
  intro y hy hyne
  have hle := hcov.1 y (hsub y hy)
  cases hm : M m y <;> cases hq : M q y
  · rfl
  · exact False.elim (hyne (hu y hy ⟨hsub y hy,hq,hm⟩))
  · have hh := hle hm; simp [hq] at hh
  · rfl

noncomputable def freq (M : Fin n → α → Bool) (x : α) : Nat :=
  (List.finRange n).countP (fun i => M i x)

noncomputable def dfreq (U : List α) (M : Fin n → α → Bool) (a b : Fin n) : Nat := by
  classical
  exact (List.finRange n).countP (fun c => decide (InDiff U M a b c))

noncomputable def aboveCount (U : List α) (M : Fin n → α → Bool) (m : Fin n) : Nat := by
  classical
  exact (List.finRange n).countP (fun c => decide (¬ Below U M c m))

theorem cover_freq (hs : Separates U M) (hc : Closed U M) {m q : Fin n}
    (hcov : LeastCover U M m q) : dfreq U M q m = aboveCount U M m := by
  classical
  unfold dfreq aboveCount
  apply List.countP_congr
  intro c _
  by_cases h : InDiff U M q m c
  · have hh := (cover_contained hs hc hcov).mp h
    simp [h,hh]
  · have hh : ¬ (¬ Below U M c m) := fun h' => h ((cover_contained hs hc hcov).mpr h')
    simp [h,hh]

theorem difference_threshold (hs : Separates U M) (hc : Closed U M) (t : Nat) :
    (∃ a b, (∃ x, Diff U M a b x) ∧ t ≤ dfreq U M a b) ↔
      (∃ m q, LeastCover U M m q ∧ t ≤ aboveCount U M m) := by
  classical
  constructor
  · rintro ⟨a,b,hd,ht⟩
    obtain ⟨m,q,hcov,_,hdom⟩ := domination hs hc hd
    refine ⟨m,q,hcov,?_⟩
    have hle : dfreq U M a b ≤ dfreq U M q m := by
      unfold dfreq
      apply count_mono
      intro c _ h
      exact decide_eq_true (hdom c (of_decide_eq_true h))
    rw [cover_freq hs hc hcov] at hle
    omega
  · rintro ⟨m,q,hcov,ht⟩
    have hnot : ¬ Below U M q m := fun hqm => hcov.2.1 (below_antisymm hs hcov.1 hqm)
    exact ⟨q,m,not_below_diff hnot,by simpa [cover_freq hs hc hcov] using ht⟩

-- The intrinsic incidence representation has one column for each row with a
-- least strict upper row. It does not depend on choosing original coordinates.
noncomputable def canonicalGround (U : List α) (M : Fin n → α → Bool) : List (Fin n) := by
  classical
  exact (List.finRange n).filter (fun m => decide (∃ q, LeastCover U M m q))

noncomputable def canonicalIncidence (U : List α) (M : Fin n → α → Bool)
    (i m : Fin n) : Bool := by
  classical
  exact decide (¬ Below U M i m)

theorem canonical_mem (m : Fin n) : m ∈ canonicalGround U M ↔ ∃ q, LeastCover U M m q := by
  classical
  simp [canonicalGround]

theorem canonical_closed (hc : Closed U M) :
    Closed (canonicalGround U M) (canonicalIncidence U M) := by
  classical
  intro a b
  obtain ⟨c,hc⟩ := hc a b
  refine ⟨c,?_⟩
  intro m hm
  have h : Below U M c m ↔ Below U M a m ∧ Below U M b m := by
    exact ⟨fun h => ⟨below_trans (join_left hc) h,below_trans (join_right hc) h⟩,
      fun h => join_le hc h.1 h.2⟩
  unfold canonicalIncidence
  by_cases ha : Below U M a m <;> by_cases hb : Below U M b m <;> simp [h,ha,hb]

theorem canonical_separates (hs : Separates U M) (hc : Closed U M) :
    Separates (canonicalGround U M) (canonicalIncidence U M) := by
  classical
  intro a b heq
  have hdir : ∀ a b, (∀ m ∈ canonicalGround U M,
      canonicalIncidence U M a m = canonicalIncidence U M b m) → Below U M a b := by
    intro a b he
    apply Classical.byContradiction
    intro hn
    obtain ⟨m,q,hbm,hcov,⟨x,hx⟩,hi⟩ := cover_replacement hs hc hn
    have ha : ¬ Below U M a m := by
      intro h; have hh := h x hx.1 (hi x hx).2.1; simp [hx.2.2] at hh
    have hh := he m ((canonical_mem m).mpr ⟨q,hcov⟩)
    simp [canonicalIncidence,ha,hbm] at hh
  exact below_antisymm hs (hdir a b heq) (hdir b a (fun m hm => (heq m hm).symm))

def FranklIntrinsic : Prop := ∀ (n : Nat) (U : List (Fin n)) (M : Fin n → Fin n → Bool),
    1 < n → Separates U M → Closed U M → ∃ x ∈ U, n ≤ 2 * freq M x

theorem intrinsic_implies_difference (hF : FranklIntrinsic)
    (hs : Separates U M) (hc : Closed U M) (hn : 1 < n) :
    ∃ a b, (∃ x, Diff U M a b x) ∧ n ≤ 2 * dfreq U M a b := by
  classical
  obtain ⟨m,hm,hf⟩ := hF n (canonicalGround U M) (canonicalIncidence U M)
    hn (canonical_separates hs hc) (canonical_closed hc)
  obtain ⟨q,hcov⟩ := (canonical_mem m).mp hm
  have hnot : ¬ Below U M q m := fun hqm => hcov.2.1 (below_antisymm hs hcov.1 hqm)
  have heq : freq (canonicalIncidence U M) m = aboveCount U M m := rfl
  rw [heq] at hf
  exact ⟨q,m,not_below_diff hnot,by simpa [cover_freq hs hc hcov] using hf⟩

#print axioms cover_replacement
#print axioms cover_membership
#print axioms cover_contained
#print axioms blocks_disjoint
#print axioms separates_iff_hits
#print axioms domination
#print axioms essential_blocks
#print axioms unique_reps_essential
#print axioms cover_freq
#print axioms difference_threshold
#print axioms canonical_closed
#print axioms canonical_separates
#print axioms intrinsic_implies_difference
end UnionClosedCover17
