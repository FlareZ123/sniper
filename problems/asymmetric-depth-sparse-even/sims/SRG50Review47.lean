import Std

/-! Independent formal lemmas for the SRG50 partial-isomorphism decision.
    No assumption that the two shores coincide. No opaque numerical oracle.
    The large negative search is executed by a separate exact C++ program;
    this file proves the abstract pruning/capacity logic and the explicit
    positive witness and graph arithmetic. -/
namespace SRG50Review47

abbrev Pair := Nat × Nat

def InjectivePairs (p : List Pair) : Prop :=
  (p.map Prod.fst).Nodup ∧ (p.map Prod.snd).Nodup

def PartialIso (adj : Nat → Nat → Bool) (p : List Pair) : Prop :=
  InjectivePairs p ∧ ∀ x ∈ p, ∀ y ∈ p, adj x.1 y.1 = adj x.2 y.2

def Moved (p : List Pair) : Prop := ∃ x ∈ p, x.1 ≠ x.2

theorem sublist_iso {adj : Nat → Nat → Bool} {p q : List Pair}
    (hs : q.Sublist p) (h : PartialIso adj p) : PartialIso adj q := by
  refine ⟨⟨(hs.map Prod.fst).nodup h.1.1, (hs.map Prod.snd).nodup h.1.2⟩, ?_⟩
  intro x hx y hy
  exact h.2 x (hs.subset hx) y (hs.subset hy)

def inv (p : List Pair) : List Pair := p.map Prod.swap

theorem inverse_iso {adj : Nat → Nat → Bool} {p : List Pair}
    (h : PartialIso adj p) : PartialIso adj (inv p) := by
  constructor
  · unfold InjectivePairs inv
    simp only [List.map_map]
    exact ⟨h.1.2, h.1.1⟩
  · intro x hx y hy
    obtain ⟨x', hx', rfl⟩ := List.mem_map.mp hx
    obtain ⟨y', hy', rfl⟩ := List.mem_map.mp hy
    exact (h.2 x' hx' y' hy').symm

-- A cover of the allowed edges bounds every injective pair list by its
-- total number of (left plus right, hence separately tagged) vertices.
theorem vertex_cover_bound (p : List Pair) (L R : List Nat)
    (hi : InjectivePairs p)
    (hc : ∀ e ∈ p, e.1 ∈ L ∨ e.2 ∈ R) : p.length ≤ L.length + R.length := by
  induction p generalizing L R with
  | nil => simp
  | cons e p ih =>
    have hl := List.nodup_cons.mp hi.1
    have hr := List.nodup_cons.mp hi.2
    have ht : InjectivePairs p := ⟨hl.2, hr.2⟩
    have he := hc e (by simp)
    rcases he with he | he
    · have hcov : ∀ f ∈ p, f.1 ∈ L.erase e.1 ∨ f.2 ∈ R := by
        intro f hf
        have hne : f.1 ≠ e.1 := by
          intro heq
          apply hl.1
          rw [← heq]
          exact List.mem_map.mpr ⟨f, hf, rfl⟩
        rcases hc f (by simp [hf]) with hL | hR
        · exact Or.inl ((List.mem_erase_of_ne hne).mpr hL)
        · exact Or.inr hR
      have hb := ih (L.erase e.1) R ht hcov
      have hd := List.length_erase_of_mem he
      have hp : 0 < L.length := List.length_pos_of_mem he
      simp only [List.length_cons]
      omega
    · have hcov : ∀ f ∈ p, f.1 ∈ L ∨ f.2 ∈ R.erase e.2 := by
        intro f hf
        have hne : f.2 ≠ e.2 := by
          intro heq
          apply hr.1
          rw [← heq]
          exact List.mem_map.mpr ⟨f, hf, rfl⟩
        rcases hc f (by simp [hf]) with hL | hR
        · exact Or.inl hL
        · exact Or.inr ((List.mem_erase_of_ne hne).mpr hR)
      have hb := ih L (R.erase e.2) ht hcov
      have hd := List.length_erase_of_mem he
      have hp : 0 < R.length := List.length_pos_of_mem he
      simp only [List.length_cons]
      omega

structure Cell where
  L : List Nat
  R : List Nat

def inCell (p : Pair) (c : Cell) : Prop := p.1 ∈ c.L ∧ p.2 ∈ c.R

def allowed (p : Pair) (C : List Cell) : Prop := ∃ c ∈ C, inCell p c

