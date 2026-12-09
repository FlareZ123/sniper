import Std

/-! Agent 4: suffix-closed free-skeleton / hole-core packing.
The binary word statement uses literal lists; all membership and UD hypotheses
refer to arbitrary finite concatenations, not finite search bounds. -/
namespace HoleCorePacking4
abbrev W := List Bool
abbrev Code := W → Prop

def pref (u v : W) : Prop := ∃ t, v = u ++ t
def comp (u v : W) : Prop := pref u v ∨ pref v u

theorem pref_iff (u v : W) : pref u v ↔ u <+: v := by
  constructor
  · rintro ⟨t, rfl⟩; exact List.prefix_append _ _
  · intro h; exact ⟨v.drop u.length, (List.prefix_iff_eq_append.mp h).symm⟩

theorem pref_nil (v : W) : pref [] v := ⟨v, by simp⟩
theorem pref_app (u v : W) : pref u (u ++ v) := ⟨v, rfl⟩
theorem pref_trans {u v w : W} (h : pref u v) (g : pref v w) : pref u w := by
  rcases h with ⟨x, rfl⟩; rcases g with ⟨y, rfl⟩
  exact ⟨x ++ y, by simp [List.append_assoc]⟩

theorem common_pref {u v w : W} (h : pref u w) (g : pref v w) : comp u v := by
  rcases List.prefix_or_prefix_of_prefix ((pref_iff _ _).mp h) ((pref_iff _ _).mp g) with h | h
  · exact Or.inl ((pref_iff _ _).mpr h)
  · exact Or.inr ((pref_iff _ _).mpr h)

theorem comp_cons (b : Bool) (u v : W) : comp (b::u) (b::v) ↔ comp u v := by
  have p (u v : W) : pref (b::u) (b::v) ↔ pref u v := by
    constructor
    · rintro ⟨w, hw⟩; exact ⟨w, by simpa using hw⟩
    · rintro ⟨w, hw⟩; exact ⟨w, by simp [hw]⟩
  unfold comp; rw [p, p]

theorem comp_cons_head {b c : Bool} {u v : W} (h : comp (b::u) (c::v)) : b = c := by
  rcases h with ⟨w, hw⟩ | ⟨w, hw⟩
  · have hh : c = b := by simpa using congrArg List.head? hw
    exact hh.symm
  · simpa using congrArg List.head? hw

def sep {I : Type} (L R : I → W) : Prop :=
  ∀ i j, i ≠ j → ¬ (comp (L i) (L j) ∧ comp (R i) (R j))
def packing {I : Type} (L R : I → W) : Prop :=
  ∃ P : I → W,
    (∀ i, (P i).length = (L i).length + (R i).length ∧
          (P i).count true = (L i).count true + (R i).count true) ∧
    (∀ i j, i ≠ j → ¬ comp (P i) (P j))

theorem packing_swap {I : Type} {L R : I → W} : packing R L → packing L R := by
  rintro ⟨P, hm, hp⟩; refine ⟨P, ?_, hp⟩
  intro i; simpa [Nat.add_comm] using hm i

theorem sep_swap {I : Type} {L R : I → W} : sep L R → sep R L := by
  intro h i j hij hc; exact h i j hij ⟨hc.2, hc.1⟩

