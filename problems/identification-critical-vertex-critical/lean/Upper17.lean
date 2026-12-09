import Critical17

namespace Critical17

-- On the fixed 17-cycle, rank increases from right to left within the
-- closed five-neighborhood of a chosen anchor.
def leftRank (a x : V) : Nat :=
  if cw a x ≤ 5 then 5 - cw a x else 22 - cw a x

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem arc_anchor_step : ∀ a t x : V,
    near a t = true → near a x = true → near t x = true →
    leftRank a x ≤ leftRank a t → cw t x ≤ 5 := by decide

theorem exists_max {α : Type} (f : α → Nat) (l : List α) (h : l ≠ []) :
    ∃ t ∈ l, ∀ x ∈ l, f x ≤ f t := by
  induction l with
  | nil => contradiction
  | cons a l ih =>
    by_cases hn : l = []
    · subst l
      exact ⟨a, by simp, by simp⟩
    · obtain ⟨t, ht, hmax⟩ := ih hn
      by_cases hle : f a ≤ f t
      · refine ⟨t, by simp [ht], ?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hle
        · exact hmax x hx
      · refine ⟨a, by simp, ?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with rfl | hx
        · exact Nat.le_refl _
        · exact Nat.le_trans (hmax x hx) (by omega)

def Clique (S : List V) : Prop := ∀ x ∈ S, ∀ y ∈ S, near x y = true

theorem clique_arc (S : List V) (hne : S ≠ []) (h : Clique S) :
    ∃ a ∈ S, ∃ b ∈ S, cw a b ≤ 5 ∧ (∀ x ∈ S, cw a x ≤ cw a b) := by
  cases S with
  | nil => contradiction
  | cons z zs =>
    obtain ⟨a, ha, hmax⟩ := exists_max (leftRank z) (z::zs) (by simp)
    have hz : z ∈ z :: zs := by simp
    have hspan : ∀ x ∈ z :: zs, cw a x ≤ 5 := by
      intro x hx
      exact arc_anchor_step z a x (h z hz a ha) (h z hz x hx) (h a ha x hx) (hmax x hx)
    obtain ⟨b, hb, hd⟩ := exists_max (cw a) (z::zs) (by simp)
    exact ⟨a, ha, b, hb, hspan b hb, hd⟩

def rel (a x : V) : V := ⟨cw a x, by unfold cw; omega⟩
def shift6 (x : V) : V := ⟨(x.val+6)%17, by omega⟩
def back6 (x : V) : V := ⟨(x.val+11)%17, by omega⟩

theorem rel_self : ∀ a : V, rel a a = 0 := by decide
theorem rel_inj : ∀ a x y : V, rel a x = rel a y → x = y := by decide
theorem rel_near : ∀ a x y : V, near (rel a x) (rel a y) = near x y := by decide
theorem rel_adj : ∀ a x y : V, adj (rel a x) (rel a y) = adj x y := by decide
theorem rel_shift6 : ∀ a x : V, rel a (shift6 x) = shift6 (rel a x) := by decide
theorem back_shift : ∀ x : V, back6 (shift6 x) = x := by decide

def arcSet (a b : V) : List V :=
  (List.finRange 17).filter (fun x => decide (cw a x ≤ cw a b))
def commonSet (a b : V) : List V :=
  (List.finRange 17).filter (fun x => near a x && near b x)

theorem arc_card : ∀ a b : V, cw a b ≤ 5 →
    (arcSet a b).length = cw a b + 1 := by decide

theorem common_card : ∀ a b : V, cw a b ≤ 5 →
    (commonSet a b).length = 11 - cw a b := by decide

-- A connected pair touching both arc endpoints, neither vertex in their
-- common closed neighborhood, has a vertex six steps before a gap in the arc.
def PairGap (a b x y : V) : Prop :=
  (cw a (shift6 x) ≤ cw a b ∧ near (shift6 x) x = false ∧ near (shift6 x) y = false) ∨
  (cw a (shift6 y) ≤ cw a b ∧ near (shift6 y) x = false ∧ near (shift6 y) y = false)

instance (a b x y : V) : Decidable (PairGap a b x y) := by unfold PairGap; infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem gap_zero : ∀ b x y : V,
    cw 0 b ≤ 5 → adj x y = true →
    (near 0 x = true ∨ near 0 y = true) →
    (near b x = true ∨ near b y = true) →
    (near 0 x && near b x) = false →
    (near 0 y && near b y) = false → PairGap 0 b x y := by decide

theorem cw_rel_zero : ∀ a x : V, cw 0 (rel a x) = cw a x := by decide