def cap (C : List Cell) : Nat := (C.map (fun c => min c.L.length c.R.length)).sum

def leftCover : List Cell → List Nat
  | [] => []
  | c::cs => (if c.L.length ≤ c.R.length then c.L else []) ++ leftCover cs

def rightCover : List Cell → List Nat
  | [] => []
  | c::cs => (if c.L.length ≤ c.R.length then [] else c.R) ++ rightCover cs

theorem cover_lengths (C : List Cell) :
    (leftCover C).length + (rightCover C).length = cap C := by
  induction C with
  | nil => rfl
  | cons c cs ih =>
    simp only [leftCover, rightCover, cap, List.map_cons, List.sum_cons,
      List.length_append]
    change (if c.L.length ≤ c.R.length then c.L else []).length +
      (leftCover cs).length + ((if c.L.length ≤ c.R.length then [] else c.R).length +
      (rightCover cs).length) = min c.L.length c.R.length + cap cs
    by_cases h : c.L.length ≤ c.R.length
    · simp [h, Nat.min_eq_left h]
      omega
    · have h' : c.R.length ≤ c.L.length := by omega
      simp [h, Nat.min_eq_right h']
      omega

theorem cell_cover {p : Pair} {C : List Cell} (h : allowed p C) :
    p.1 ∈ leftCover C ∨ p.2 ∈ rightCover C := by
  induction C with
  | nil => simp [allowed] at h
  | cons c cs ih =>
    obtain ⟨d, hd, he⟩ := h
    rcases List.mem_cons.mp hd with hdc | hd
    · subst d
      by_cases h' : c.L.length ≤ c.R.length
      · left; simp [leftCover, h', he.1]
      · right; simp [rightCover, h', he.2]
    · rcases ih ⟨d, hd, he⟩ with hl | hr
      · left; simp [leftCover, hl]
      · right; simp [rightCover, hr]

theorem cell_capacity (C : List Cell) (p : List Pair)
    (hi : InjectivePairs p) (ha : ∀ e ∈ p, allowed e C) : p.length ≤ cap C := by
  rw [← cover_lengths]
  exact vertex_cover_bound p (leftCover C) (rightCover C) hi
    (fun e he => cell_cover (ha e he))

-- Keep both the proposed pair and all other pairs for this relaxation.
-- It partitions by the two adjacency-to-pivot bits. Equal adjacency is
-- the only condition needed for the following sound upper bound.
def split (adj : Nat → Nat → Bool) (uv : Pair) : List Cell → List Cell
  | [] => []
  | c::cs => ⟨c.L.filter (adj uv.1), c.R.filter (adj uv.2)⟩ ::
      ⟨c.L.filter (fun x => !(adj uv.1 x)), c.R.filter (fun x => !(adj uv.2 x))⟩ ::
      split adj uv cs

theorem split_allowed (adj : Nat → Nat → Bool) (uv e : Pair) (C : List Cell)
    (ha : allowed e C) (he : adj uv.1 e.1 = adj uv.2 e.2) :
    allowed e (split adj uv C) := by
  induction C with
  | nil => simp [allowed] at ha
  | cons c cs ih =>
    obtain ⟨d, hd, hmem⟩ := ha
    rcases List.mem_cons.mp hd with hdc | hd
    · subst d
      by_cases hb : adj uv.1 e.1 = true
      · refine ⟨⟨c.L.filter (adj uv.1), c.R.filter (adj uv.2)⟩, by simp [split], ?_⟩
        exact ⟨List.mem_filter.mpr ⟨hmem.1, hb⟩, List.mem_filter.mpr ⟨hmem.2, he ▸ hb⟩⟩
      · have hb' : adj uv.1 e.1 = false := by cases h : adj uv.1 e.1 <;> simp_all
        refine ⟨⟨c.L.filter (fun x => !(adj uv.1 x)), c.R.filter (fun x => !(adj uv.2 x))⟩, by simp [split], ?_⟩
        exact ⟨List.mem_filter.mpr ⟨hmem.1, by simp [hb']⟩,
          List.mem_filter.mpr ⟨hmem.2, by simp [← he, hb']⟩⟩
    · obtain ⟨d', hd', hmem'⟩ := ih ⟨d, hd, hmem⟩
      exact ⟨d', by simp [split, hd'], hmem'⟩

theorem pair_lookahead (adj : Nat → Nat → Bool) (C : List Cell) (p : List Pair)
    (hi : PartialIso adj p) (ha : ∀ e ∈ p, allowed e C) (uv : Pair) (huv : uv ∈ p) :
    p.length ≤ cap (split adj uv C) := by
  exact cell_capacity _ _ hi.1 (fun e he => split_allowed adj uv e C (ha e he) (hi.2 uv huv e he))

-- This is the new matching-pruning soundness statement in certificate form:
-- covers need only cover pairs that pass pair lookahead. Any such cover is
-- valid even if the procedure that generated it is not trusted.
theorem lookahead_cover_bound (adj : Nat → Nat → Bool) (C : List Cell)
    (p : List Pair) (k : Nat) (L R : List Nat)
    (hi : PartialIso adj p) (ha : ∀ e ∈ p, allowed e C) (hk : k ≤ p.length)
    (hc : ∀ e, allowed e C → k ≤ cap (split adj e C) → e.1 ∈ L ∨ e.2 ∈ R) :
    k ≤ L.length + R.length := by
  have h := vertex_cover_bound p L R hi.1 (fun e he =>
    hc e (ha e he) (Nat.le_trans hk (pair_lookahead adj C p hi ha e he)))
  exact Nat.le_trans hk h

-- Omission: if a smaller shore is fully required by the elementary
-- capacity, excluding one member reduces its available slots by one.
theorem smaller_shore_omission (L R : List Nat) (x : Nat)
    (hx : x ∈ L) (h : L.length ≤ R.length) :
    min (L.erase x).length R.length + 1 = min L.length R.length := by
  have hlen := List.length_erase_of_mem hx
  have hp := List.length_pos_of_mem hx
  simp [Nat.min_eq_left h, hlen]
  omega

-- In a valid state each diagonal candidate already agrees with all
-- previously chosen pairs; diagonal pairs agree with each other identically.
theorem fixed_extension (adj : Nat → Nat → Bool) (p : List Pair) (F : List Nat)
    (hi : PartialIso adj p) (hf : F.Nodup)
    (hfree : ∀ x ∈ F, x ∉ p.map Prod.fst ∧ x ∉ p.map Prod.snd)
    (hc : ∀ e ∈ p, ∀ x ∈ F, adj e.1 x = adj e.2 x ∧ adj x e.1 = adj x e.2) :
    PartialIso adj (p ++ F.map (fun x => (x,x))) := by
  constructor
  · unfold InjectivePairs
    simp only [List.map_append, List.map_map, Function.comp_def]
    change (p.map Prod.fst ++ F.map id).Nodup ∧ (p.map Prod.snd ++ F.map id).Nodup
    simp only [List.map_id]
    constructor
    · exact List.nodup_append.mpr ⟨hi.1.1, hf, fun a ha b hb heq => (hfree b hb).1 (heq ▸ ha)⟩
    · exact List.nodup_append.mpr ⟨hi.1.2, hf, fun a ha b hb heq => (hfree b hb).2 (heq ▸ ha)⟩
  · intro x hx y hy
    rcases List.mem_append.mp hx with hx | hx <;> rcases List.mem_append.mp hy with hy | hy
    · exact hi.2 x hx y hy
    · obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hy
      exact (hc x hx a ha).1
    · obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
      exact (hc y hy a ha).2
    · obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
      obtain ⟨b, _, rfl⟩ := List.mem_map.mp hy
      rfl

-- Restriction to any positive rank while retaining a moved pair.
theorem perm_iso {adj : Nat → Nat → Bool} {p q : List Pair}
    (hpq : p.Perm q) (h : PartialIso adj p) : PartialIso adj q := by
  refine ⟨⟨(hpq.map Prod.fst).nodup_iff.mp h.1.1,
    (hpq.map Prod.snd).nodup_iff.mp h.1.2⟩, ?_⟩
  intro x hx y hy
  exact h.2 x (hpq.mem_iff.mpr hx) y (hpq.mem_iff.mpr hy)

theorem restrict_rank {adj : Nat → Nat → Bool} {p : List Pair} (h : PartialIso adj p)
    (hm : Moved p) (r : Nat) (hr : 0 < r) (hle : r ≤ p.length) :
    ∃ q : List Pair, q.length = r ∧ PartialIso adj q ∧ Moved q ∧ q ⊆ p := by
  obtain ⟨e, he, hne⟩ := hm
  let w := e :: p.erase e
  have hw : p.Perm w := List.perm_cons_erase he
  let q := w.take r
  refine ⟨q, ?_, sublist_iso (List.take_sublist r w) (perm_iso hw h), ?_, ?_⟩
  · simp [q, List.length_take, ← hw.length_eq, Nat.min_eq_left hle]
  · refine ⟨e, ?_, hne⟩
    obtain ⟨r', rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hr)
    simp [q, w]
  · intro x hx
    exact hw.mem_iff.mpr (List.mem_of_mem_take hx)

def movedEnds (p : List Pair) : List Nat :=
  p.flatMap (fun e => if e.1 = e.2 then [] else [e.1, e.2])

theorem mem_movedEnds (x : Nat) (p : List Pair) : x ∈ movedEnds p ↔
    ∃ e ∈ p, e.1 ≠ e.2 ∧ (x = e.1 ∨ x = e.2) := by
  unfold movedEnds
  rw [List.mem_flatMap]
  constructor
  · rintro ⟨e, he, hx⟩
    by_cases h : e.1 = e.2
    · simp [h] at hx
    · exact ⟨e, he, h, by simpa [h] using hx⟩
  · rintro ⟨e, he, hn, hx⟩
    exact ⟨e, he, by simpa [hn] using hx⟩

theorem least_list (l : List Nat) (hne : l ≠ []) : ∃ a ∈ l, ∀ b ∈ l, a ≤ b := by
  induction l with
  | nil => contradiction
  | cons x xs ih =>
    by_cases hxs : xs = []
    · subst xs
      exact ⟨x, by simp, by simp⟩
    · obtain ⟨a, ha, hmin⟩ := ih hxs
      by_cases h : x ≤ a
      · refine ⟨x, by simp, ?_⟩
        intro b hb
        rcases List.mem_cons.mp hb with rfl | hb
        · exact Nat.le_refl _
        · exact Nat.le_trans h (hmin b hb)
      · refine ⟨a, by simp [ha], ?_⟩
        intro b hb
        rcases List.mem_cons.mp hb with rfl | hb
        · omega
        · exact hmin b hb

-- Inversion is essential: the least moved endpoint can be an image only.
theorem normalize_seed {adj : Nat → Nat → Bool} {p : List Pair}
    (h : PartialIso adj p) (hm : Moved p) :
    ∃ q : List Pair, ∃ a b : Nat, (q = p ∨ q = inv p) ∧ q.length = p.length ∧
      PartialIso adj q ∧ (a,b) ∈ q ∧ a < b ∧
      ∀ e ∈ q, e.1 ≠ e.2 → a ≤ e.1 ∧ a ≤ e.2 := by
  have hn : movedEnds p ≠ [] := by
    obtain ⟨e, he, hne⟩ := hm
    have hh := (mem_movedEnds e.1 p).mpr ⟨e, he, hne, Or.inl rfl⟩
    intro hz
    simp [hz] at hh
  obtain ⟨a, ha, hmin⟩ := least_list _ hn
  have hboth : ∀ e ∈ p, e.1 ≠ e.2 → a ≤ e.1 ∧ a ≤ e.2 := by
    intro e he hne
    exact ⟨hmin _ ((mem_movedEnds _ _).mpr ⟨e,he,hne,Or.inl rfl⟩),
      hmin _ ((mem_movedEnds _ _).mpr ⟨e,he,hne,Or.inr rfl⟩)⟩
  obtain ⟨e, he, hne, hside⟩ := (mem_movedEnds a p).mp ha
  rcases hside with hs | hs
  · refine ⟨p, a, e.2, Or.inl rfl, rfl, h, ?_, ?_, hboth⟩
    · rw [hs]; exact he
    · have hh := (hboth e he hne).2
      omega
  · refine ⟨inv p, a, e.1, Or.inr rfl, by simp [inv], inverse_iso h, ?_, ?_, ?_⟩
    · exact List.mem_map.mpr ⟨e, he, by simp [Prod.swap, hs]⟩
    · have hh := (hboth e he hne).1
      omega
    · intro x hx hnx
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      have hyne : y.1 ≠ y.2 := by simpa [Prod.swap, ne_comm] using hnx
      exact ⟨(hboth y hy hyne).2, (hboth y hy hyne).1⟩

-- Root cells are singleton compatible low fixed vertices and the two
-- high-shore adjacency signature rectangles.
def rootCells (adj : Nat → Nat → Bool) (n a b : Nat) : List Cell :=
  ((List.range a).filter (fun i => adj a i == adj b i)).map (fun i => ⟨[i],[i]⟩) ++
  split adj (a,b) [⟨(List.range n).filter (fun i => a ≤ i && i != a),
    (List.range n).filter (fun i => a ≤ i && i != b)⟩]

theorem root_pair_allowed (adj : Nat → Nat → Bool) (n a b : Nat) (e : Pair)
    (hl : e.1 < n) (hr : e.2 < n) (hf : e.1 ≠ a) (hg : e.2 ≠ b)
    (hm : e.1 ≠ e.2 → a ≤ e.1 ∧ a ≤ e.2)
    (he : adj a e.1 = adj b e.2) : allowed e (rootCells adj n a b) := by
  by_cases h : e.1 < a ∨ e.2 < a
  · have hh : e.1 = e.2 := by
      apply Classical.byContradiction
      intro hn
      have h' := hm hn
      omega
    have hx : e.1 < a := by omega
    have hcompat : (adj a e.1 == adj b e.1) = true := by simpa [← hh] using he
    refine ⟨⟨[e.1],[e.1]⟩, ?_, ?_⟩
    · apply List.mem_append.mpr
      left
      exact List.mem_map.mpr ⟨e.1,List.mem_filter.mpr ⟨List.mem_range.mpr hx,hcompat⟩,rfl⟩
    · simp [inCell, hh]
  · have h1 : a ≤ e.1 := by omega
    have h2 : a ≤ e.2 := by omega
    let c : Cell := ⟨(List.range n).filter (fun i => a ≤ i && i != a),
      (List.range n).filter (fun i => a ≤ i && i != b)⟩
    have hc : allowed e [c] := by
      refine ⟨c, by simp, ?_⟩
      simp [inCell, c, List.mem_filter, List.mem_range, hl, hr, h1, h2, hf, hg]
    obtain ⟨d,hd,hmem⟩ := split_allowed adj (a,b) e [c] hc he
    exact ⟨d, List.mem_append.mpr (Or.inr hd), hmem⟩

-- Given a moved seed in a normalized complete pair list, erase that
-- seed to get the required remaining list in the exact root cells.
theorem normalized_root_complete (adj : Nat → Nat → Bool) (n a b : Nat) (p : List Pair)
    (hi : PartialIso adj p) (hseed : (a,b) ∈ p)
    (hb : ∀ e ∈ p, e.1 < n ∧ e.2 < n)
    (hm : ∀ e ∈ p, e.1 ≠ e.2 → a ≤ e.1 ∧ a ≤ e.2) :
    ∃ q : List Pair, q.length + 1 = p.length ∧ PartialIso adj q ∧
      ∀ e ∈ q, allowed e (rootCells adj n a b) := by
  let q := p.erase (a,b)
  have hperm : p.Perm ((a,b)::q) := List.perm_cons_erase hseed
  have hiso : PartialIso adj ((a,b)::q) := perm_iso hperm hi
  have hprojL := List.nodup_cons.mp hiso.1.1
  have hprojR := List.nodup_cons.mp hiso.1.2
  refine ⟨q, ?_, sublist_iso List.erase_sublist hi, ?_⟩
  · have h := hperm.length_eq; simp at h; omega
  · intro e he
    have he' : e ∈ p := List.erase_subset he
    have hl : e.1 ≠ a := by
      intro h; apply hprojL.1; exact List.mem_map.mpr ⟨e,he,h⟩
    have hr : e.2 ≠ b := by
      intro h; apply hprojR.1; exact List.mem_map.mpr ⟨e,he,h⟩
    exact root_pair_allowed adj n a b e (hb e he').1 (hb e he').2 hl hr (hm e he') (hi.2 (a,b) hseed e he')

-- This connects exhaustive negative root decisions to the original
-- rank statement, including rank larger than the tested value. The
-- premise 'excluded' is the separately executed finite search.
theorem no_rank_from_root (adj : Nat → Nat → Bool) (n r : Nat) (hr : 0 < r)
    (excluded : ∀ a b, a < b → b < n → ∀ q : List Pair,
      q.length + 1 = r → PartialIso adj q →
      (∀ e ∈ q, allowed e (rootCells adj n a b)) → False)
    (p : List Pair) (hi : PartialIso adj p) (hm : Moved p)
    (hb : ∀ e ∈ p, e.1 < n ∧ e.2 < n) : p.length < r := by
  apply Classical.byContradiction
  intro hn
  have hle : r ≤ p.length := by omega
  obtain ⟨q,hq,hiq,hmq,hsub⟩ := restrict_rank hi hm r hr hle
  obtain ⟨w,a,b,hw,hlen,hiw,hseed,hab,hmin⟩ := normalize_seed hiq hmq
  have hwbound : ∀ e ∈ w, e.1 < n ∧ e.2 < n := by
    intro e he
    rcases hw with rfl | rfl
    · exact hb e (hsub he)
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp he
      exact ⟨(hb x (hsub hx)).2,(hb x (hsub hx)).1⟩
  obtain ⟨z,hz,hiz,hallow⟩ := normalized_root_complete adj n a b w hiw hseed hwbound hmin
  exact excluded a b hab (hwbound (a,b) hseed).2 z (by omega) hiz hallow

-- The immutable SRG50 witness. Row bits are indexed from zero.
def rows : List Nat := [4194302,17175675901,17575018761467,1108428097336631,265945331386895,314622612492303,851959679730439,865606171929607,682834510581835,488745983289427,216289758224525,751058048189077,327049220022569,1057910992426633,232587248676977,941663699534289,572500636900625,176395505158241,604255385998497,354680778762785,166321107588929,136652194721665,221729943904646,10291739636230,990422489825338,756694063154762,253244716226954,676364479669042,636006334298194,169437761488018,502574392429922,338238664934818,664680922438306,317679068198594,652333769493548,627297721999692,398574953995340,191601079202868,375097037852884,392643784558164,1021191973525908,620368231950564,786017891387236,444449136155428,398356642841272,21691969706776,22906610967832,858857753701912,732080414175976,429965334391240]

def A (i j : Nat) : Bool := Nat.testBit rows[i]! j

def vertices : List Nat := List.range 50

def deg (i : Nat) : Nat := (vertices.filter (A i)).length

def common (i j : Nat) : Nat := (vertices.filter (fun k => A i k && A j k)).length

def diffOutside (i j : Nat) : Nat := (vertices.filter (fun k => k != i && k != j && (A i k != A j k))).length

def witness : List Pair := [(0,1),(1,0)] ++ ([2,3,4,5,6,7,8,9] ++ List.range' 34 16).map (fun x => (x,x))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem graph_degree : ∀ i : Fin 50, A i i = false ∧ rows[i.val]! < 2^50 ∧ deg i = 21 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem graph_pairs : ∀ i j : Fin 50, A i j = A j i ∧ (i ≠ j → common i j = (if A i j then 8 else 9) ∧ diffOutside i j = 24) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem witness_check : witness.length = 26 ∧ (witness.map Prod.fst).Nodup ∧ (witness.map Prod.snd).Nodup ∧
    (witness.all (fun e => e.1 < 50 && e.2 < 50)) = true ∧
    (witness.all (fun e => witness.all (fun f => A e.1 f.1 == A e.2 f.2))) = true := by decide

theorem witness_iso : PartialIso A witness ∧ Moved witness ∧ witness.length = 26 := by
  refine ⟨⟨⟨witness_check.2.1, witness_check.2.2.1⟩, ?_⟩, ?_, witness_check.1⟩
  · intro x hx y hy
    have h := List.all_eq_true.mp witness_check.2.2.2.2 x hx
    exact beq_iff_eq.mp (List.all_eq_true.mp h y hy)
  · exact ⟨(0,1), by decide, by decide⟩

-- With n=50 and s=525, multiply the source formula by its positive
-- denominator n^2(n-1) to avoid any rational division or rounding.
theorem equality_arithmetic : 50*21 = 2*525 ∧ 4*525 < 50*49 ∧
    24*(50^2*49) = 4*525*50*49 - 8*525^2 ∧ 2*24 < 49 := by decide

#print axioms sublist_iso
#print axioms inverse_iso
#print axioms vertex_cover_bound
#print axioms cover_lengths
#print axioms cell_cover
#print axioms cell_capacity
#print axioms split_allowed
#print axioms pair_lookahead
#print axioms lookahead_cover_bound
#print axioms smaller_shore_omission
#print axioms fixed_extension
#print axioms restrict_rank
#print axioms normalize_seed
#print axioms normalized_root_complete
#print axioms no_rank_from_root
#print axioms graph_degree
#print axioms graph_pairs
#print axioms witness_check
#print axioms witness_iso
#print axioms equality_arithmetic
end SRG50Review47