-- The rectangle packing proof is the previous PhaseRectangleAgent4 lemma,
-- repeated here to make this file standalone (Std only).
theorem split_left {n : Nat}
    (ih : ∀ (I : Type) (L R : I → W),
      (∀ i, (L i).length + (R i).length ≤ n) → sep L R → packing L R)
    {I : Type} (L R : I → W)
    (hb : ∀ i, (L i).length + (R i).length ≤ n+1)
    (hs : sep L R) (hn : ∀ i, L i ≠ []) : packing L R := by
  classical
  have hex : ∀ i, ∃ b, (L i).head? = some b := by
    intro i
    cases h : L i with
    | nil => exact False.elim (hn i h)
    | cons b tail => exact ⟨b, rfl⟩
  let J (b : Bool) := {i : I // (L i).head? = some b}
  have hcons (b : Bool) (i : J b) : L i.val = b :: (L i.val).tail := by
    have hi := i.property
    cases hh : L i.val with
    | nil => simp [hh] at hi
    | cons c tail => simp [hh] at hi; simp [hi]
  have hpack (b : Bool) : packing (fun i : J b => (L i.val).tail) (fun i : J b => R i.val) := by
    apply ih
    · intro i
      have hh := hb i.val
      have hc := congrArg List.length (hcons b i)
      simp only [List.length_cons] at hc
      omega
    · intro i j hij hc
      have hne : i.val ≠ j.val := fun h => hij (Subtype.ext h)
      apply hs i.val j.val hne
      refine ⟨?_, hc.2⟩
      rw [hcons b i, hcons b j]
      exact (comp_cons b _ _).mpr hc.1
  let P (b : Bool) : J b → W := Classical.choose (hpack b)
  have hm (b : Bool) := (Classical.choose_spec (hpack b)).1
  have hp (b : Bool) := (Classical.choose_spec (hpack b)).2
  let bOf (i : I) := Classical.choose (hex i)
  let ji (i : I) : J (bOf i) := ⟨i, Classical.choose_spec (hex i)⟩
  let out (i : I) := bOf i :: P (bOf i) (ji i)
  refine ⟨out, ?_, ?_⟩
  · intro i
    have hh := hm (bOf i) (ji i)
    change (P (bOf i) (ji i)).length = (L i).tail.length + (R i).length ∧
      (P (bOf i) (ji i)).count true = (L i).tail.count true + (R i).count true at hh
    have hc := hcons (bOf i) (ji i)
    change L i = bOf i :: (L i).tail at hc
    constructor
    · simp [out, hh.1]
      have hlen := congrArg List.length hc
      simp at hlen
      omega
    · change (bOf i :: P (bOf i) (ji i)).count true = (L i).count true + (R i).count true
      have hcount := congrArg (fun w : W => w.count true) hc
      simp only [List.count_cons] at hcount ⊢
      rw [hh.2]
      omega
  · have aux (b c : Bool) (x : J b) (y : J c) (hne : x.val ≠ y.val) :
        ¬ comp (b :: P b x) (c :: P c y) := by
      intro hc
      have hhead : b = c := comp_cons_head hc
      subst c
      exact hp b x y (fun h => hne (congrArg Subtype.val h))
        ((comp_cons b _ _).mp hc)
    intro i j hij
    exact aux (bOf i) (bOf j) (ji i) (ji j) hij

theorem rectangle_packing (n : Nat) : ∀ (I : Type) (L R : I → W),
    (∀ i, (L i).length + (R i).length ≤ n) → sep L R → packing L R := by
  induction n with
  | zero =>
    intro I L R hb hs
    have hnil (i : I) : L i = [] ∧ R i = [] := by
      have h := hb i
      exact ⟨List.length_eq_zero_iff.mp (by omega), List.length_eq_zero_iff.mp (by omega)⟩
    refine ⟨fun _ => [], ?_, ?_⟩
    · intro i; simp [(hnil i).1, (hnil i).2]
    · intro i j hij
      exact False.elim (hs i j hij ⟨Or.inl (by rw [(hnil i).1]; exact pref_nil _),
        Or.inl (by rw [(hnil i).2]; exact pref_nil _)⟩)
  | succ n ih =>
    intro I L R hb hs
    classical
    by_cases hfull : ∃ i, L i = [] ∧ R i = []
    · obtain ⟨i, hiL, hiR⟩ := hfull
      have heq : ∀ j, j = i := by
        intro j
        by_cases hn : j = i
        · exact hn
        · exact False.elim (hs j i hn ⟨Or.inr (by rw [hiL]; exact pref_nil _),
            Or.inr (by rw [hiR]; exact pref_nil _)⟩)
      refine ⟨fun _ => [], ?_, ?_⟩
      · intro j; rw [heq j]; simp [hiL, hiR]
      · intro i j hij; exact False.elim (hij ((heq i).trans (heq j).symm))
    · by_cases hL : ∀ i, L i ≠ []
      · exact split_left ih L R hb hs hL
      · have hR : ∀ i, R i ≠ [] := by
          intro i hi
          obtain ⟨j, hj⟩ := Classical.not_forall.mp hL
          have hj : L j = [] := Classical.not_not.mp hj
          have hij : i ≠ j := by
            intro heq; subst i; exact hfull ⟨j, hj, hi⟩
          exact hs i j hij ⟨Or.inr (by rw [hj]; exact pref_nil _),
            Or.inl (by rw [hi]; exact pref_nil _)⟩
        apply packing_swap
        apply split_left ih R L
        · intro i; simpa [Nat.add_comm] using hb i
        · exact sep_swap hs
        · exact hR

def Good (C : Code) (xs : List W) : Prop := ∀ w ∈ xs, C w
def Decipherable (C : Code) : Prop :=
  ∀ xs ys : List W, Good C xs → Good C ys → xs.flatten = ys.flatten → xs = ys
def PrefixFree (C : Code) : Prop := ∀ u v, C u → C v → comp u v → u = v
def Free (F : Code) (w : W) : Prop := ∃ xs : List W, Good F xs ∧ xs.flatten = w
def Ext (F : Code) (w : W) : Prop := ∃ t, Free F (w ++ t)
def SuffixClosed (F : Code) : Prop := ∀ u v, Free F (u ++ v) → Free F v

theorem good_append {F : Code} {xs ys : List W} : Good F (xs ++ ys) ↔ Good F xs ∧ Good F ys := by
  unfold Good
  constructor
  · intro h; exact ⟨fun w hw => h w (List.mem_append.mpr (Or.inl hw)), fun w hw => h w (List.mem_append.mpr (Or.inr hw))⟩
  · rintro ⟨h,g⟩ w hw; exact (List.mem_append.mp hw).elim (h w) (g w)

theorem good_cons {F : Code} {w : W} {xs : List W} : Good F (w :: xs) ↔ F w ∧ Good F xs := by
  unfold Good
  constructor
  · intro h; exact ⟨h w (List.mem_cons.mpr (Or.inl rfl)), fun v hv => h v (List.mem_cons.mpr (Or.inr hv))⟩
  · rintro ⟨h,g⟩ v hv; rcases List.mem_cons.mp hv with h1 | h1
    · subst v; exact h
    · exact g v h1

theorem good_reverse {F : Code} {xs : List W} : Good F xs.reverse ↔ Good F xs := by
  unfold Good; simp

theorem good_mono {F C : Code} (h : ∀ w, F w → C w) {xs : List W} (hg : Good F xs) : Good C xs := by
  intro w hw; exact h w (hg w hw)

theorem flatten_rev_measure (xs : List W) :
    xs.reverse.flatten.length = xs.flatten.length ∧ xs.reverse.flatten.count true = xs.flatten.count true := by
  simp [List.length_flatten, List.count_flatten]

theorem pref_cancel {u v t : W} (h : pref (u ++ v) (u ++ t)) : pref v t := by
  rcases h with ⟨s, hs⟩; refine ⟨s, ?_⟩
  rw [List.append_assoc] at hs
  exact List.append_cancel_left hs

theorem comp_cancel {u v t : W} (h : comp (u ++ v) (u ++ t)) : comp v t := by
  exact h.elim (fun h => Or.inl (pref_cancel h)) (fun h => Or.inr (pref_cancel h))

theorem flat_nonempty {F : Code} (hne : ∀ w, F w → w ≠ []) {x : W} {xs : List W}
    (h : Good F (x :: xs)) : (x :: xs).flatten ≠ [] := by
  intro he; simp at he; exact hne x ((good_cons.mp h).1) he.1

-- A literal prefix comparison between concatenations over a prefix code is
-- already a prefix comparison between their factor lists.
theorem decode_prefix {F : Code} (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ [])
    (xs ys : List W) (hx : Good F xs) (hy : Good F ys)
    (h : pref xs.flatten ys.flatten) : ∃ zs, ys = xs ++ zs := by
  induction xs generalizing ys with
  | nil => exact ⟨ys, by simp⟩
  | cons x xs ih =>
    cases ys with
    | nil =>
      rcases h with ⟨t, ht⟩
      have hn : (x :: xs).flatten ++ t = [] := ht.symm
      exact False.elim (flat_nonempty hne hx (List.append_eq_nil_iff.mp hn).1)
    | cons y ys =>
      have hc : comp x y := common_pref (pref_trans (pref_app x xs.flatten) h) (pref_app y ys.flatten)
      have heq : x = y := hp x y (good_cons.mp hx).1 (good_cons.mp hy).1 hc
      subst y
      have ht : pref xs.flatten ys.flatten := pref_cancel h
      obtain ⟨zs, hz⟩ := ih ys (good_cons.mp hx).2 (good_cons.mp hy).2 ht
      exact ⟨zs, by simp [hz]⟩

theorem reverse_decode {F : Code} (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ [])
    (xs ys : List W) (hx : Good F xs) (hy : Good F ys)
    (h : pref xs.reverse.flatten ys.reverse.flatten) : ∃ zs, Good F zs ∧ ys = zs ++ xs := by
  obtain ⟨zs, hz⟩ := decode_prefix hp hne xs.reverse ys.reverse (good_reverse.mpr hx) (good_reverse.mpr hy) h
  have hrev : ys = zs.reverse ++ xs := by simpa using congrArg List.reverse hz
  exact ⟨zs.reverse, (good_append.mp (hrev ▸ hy)).1, hrev⟩

theorem ext_difference {F : Code} (hs : SuffixClosed F) {v w : W}
    (he : Ext F w) (h : pref v w) : ∃ t z xs pad,
      w = v ++ t ∧ Good F xs ∧ xs.flatten = t ++ z ∧ Good F pad ∧ pad.flatten = z := by
  rcases h with ⟨t, rfl⟩
  obtain ⟨z, hz⟩ := he
  have ht : Free F (t ++ z) := hs v (t ++ z) (by simpa [List.append_assoc] using hz)
  obtain ⟨xs, hg, hf⟩ := ht
  obtain ⟨pad, hpad, hpf⟩ := hs t z ⟨xs,hg,hf⟩
  exact ⟨t,z,xs,pad,rfl,hg,hf,hpad,hpf⟩

-- A list of free factors plus one marked factor can never equal such a list
-- with a different marked factor, since the free factors are all in F.
theorem marked_distinct {F : Code} {u v : W} (hu : ¬ F u) (hv : ¬ F v) (hne : u ≠ v)
    {l r l' r' : List W} (hl : Good F l) (hr : Good F r) (hl' : Good F l') (hr' : Good F r') :
    l ++ [u] ++ r ≠ l' ++ [v] ++ r' := by
  intro h
  have hm : u ∈ l' ++ [v] ++ r' := by rw [← h]; simp
  simp only [List.mem_append, List.mem_singleton] at hm
  rcases hm with (h | h) | h
  · exact hu (hl' _ h)
  · exact hne h
  · exact hu (hr' _ h)

-- The decisive UD collision: same literal core and two comparable context
-- rectangles.  The right difference is completed in F*, not assumed unary.
theorem collision {C F : Code} (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    {u v k r s : W} {xs ys : List W} (hux : u = xs.flatten ++ k ++ r)
    (hvy : v = ys.flatten ++ k ++ s) (hu : C u) (hv : C v)
    (hnu : ¬ F u) (hnv : ¬ F v) (huv : u ≠ v)
    (hx : Good F xs) (hy : Good F ys)
    (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ []) (hsuf : SuffixClosed F)
    (her : Ext F r) (hes : Ext F s)
    (hl : pref xs.reverse.flatten ys.reverse.flatten) (hr : comp r s) : False := by
  obtain ⟨pre, hpre, hys⟩ := reverse_decode hp hne xs ys hx hy hl
  rcases hr with hr | hr
  · obtain ⟨t,z,tail,pad,ht,hg,hf,hpad,hpadf⟩ := ext_difference hsuf hes hr
    have hconcat : (pre ++ [u] ++ tail).flatten = ([v] ++ pad).flatten := by
      simp [hux, hvy, hys, ht, hf, hpadf, List.flatten_append, List.append_assoc]
    have he := hud _ _ (good_append.mpr ⟨good_append.mpr ⟨good_mono hsub hpre, good_cons.mpr ⟨hu, by simp [Good]⟩⟩,good_mono hsub hg⟩)
      (good_cons.mpr ⟨hv, good_mono hsub hpad⟩) hconcat
    exact (marked_distinct hnu hnv huv hpre hg (l' := []) (by simp [Good]) hpad) (by simpa using he)
  · obtain ⟨t,z,tail,pad,ht,hg,hf,hpad,hpadf⟩ := ext_difference hsuf her hr
    have hconcat : (pre ++ [u] ++ pad).flatten = ([v] ++ tail).flatten := by
      simp [hux, hvy, hys, ht, hf, hpadf, List.flatten_append, List.append_assoc]
    have he := hud _ _ (good_append.mpr ⟨good_append.mpr ⟨good_mono hsub hpre, good_cons.mpr ⟨hu, by simp [Good]⟩⟩,good_mono hsub hpad⟩)
      (good_cons.mpr ⟨hv, good_mono hsub hg⟩) hconcat
    exact (marked_distinct hnu hnv huv hpre hpad (l' := []) (by simp [Good]) hg) (by simpa using he)


-- A finite collection of high factors with distinct identities (I can be any
-- type with the displayed uniform length bound).  Keep F literally fixed.
theorem core_packing {I : Type} {C F : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ [])
    (hsuf : SuffixClosed F) (U : I → List W) (K V Wd : I → W)
    (hd : ∀ i, Wd i = (U i).flatten ++ K i ++ V i)
    (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (hU : ∀ i, Good F (U i)) (hV : ∀ i, Ext F (V i))
    (hk : ∀ i j, comp (K i) (K j) → K i = K j)
    (hkF : ∀ i w, F w → ¬ comp (K i) w)
    (n : Nat) (hb : ∀ i, (U i).flatten.length + (V i).length ≤ n) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  classical
  let J (k : W) := {i : I // K i = k}
  have hpack (k : W) : packing (fun i : J k => (U i.val).reverse.flatten) (fun i : J k => V i.val) := by
    apply rectangle_packing n
    · intro i; simpa [(flatten_rev_measure (U i.val)).1] using hb i.val
    · intro i j hij hc
      have hw : Wd i.val ≠ Wd j.val := fun h => hij (Subtype.ext (hinj _ _ h))
      have hK : K i.val = K j.val := i.property.trans j.property.symm
      rcases hc.1 with hL | hL
      · exact collision hud hsub (hd i.val) (by rw [hK]; exact hd j.val) (hC i.val) (hC j.val)
          (hNF i.val) (hNF j.val) hw (hU i.val) (hU j.val) hp hne hsuf (hV i.val) (hV j.val) hL hc.2
      · exact collision hud hsub (hd j.val) (by rw [← hK]; exact hd i.val) (hC j.val) (hC i.val)
          (hNF j.val) (hNF i.val) (Ne.symm hw) (hU j.val) (hU i.val) hp hne hsuf (hV j.val) (hV i.val)
          hL (hc.2.elim Or.inr Or.inl)
  let Z (k : W) : J k → W := Classical.choose (hpack k)
  have hm (k : W) := (Classical.choose_spec (hpack k)).1
  have hsep (k : W) := (Classical.choose_spec (hpack k)).2
  let P (i : I) := K i ++ Z (K i) ⟨i,rfl⟩
  have hpairs : ∀ i j, i ≠ j → ¬ comp (P i) (P j) := by
    have aux (k l : W) (i : J k) (j : J l) (hij : i.val ≠ j.val)
        (hc : comp (k ++ Z k i) (l ++ Z l j)) : False := by
      have hkl : comp k l := by
        rcases hc with h | h
        · exact common_pref (pref_trans (pref_app k _) h) (pref_app l _)
        · exact common_pref (pref_app k _) (pref_trans (pref_app l _) h)
      have heq : k = l := by
        rw [← i.property, ← j.property] at hkl ⊢
        exact hk _ _ hkl
      subst l
      exact hsep k i j (fun h => hij (congrArg Subtype.val h)) (comp_cancel hc)
    intro i j hij hc
    exact aux (K i) (K j) ⟨i,rfl⟩ ⟨j,rfl⟩ hij hc
  have hdis : ∀ i w, F w → ¬ comp (P i) w := by
    intro i w hw hc
    apply hkF i w hw
    rcases hc with hc | hc
    · exact Or.inl (pref_trans (pref_app (K i) _) hc)
    · exact common_pref (pref_app (K i) _) hc
  refine ⟨P, ?_, hpairs, hdis, ?_⟩
  · intro i
    have h := hm (K i) ⟨i,rfl⟩
    change (Z (K i) ⟨i,rfl⟩).length = (U i).reverse.flatten.length + (V i).length ∧
      (Z (K i) ⟨i,rfl⟩).count true = (U i).reverse.flatten.count true + (V i).count true at h
    rw [hd i]
    simp only [P, List.length_append, List.count_append, h.1, h.2, (flatten_rev_measure (U i)).1, (flatten_rev_measure (U i)).2]
    omega
  · intro x y hx hy hc
    rcases hx with hx | ⟨i, rfl⟩
    · rcases hy with hy | ⟨j, rfl⟩
      · exact hp x y hx hy hc
      · exact False.elim (hdis j x hx (hc.elim Or.inr Or.inl))
    · rcases hy with hy | ⟨j, rfl⟩
      · exact False.elim (hdis i y hy hc)
      · by_cases h : i = j
        · subst j; rfl
        · exact False.elim (hpairs i j h hc)

-- If each generator's suffix is in F*, then every suffix of a product is
-- in F*.  This is the simple finite test used for the skeleton hypothesis.
theorem free_suffix_of_generators {F : Code}
    (hgen : ∀ u v, F (u ++ v) → Free F v) : SuffixClosed F := by
  intro u v h
  obtain ⟨xs, hg, hf⟩ := h
  induction xs generalizing u v with
  | nil =>
    have he : u ++ v = [] := hf.symm
    have hv := (List.append_eq_nil_iff.mp he).2
    exact ⟨[], by simp [Good,hv]⟩
  | cons w xs ih =>
    change w ++ xs.flatten = u ++ v at hf
    rcases List.append_eq_append_iff.mp hf with ⟨a, hu, ht⟩ | ⟨a, hw, hv⟩
    · exact ih a v (good_cons.mp hg).2 ht
    · have hF : F (u ++ a) := hw ▸ (good_cons.mp hg).1
      obtain ⟨ys,hy,hyf⟩ := hgen u a hF
      exact ⟨ys ++ xs, good_append.mpr ⟨hy,(good_cons.mp hg).2⟩, by simp [hyf,hv]⟩

-- Uniform positive hole-count and a last-hole token force an antichain of
-- distinct flattened cores in any prefix skeleton.
theorem uniform_hole_cores {I : Type} {S : Code} (hp : PrefixFree S)
    (hne : ∀ w, S w → w ≠ []) (hole : W → Bool) (T : I → List W)
    (hgood : ∀ i, Good S (T i)) (hc : ∀ i j, (T i).countP hole = (T j).countP hole)
    (hlast : ∀ i, ∃ w, (T i).getLast? = some w ∧ hole w = true) :
    ∀ i j, comp (T i).flatten (T j).flatten → (T i).flatten = (T j).flatten := by
  have aux (i j : I) (h : pref (T i).flatten (T j).flatten) : (T i).flatten = (T j).flatten := by
    obtain ⟨zs, hz⟩ := decode_prefix hp hne (T i) (T j) (hgood i) (hgood j) h
    by_cases hnil : zs = []
    · simp [hz,hnil]
    · have hcnt : zs.countP hole = 0 := by
        have hh := hc i j
        rw [hz, List.countP_append] at hh
        omega
      obtain ⟨w, hw, hh⟩ := hlast j
      rw [hz, List.getLast?_append] at hw
      have hn : zs.getLast? ≠ none := fun h => hnil (List.getLast?_eq_none_iff.mp h)
      cases hs : zs.getLast? with
      | none => exact False.elim (hn hs)
      | some a =>
        simp [hs] at hw
        subst a
        obtain ⟨vs,hzs⟩ := List.getLast?_eq_some_iff.mp hs
        rw [hzs,List.countP_append] at hcnt
        simp [hh] at hcnt
  intro i j h
  exact h.elim (aux i j) (fun h => (aux j i h).symm)


def NoLeafPrefix (S : Code) (w : W) : Prop := ∀ s, S s → ¬ pref s w

def Parsed (S : Code) (w : W) (ts : List W) (tail : W) : Prop :=
  Good S ts ∧ w = ts.flatten ++ tail ∧ NoLeafPrefix S tail

-- Complete greedy parse (the residual has no full skeleton leaf as prefix).
theorem parse_exists {S : Code} (hne : ∀ w, S w → w ≠ []) (w : W) :
    ∃ ts tail, Parsed S w ts tail := by
  have aux (n : Nat) : ∀ w : W, w.length = n → ∃ ts tail, Parsed S w ts tail := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro w hw
      classical
      by_cases h : NoLeafPrefix S w
      · exact ⟨[],w,by simp [Parsed,Good,h]⟩
      · have hex : ∃ s, S s ∧ pref s w := by
          apply Classical.byContradiction
          intro hn
          apply h
          intro s hs hp
          exact hn ⟨s,hs,hp⟩
        obtain ⟨s,hs,t,ht⟩ := hex
        have hslen : 0 < s.length := List.length_pos_iff.mpr (hne s hs)
        have hlt : t.length < n := by
          rw [ht,List.length_append] at hw
          omega
        obtain ⟨ts,tail,hg,hword,hn⟩ := ih t.length hlt t rfl
        exact ⟨s::ts,tail,good_cons.mpr ⟨hs,hg⟩,by simp [ht,hword,List.append_assoc],hn⟩
  exact aux w.length w rfl

theorem parsed_unique {S : Code} (hp : PrefixFree S) (hne : ∀ w, S w → w ≠ [])
    {w : W} {xs ys : List W} {a b : W}
    (hx : Parsed S w xs a) (hy : Parsed S w ys b) : xs = ys ∧ a = b := by
  have aux {xs ys : List W} {a b : W} (hx : Parsed S w xs a) (hy : Parsed S w ys b)
      (h : pref xs.flatten ys.flatten) : xs = ys ∧ a = b := by
    obtain ⟨zs,hz⟩ := decode_prefix hp hne xs ys hx.1 hy.1 h
    have he : xs.flatten ++ a = xs.flatten ++ (zs.flatten ++ b) := by
      rw [← hx.2.1,hy.2.1,hz,List.flatten_append,List.append_assoc]
    have heq : a = zs.flatten ++ b := List.append_cancel_left he
    cases zs with
    | nil => exact ⟨by simpa using hz.symm, by simpa using heq⟩
    | cons z zs =>
      have hg := (good_append.mp (hz ▸ hy.1)).2
      have hs := (good_cons.mp hg).1
      exact False.elim (hx.2.2 z hs ⟨zs.flatten ++ b,by simpa [List.append_assoc] using heq⟩)
  have hcomp : comp xs.flatten ys.flatten := common_pref
    ⟨a,hx.2.1⟩ ⟨b,hy.2.1⟩
  rcases hcomp with h | h
  · exact aux hx hy h
  · obtain ⟨he,hf⟩ := aux hy hx h
    exact ⟨he.symm,hf.symm⟩

theorem ext_prepend {F : Code} {xs : List W} {v : W}
    (hg : Good F xs) (hv : Ext F v) : Ext F (xs.flatten ++ v) := by
  obtain ⟨z,ys,hy,hf⟩ := hv
  exact ⟨z,xs ++ ys,good_append.mpr ⟨hg,hy⟩,by simp [hf,List.append_assoc]⟩

theorem high_not_ext {C F : Code} (hud : Decipherable C)
    (hsub : ∀ w, F w → C w) (hs : SuffixClosed F)
    {w : W} (hw : C w) (hn : ¬ F w) : ¬ Ext F w := by
  rintro ⟨z,xs,hg,hf⟩
  obtain ⟨ys,hy,hfy⟩ := hs w z ⟨xs,hg,hf⟩
  have he := hud xs (w :: ys) (good_mono hsub hg)
    (good_cons.mpr ⟨hw,good_mono hsub hy⟩) (by simp [hf,hfy])
  exact hn (hg w (by rw [he]; simp))

-- Trim free factors at both ends of a parsed token list; keep the first and
-- last hole.  The middle may contain any mixture of holes and free factors.
theorem split_holes {F H : Code} (ts : List W)
    (hg : Good (fun w => F w ∨ H w) ts) (hh : ∃ w, w ∈ ts ∧ H w) :
    ∃ u k v : List W, ts = u ++ k ++ v ∧ Good F u ∧ Good F v ∧
      Good (fun w => F w ∨ H w) k ∧
      (∃ h, k.head? = some h ∧ H h) ∧ (∃ h, k.getLast? = some h ∧ H h) := by
  classical
  induction ts with
  | nil => simp at hh
  | cons w ts ih =>
    by_cases htail : ∃ w, w ∈ ts ∧ H w
    · obtain ⟨u,k,v,he,hu,hv,hk,hfirst,hlast⟩ := ih (good_cons.mp hg).2 htail
      by_cases hw : H w
      · have hkn : k ≠ [] := by
          obtain ⟨x,hx,_⟩ := hfirst; intro h; simp [h] at hx
        refine ⟨[],w :: (u ++ k),v,?_,by simp [Good],hv,?_,⟨w,rfl,hw⟩,?_⟩
        · simp [he,List.append_assoc]
        · exact good_cons.mpr ⟨Or.inr hw,good_append.mpr ⟨good_mono (fun _ h => Or.inl h) hu,hk⟩⟩
        · obtain ⟨x,hx,hH⟩ := hlast
          refine ⟨x,?_ ,hH⟩
          change (([w] ++ u) ++ k).getLast? = some x
          rw [List.getLast?_append,hx]
          rfl
      · have hF : F w := ((good_cons.mp hg).1).resolve_right hw
        exact ⟨w::u,k,v,by simp [he],good_cons.mpr ⟨hF,hu⟩,hv,hk,hfirst,hlast⟩
    · have hF : Good F ts := by
        intro x hx
        exact ((good_cons.mp hg).2 x hx).resolve_right (fun h => htail ⟨x,hx,h⟩)
      have hw : H w := by
        obtain ⟨x,hx,hH⟩ := hh
        rcases List.mem_cons.mp hx with h | h
        · simpa [h] using hH
        · exact False.elim (htail ⟨x,h,hH⟩)
      exact ⟨[],[w],ts,by simp,by simp [Good],hF,good_cons.mpr ⟨Or.inr hw,by simp [Good]⟩,⟨w,rfl,hw⟩,⟨w,rfl,hw⟩⟩

theorem core_begins_hole {F H : Code} (hp : PrefixFree (fun w => F w ∨ H w))
    (hdis : ∀ w, H w → ¬ F w) {k : List W}
    (hf : ∃ h, k.head? = some h ∧ H h) : ∀ w, F w → ¬ comp k.flatten w := by
  intro w hw hc
  obtain ⟨h,hh,hH⟩ := hf
  cases k with
  | nil => simp at hh
  | cons a k =>
    have he : a = h := by simpa using hh
    subst a
    have hcomp : comp h w := by
      rcases hc with h1 | h1
      · exact Or.inl (pref_trans (pref_app h k.flatten) h1)
      · exact common_pref (pref_app h k.flatten) h1
    have he := hp h w (Or.inr hH) (Or.inl hw) hcomp
    exact hdis h hH (he ▸ hw)

-- End-to-end theorem for a supplied complete prefix skeleton.  The only
-- skeleton coverage assumption says that a residual without a full leaf
-- prefix is extendible using F.  Uniform count is on the unique greedy parse.
theorem uniform_parsed_packing {I : Type} {C F H : Code}
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hp : PrefixFree (fun w => F w ∨ H w))
    (hne : ∀ w, F w ∨ H w → w ≠ [])
    (hdis : ∀ w, H w → ¬ F w) (hs : SuffixClosed F)
    (hcover : ∀ w, NoLeafPrefix (fun w => F w ∨ H w) w → Ext F w)
    (hole : W → Bool) (hhole : ∀ w, hole w = true ↔ H w)
    (Wd : I → W) (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (n q : Nat) (hb : ∀ i, (Wd i).length ≤ n)
    (hcount : ∀ i ts tail, Parsed (fun w => F w ∨ H w) (Wd i) ts tail → ts.countP hole = q) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧
      PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  classical
  have hdec (i : I) : ∃ u k v : List W, ∃ t : W,
      Wd i = (u ++ k ++ v).flatten ++ t ∧ Good F u ∧ Good F v ∧
      Good (fun w => F w ∨ H w) k ∧ Ext F t ∧
      (∃ h, k.head? = some h ∧ H h) ∧ (∃ h, k.getLast? = some h ∧ H h) ∧ k.countP hole = q := by
    obtain ⟨ts,t,ht⟩ := parse_exists hne (Wd i)
    have he := hcover t ht.2.2
    have hnon : ∃ w, w ∈ ts ∧ H w := by
      apply Classical.byContradiction
      intro hn
      have hg : Good F ts := by
        intro w hw
        exact (ht.1 w hw).resolve_right (fun h => hn ⟨w,hw,h⟩)
      apply high_not_ext hud hsub hs (hC i) (hNF i)
      rw [ht.2.1]
      exact ext_prepend hg he
    obtain ⟨u,k,v,hd,hu,hv,hk,hfirst,hlast⟩ := split_holes ts ht.1 hnon
    have hc := hcount i ts t ht
    have zero {xs : List W} (hg : Good F xs) : xs.countP hole = 0 := by
      apply List.countP_eq_zero.mpr
      intro w hw h
      exact hdis w ((hhole w).mp h) (hg w hw)
    rw [hd,List.countP_append,List.countP_append,zero hu,zero hv] at hc
    exact ⟨u,k,v,t,by rw [← hd]; exact ht.2.1,hu,hv,hk,he,hfirst,hlast,by omega⟩
  let U (i : I) := Classical.choose (hdec i)
  let K (i : I) := Classical.choose (Classical.choose_spec (hdec i))
  let V (i : I) := Classical.choose (Classical.choose_spec (Classical.choose_spec (hdec i)))
  let T (i : I) := Classical.choose (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (hdec i))))
  have hd (i : I) := Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (Classical.choose_spec (hdec i))))
  have hdf (i : I) : Wd i = (U i).flatten ++ (K i).flatten ++ ((V i).flatten ++ T i) := by
    have h := (hd i).1
    change Wd i = (U i ++ K i ++ V i).flatten ++ T i at h
    simpa [List.flatten_append,List.append_assoc] using h
  have hFpf : PrefixFree F := fun u v hu hv hc => hp u v (Or.inl hu) (Or.inl hv) hc
  apply core_packing hud hsub hFpf (fun w h => hne w (Or.inl h)) hs U
    (fun i => (K i).flatten) (fun i => (V i).flatten ++ T i) Wd hdf hC hNF hinj (n := n)
  · intro i; exact (hd i).2.1
  · intro i; exact ext_prepend (hd i).2.2.1 (hd i).2.2.2.2.1
  · apply uniform_hole_cores hp hne hole K
    · intro i; exact (hd i).2.2.2.1
    · intro i j
      have h1 := (hd i).2.2.2.2.2.2.2
      have h2 := (hd j).2.2.2.2.2.2.2
      exact h1.trans h2.symm
    · intro i
      obtain ⟨w,hw,hH⟩ := (hd i).2.2.2.2.2.2.1
      exact ⟨w,hw,(hhole w).mpr hH⟩
  · intro i; exact core_begins_hole hp hdis (hd i).2.2.2.2.2.1
  · intro i; have hh := hb i
    rw [hdf i] at hh
    simp only [List.length_append] at hh ⊢
    omega

-- Literal weighted length-profile equality and exact cardinality for any
-- enumeration of the same high identities (and the unchanged free factors).
def profile (xs : List W) (k : Nat) : Nat :=
  (xs.map (fun w => if w.length = k then 2^(w.count true) else 0)).sum

theorem profile_transport {I : Type} (P Wd : I → W)
    (hm : ∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true)
    (is : List I) (fs : List W) (k : Nat) :
    profile (fs ++ is.map P) k = profile (fs ++ is.map Wd) k ∧
      (fs ++ is.map P).length = (fs ++ is.map Wd).length := by
  have h : profile (is.map P) k = profile (is.map Wd) k := by
    induction is with
    | nil => rfl
    | cons i is ih =>
      simp only [profile,List.map_cons,List.sum_cons] at ih ⊢
      rw [(hm i).1,(hm i).2,ih]
  constructor
  · simp only [profile,List.map_append,List.sum_append] at h ⊢
    rw [h]
  · simp

-- Frontier of the single-factor prefix trie, not of F* (the distinction
-- is essential: a hole must not extend an already completed free leaf).
def TriePref (F : Code) (w : W) : Prop := ∃ f, F f ∧ pref w f

def Frontier (F : Code) (w : W) : Prop :=
  NoLeafPrefix F w ∧ ¬ TriePref F w ∧
  ∀ u v, w = u ++ v → v ≠ [] → TriePref F u

theorem frontier_disjoint {F : Code} {w : W} (hw : Frontier F w) : ¬ F w := by
  intro h; exact hw.2.1 ⟨w,h,⟨[],by simp⟩⟩

theorem frontier_pf {F : Code} (hp : PrefixFree F) : PrefixFree (fun w => F w ∨ Frontier F w) := by
  have aux {x y : W} (hx : F x) (hy : Frontier F y) (hc : comp x y) : False := by
    rcases hc with h | h
    · exact hy.1 x hx h
    · exact hy.2.1 ⟨x,hx,h⟩
  have both {x y : W} (hx : Frontier F x) (hy : Frontier F y) (h : pref x y) : x = y := by
    obtain ⟨t,ht⟩ := h
    by_cases hn : t = []
    · simpa [hn] using ht.symm
    · exact False.elim (hx.2.1 (hy.2.2 x t ht hn))
  intro x y hx hy hc
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact hp x y hx hy hc
  · exact False.elim (aux hx hy hc)
  · exact False.elim (aux hy hx (hc.elim Or.inr Or.inl))
  · exact hc.elim (both hx hy) (fun h => (both hy hx h).symm)

theorem frontier_nonempty {F : Code} (hf : ∃ f, F f) {w : W} (hw : Frontier F w) : w ≠ [] := by
  intro h; subst w
  obtain ⟨f,hf⟩ := hf
  exact hw.2.1 ⟨f,hf,pref_nil _⟩

theorem frontier_find {F : Code} (w : W) (hn : NoLeafPrefix F w)
    (ht : ¬ TriePref F w) : ∃ h, Frontier F h ∧ pref h w := by
  have aux (n : Nat) : ∀ w : W, w.length = n → NoLeafPrefix F w → ¬ TriePref F w →
      ∃ h, Frontier F h ∧ pref h w := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro w hw hn ht
      classical
      by_cases h : ∀ u v, w = u ++ v → v ≠ [] → TriePref F u
      · exact ⟨w,⟨hn,ht,h⟩,⟨[],by simp⟩⟩
      · have he : ∃ u v, w = u ++ v ∧ v ≠ [] ∧ ¬ TriePref F u := by
          apply Classical.byContradiction
          intro hno; apply h; intro u v hw hv
          apply Classical.byContradiction; intro hu
          exact hno ⟨u,v,hw,hv,hu⟩
        obtain ⟨u,v,hwv,hv,hu⟩ := he
        have hlt : u.length < n := by
          have hvp : 0 < v.length := List.length_pos_iff.mpr hv
          rw [hwv,List.length_append] at hw; omega
        have hpre : pref u w := ⟨v,hwv⟩
        have hn' : NoLeafPrefix F u := fun f hf hp => hn f hf (pref_trans hp hpre)
        obtain ⟨s,hs,hsp⟩ := ih u.length hlt u rfl hn' hu
        exact ⟨s,hs,pref_trans hsp hpre⟩
  exact aux w.length w rfl hn ht

theorem frontier_cover {F : Code} {w : W}
    (hn : NoLeafPrefix (fun w => F w ∨ Frontier F w) w) : Ext F w := by
  have h : TriePref F w := by
    apply Classical.byContradiction; intro ht
    obtain ⟨s,hs,hp⟩ := frontier_find w (fun f hf => hn f (Or.inl hf)) ht
    exact hn s (Or.inr hs) hp
  obtain ⟨f,hf,t,ht⟩ := h
  exact ⟨t,[f],by simp [Good,hf],by simp [ht]⟩

-- All skeleton hypotheses are now discharged from a nonempty prefix-free
-- subset whose generated language is suffix-closed.  No finite-length
-- search or phase orientation is assumed.
theorem frontier_uniform_packing {I : Type} {C F : Code}
    (hud : Decipherable C) (hsub : ∀ w, F w → C w)
    (hp : PrefixFree F) (hne : ∀ w, F w → w ≠ []) (hf : ∃ f, F f)
    (hgen : ∀ u v, F (u ++ v) → Free F v)
    (hole : W → Bool) (hhole : ∀ w, hole w = true ↔ Frontier F w)
    (Wd : I → W) (hC : ∀ i, C (Wd i)) (hNF : ∀ i, ¬ F (Wd i))
    (hinj : ∀ i j, Wd i = Wd j → i = j)
    (n q : Nat) (hb : ∀ i, (Wd i).length ≤ n)
    (hcount : ∀ i ts tail, Parsed (fun w => F w ∨ Frontier F w) (Wd i) ts tail → ts.countP hole = q) :
    ∃ P : I → W,
      (∀ i, (P i).length = (Wd i).length ∧ (P i).count true = (Wd i).count true) ∧
      (∀ i j, i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i w, F w → ¬ comp (P i) w) ∧ PrefixFree (fun w => F w ∨ ∃ i, P i = w) := by
  exact uniform_parsed_packing hud hsub (frontier_pf hp)
    (fun w h => h.elim (hne w) (frontier_nonempty hf))
    (fun _ h => frontier_disjoint h) (free_suffix_of_generators hgen)
    (fun _ h => frontier_cover h) hole hhole Wd hC hNF hinj n q hb hcount

#print axioms rectangle_packing
#print axioms decode_prefix
#print axioms reverse_decode
#print axioms ext_difference
#print axioms collision
#print axioms core_packing
#print axioms free_suffix_of_generators
#print axioms uniform_hole_cores
#print axioms parse_exists
#print axioms parsed_unique
#print axioms high_not_ext
#print axioms split_holes
#print axioms uniform_parsed_packing
#print axioms profile_transport
#print axioms frontier_pf
#print axioms frontier_cover
#print axioms frontier_uniform_packing
end HoleCorePacking4