theorem gap_general (a b x y : V) (hd : cw a b ≤ 5) (he : adj x y = true)
    (ha : near a x = true ∨ near a y = true) (hb : near b x = true ∨ near b y = true)
    (hx : (near a x && near b x) = false) (hy : (near a y && near b y) = false) :
    PairGap a b x y := by
  have h := gap_zero (rel a b) (rel a x) (rel a y)
  rw [cw_rel_zero, rel_adj] at h
  have hn (z : V) : near 0 (rel a z) = near a z := by
    rw [← rel_self a, rel_near]
  rw [hn x, hn y, rel_near a b x, rel_near a b y] at h
  have h' := h hd he ha hb hx hy
  unfold PairGap at h' ⊢
  simp only [← rel_shift6, cw_rel_zero, rel_near] at h'
  exact h'


def without (A S : List V) : List V := A.filter (fun x => ! S.contains x)

theorem filter_partition {α : Type} (p : α → Bool) (L : List α) :
    (L.filter p).length + (L.filter (fun x => ! p x)).length = L.length := by
  induction L with
  | nil => rfl
  | cons a L ih =>
    cases h : p a <;> simp [h] <;> omega

theorem without_card (A S : List V) (ha : A.Nodup) (hs : S.Nodup) (hsub : S ⊆ A) :
    (without A S).length + S.length = A.length := by
  have h1 : (A.filter S.contains).length ≤ S.length := by
    apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist ha)
    intro x hx
    exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  have h2 : S.length ≤ (A.filter S.contains).length := by
    apply List.Nodup.length_le_of_subset hs
    intro x hx
    exact List.mem_filter.mpr ⟨hsub hx, List.contains_iff_mem.mpr hx⟩
  have hp := filter_partition S.contains A
  unfold without
  omega

def cover (a b : V) (S : List V) : List V :=
  without (commonSet a b) S ++ (without (arcSet a b) S).map back6

theorem cover_card (S : List V) (a b : V) (ha : a ∈ S) (hb : b ∈ S)
    (hs : S.Nodup) (hc : Clique S) (hd : cw a b ≤ 5) (harc : ∀ x ∈ S, cw a x ≤ cw a b) :
    (cover a b S).length + 2 * S.length = 12 := by
  have hA : S ⊆ arcSet a b := by
    intro x hx
    exact List.mem_filter.mpr ⟨List.mem_finRange x, decide_eq_true (harc x hx)⟩
  have hC : S ⊆ commonSet a b := by
    intro x hx
    exact List.mem_filter.mpr ⟨List.mem_finRange x, by simp [hc a ha x hx, hc b hb x hx]⟩
  have h1 := without_card (arcSet a b) S
    (List.Nodup.sublist List.filter_sublist (List.nodup_finRange 17)) hs hA
  have h2 := without_card (commonSet a b) S
    (List.Nodup.sublist List.filter_sublist (List.nodup_finRange 17)) hs hC
  rw [arc_card a b hd] at h1
  rw [common_card a b hd] at h2
  simp [cover]
  omega

theorem mem_without (A S : List V) (x : V) :
    x ∈ without A S ↔ x ∈ A ∧ x ∉ S := by
  simp [without, List.contains_eq_mem]

theorem adj_near {a b : V} (h : adj a b = true) : near a b = true := by
  exact (Bool.and_eq_true _ _ ▸ h).2

theorem pair_cover (S : List V) (a b x y : V) (ha : a ∈ S) (hb : b ∈ S)
    (hd : cw a b ≤ 5) (he : adj x y = true) (hx : x ∉ S) (hy : y ∉ S)
    (ht : ∀ z ∈ S, adj z x = true ∨ adj z y = true) :
    x ∈ cover a b S ∨ y ∈ cover a b S := by
  by_cases hxc : (near a x && near b x) = true
  · left
    apply List.mem_append_left
    exact (mem_without _ _ _).mpr ⟨List.mem_filter.mpr ⟨List.mem_finRange x,hxc⟩,hx⟩
  by_cases hyc : (near a y && near b y) = true
  · right
    apply List.mem_append_left
    exact (mem_without _ _ _).mpr ⟨List.mem_filter.mpr ⟨List.mem_finRange y,hyc⟩,hy⟩
  have hnear (z : V) (hz : z ∈ S) : near z x = true ∨ near z y = true :=
    (ht z hz).imp adj_near adj_near
  have hg := gap_general a b x y hd he (hnear a ha) (hnear b hb)
    (Bool.eq_false_iff.mpr hxc) (Bool.eq_false_iff.mpr hyc)
  have hgap (g : V) (h1 : cw a g ≤ cw a b) (h2 : near g x = false) (h3 : near g y = false) :
      g ∈ without (arcSet a b) S := by
    apply (mem_without _ _ _).mpr
    refine ⟨List.mem_filter.mpr ⟨List.mem_finRange g,decide_eq_true h1⟩,?_⟩
    intro hm
    rcases hnear g hm with h | h <;> simp_all
  rcases hg with ⟨h1,h2,h3⟩ | ⟨h1,h2,h3⟩
  · left
    apply List.mem_append_right
    exact List.mem_map.mpr ⟨shift6 x,hgap (shift6 x) h1 h2 h3,back_shift x⟩
  · right
    apply List.mem_append_right
    exact List.mem_map.mpr ⟨shift6 y,hgap (shift6 y) h1 h2 h3,back_shift y⟩

-- The rest of the proof does not enumerate branch models: all lists, all
-- branch sizes, and all unused-vertex possibilities are covered symbolically.
def singles : List (List V) → List V
  | [] => []
  | [x]::L => x::singles L
  | _::L => singles L

def pairCount : List (List V) → Nat
  | [] => 0
  | b::L => (if b.length = 2 then 1 else 0) + pairCount L

theorem mem_singles (L : List (List V)) (x : V) : x ∈ singles L ↔ [x] ∈ L := by
  induction L with
  | nil => simp [singles]
  | cons b L ih =>
    cases b with
    | nil => simp [singles, ih]
    | cons y ys =>
      cases ys with
      | nil => simp [singles, ih]
      | cons z zs => simp [singles, ih]

theorem singles_sublist (L : List (List V)) : (singles L).Sublist L.flatten := by
  induction L with
  | nil => exact List.Sublist.refl _
  | cons b L ih =>
    cases b with
    | nil => simpa [singles] using ih
    | cons x xs =>
      cases xs with
      | nil => simpa [singles] using ih.cons_cons x
      | cons y ys =>
        simp only [singles,List.flatten_cons]
        exact ih.trans (List.sublist_append_right _ _)

theorem pairCount_le (L : List (List V)) : pairCount L ≤ L.length := by
  induction L with
  | nil => simp [pairCount]
  | cons b L ih =>
    simp only [pairCount,List.length_cons]
    split <;> omega

theorem branch_count (L : List (List V)) (hne : ∀ b ∈ L, b ≠ []) :
    3 * L.length ≤ L.flatten.length + 2 * (singles L).length + pairCount L := by
  induction L with
  | nil => decide
  | cons b L ih =>
    have ht := ih (fun c hc => hne c (List.mem_cons_of_mem _ hc))
    have hb := hne b (by simp)
    cases b with
    | nil => contradiction
    | cons x xs =>
      cases xs with
      | nil => simp [singles,pairCount] at *; omega
      | cons y ys =>
        cases ys with
        | nil => simp [singles,pairCount] at *; omega
        | cons z zs => simp [singles,pairCount] at *; omega

theorem pairCount_filter (L : List (List V)) (C : List V)
    (h : ∀ x y, [x,y] ∈ L → x ∈ C ∨ y ∈ C) :
    pairCount L ≤ (L.flatten.filter C.contains).length := by
  induction L with
  | nil => simp [pairCount]
  | cons b L ih =>
    have ht := ih (fun x y hxy => h x y (List.mem_cons_of_mem _ hxy))
    simp only [pairCount,List.flatten_cons,List.filter_append,List.length_append]
    split
    · rename_i hlen
      cases b with
      | nil => simp at hlen
      | cons x xs =>
        cases xs with
        | nil => simp at hlen
        | cons y ys =>
          have hz : ys = [] := by
            apply List.eq_nil_of_length_eq_zero
            simp only [List.length_cons] at hlen
            omega
          subst ys
          have hc := h x y (by simp)
          have hpos : 0 < ([x,y].filter C.contains).length := by
            apply List.length_pos_iff.mpr
            intro hz
            rcases hc with hc | hc
            · have hm : x ∈ [x,y].filter C.contains :=
                List.mem_filter.mpr ⟨by simp,List.contains_iff_mem.mpr hc⟩
              rw [hz] at hm
              simp at hm
            · have hm : y ∈ [x,y].filter C.contains :=
                List.mem_filter.mpr ⟨by simp,List.contains_iff_mem.mpr hc⟩
              rw [hz] at hm
              simp at hm
          omega
    · omega

-- A symmetric list-pairwise relation holds between any distinct members.
theorem pairwise_members {α : Type} (R : α → α → Prop)
    (sym : ∀ a b, R a b → R b a) (L : List α) (h : L.Pairwise R)
    (a b : α) (ha : a ∈ L) (hb : b ∈ L) (hne : a ≠ b) : R a b := by
  induction L with
  | nil => simp at ha
  | cons c L ih =>
    obtain ⟨hc,ht⟩ := List.pairwise_cons.mp h
    rcases List.mem_cons.mp ha with hac | hat
    · rcases List.mem_cons.mp hb with hbc | hbt
      · exact False.elim (hne (hac.trans hbc.symm))
      · rw [hac]
        exact hc b hbt
    · rcases List.mem_cons.mp hb with hbc | hbt
      · rw [hbc]
        exact sym _ _ (hc a hat)
      · exact ih ht hat hbt

theorem touch_symm (b c : List V) (h : touch adj b c = true) : touch adj c b = true := by
  obtain ⟨x,hx,h⟩ := List.any_eq_true.mp h
  obtain ⟨y,hy,hxy⟩ := List.any_eq_true.mp h
  exact List.any_eq_true.mpr ⟨y,hy,List.any_eq_true.mpr ⟨x,hx,by rw [adj_symm]; exact hxy⟩⟩

theorem disjoint_members (L : List (List V)) (hn : L.flatten.Nodup)
    (b c : List V) (hb : b ∈ L) (hc : c ∈ L) (hne : b ≠ c) (x : V) (hx : x ∈ b) :
    x ∉ c := by
  induction L with
  | nil => simp at hb
  | cons a L ih =>
    obtain ⟨_,ht,hd⟩ := List.nodup_append.mp hn
    rcases List.mem_cons.mp hb with hba | hbt
    · rcases List.mem_cons.mp hc with hca | hct
      · exact False.elim (hne (hba.trans hca.symm))
      · intro hm
        rw [hba] at hx
        exact hd x hx x (List.mem_flatten.mpr ⟨c,hct,hm⟩) rfl
    · rcases List.mem_cons.mp hc with hca | hct
      · intro hm
        rw [hca] at hm
        exact hd x hm x (List.mem_flatten.mpr ⟨b,hbt,hx⟩) rfl
      · exact ih ht hbt hct

theorem singles_clique (L : List (List V)) (h : WeakModel adj L) : Clique (singles L) := by
  intro x hx y hy
  by_cases he : x = y
  · subst y
    exact near_self x
  have htouch := pairwise_members (fun b c => touch adj b c = true) touch_symm L h.2.2.2
    [x] [y] ((mem_singles L x).mp hx) ((mem_singles L y).mp hy) (by simpa using he)
  have hadj : adj x y = true := by simpa [touch] using htouch
  exact adj_near hadj

theorem pairCount_cover_bound (L : List (List V)) (h : WeakModel adj L) (hne : singles L ≠ []) :
    pairCount L + 2 * (singles L).length ≤ 12 := by
  let S := singles L
  have hs : S.Nodup := List.Nodup.sublist (singles_sublist L) h.1
  have hc : Clique S := singles_clique L h
  obtain ⟨a,ha,b,hb,hd,harc⟩ := clique_arc S hne hc
  have hcard := cover_card S a b ha hb hs hc hd harc
  have hhit : ∀ x y, [x,y] ∈ L → x ∈ cover a b S ∨ y ∈ cover a b S := by
    intro x y hxy
    have hx : x ∉ S := by
      intro hm
      have hd' := disjoint_members L h.1 [x,y] [x] hxy ((mem_singles L x).mp hm) (by simp) x (by simp)
      simp at hd'
    have hy : y ∉ S := by
      intro hm
      have hd' := disjoint_members L h.1 [x,y] [y] hxy ((mem_singles L y).mp hm) (by simp) y (by simp)
      simp at hd'
    apply pair_cover S a b x y ha hb hd (h.2.2.1 x y hxy) hx hy
    intro z hz
    have ht := pairwise_members (fun b c => touch adj b c = true) touch_symm L h.2.2.2
      [z] [x,y] ((mem_singles L z).mp hz) hxy (by simp)
    simpa [touch] using ht
  have hp := pairCount_filter L (cover a b S) hhit
  have hf : (L.flatten.filter (cover a b S).contains).length ≤ (cover a b S).length := by
    apply List.Nodup.length_le_of_subset (List.Nodup.sublist List.filter_sublist h.1)
    intro x hx
    exact List.contains_iff_mem.mp (List.mem_filter.mp hx).2
  change pairCount L + 2 * S.length ≤ 12
  omega

theorem no_ten_minor (L : List (List V)) (h : WeakModel adj L) : L.length ≤ 9 := by
  have hn : L.flatten.length ≤ 17 := by
    have hb := List.Nodup.length_le_of_subset h.1
      (show L.flatten ⊆ List.finRange 17 from fun {x} _ => List.mem_finRange x)
    simpa using hb
  have hc := branch_count L h.2.1
  have hp := pairCount_le L
  by_cases hs : singles L = []
  · rw [hs] at hc
    simp only [List.length_nil, Nat.mul_zero, Nat.add_zero] at hc
    omega
  · have hb := pairCount_cover_bound L h hs
    omega

theorem no_ten_model (L : List (List V)) (h : Model adj L) : L.length ≤ 9 :=
  no_ten_minor L (model_weak adj L h)

end Critical17
