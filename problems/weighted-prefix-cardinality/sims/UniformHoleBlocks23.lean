import Std

/-! Agent 23: literal UD collision lemmas for arbitrary hole cores with a
complete uniform pure-hole subcode. The two token alphabets are disjoint.
No bound on factorization lengths or on either alphabet is assumed. -/
namespace UniformHoleBlocks23

abbrev W (F H : Type) := List (Sum F H)
abbrev Code (F H : Type) := W F H → Prop

def free {F H : Type} (u : List F) : W F H := u.map Sum.inl
def hole {F H : Type} (k : List H) : W F H := k.map Sum.inr
def run {F H : Type} (u : List F) (k : List H) (v : List F) : W F H :=
  free u ++ hole k ++ free v

def Good {F H : Type} (C : Code F H) (xs : List (W F H)) : Prop := ∀ w ∈ xs, C w
def UD {F H : Type} (C : Code F H) : Prop :=
  ∀ xs ys : List (W F H), Good C xs → Good C ys → xs.flatten = ys.flatten → xs = ys

def pure {F H : Type} (w : W F H) : Prop :=
  (∀ h : H, Sum.inr h ∉ w) ∨ (∀ f : F, Sum.inl f ∉ w)
def PureList {F H : Type} (xs : List (W F H)) : Prop := ∀ w ∈ xs, pure w

def mixed {F H : Type} (w : W F H) : Prop :=
  (∃ h : H, Sum.inr h ∈ w) ∧ (∃ f : F, Sum.inl f ∈ w)

def freeFactors {F H : Type} (u : List F) : List (W F H) := u.map fun f => [Sum.inl f]

theorem free_flat {F H : Type} (u : List F) : (freeFactors (H := H) u).flatten = free u := by
  induction u with
  | nil => rfl
  | cons a u ih => simp [freeFactors, free] at ih ⊢; exact ih

theorem good_append {F H : Type} {C : Code F H} {xs ys : List (W F H)}
    (hx : Good C xs) (hy : Good C ys) : Good C (xs ++ ys) := by
  intro w hw; exact (List.mem_append.mp hw).elim (hx w) (hy w)

theorem pure_append {F H : Type} {xs ys : List (W F H)}
    (hx : PureList xs) (hy : PureList ys) : PureList (xs ++ ys) := by
  intro w hw; exact (List.mem_append.mp hw).elim (hx w) (hy w)

theorem good_single {F H : Type} {C : Code F H} {w : W F H} (hw : C w) : Good C [w] := by
  intro x hx; simpa using (List.mem_singleton.mp hx).symm ▸ hw

theorem good_free {F H : Type} {C : Code F H} (hf : ∀ f : F, C [Sum.inl f]) (u : List F) :
    Good C (freeFactors u) := by
  intro w hw
  obtain ⟨f,_,he⟩ := List.mem_map.mp hw
  rw [← he]; exact hf f

theorem pure_free {F H : Type} (u : List F) : PureList (freeFactors (H := H) u) := by
  intro w hw
  obtain ⟨f,_,he⟩ := List.mem_map.mp hw
  rw [← he]; exact Or.inl (by simp)

theorem pure_hole {F H : Type} (k : List H) : pure (hole (F := F) k) := by
  apply Or.inr
  intro f hf
  obtain ⟨h,_,hh⟩ := List.mem_map.mp hf
  cases hh

theorem not_pure_of_mixed {F H : Type} {w : W F H} (hm : mixed w) : ¬ pure w := by
  intro hp
  rcases hm with ⟨⟨h,hh⟩,⟨f,hf⟩⟩
  exact hp.elim (fun hno => hno h hh) (fun hno => hno f hf)

theorem mixed_run {F H : Type} (u : List F) (k : List H) (v : List F)
    (hk : k ≠ []) (hctx : u ≠ [] ∨ v ≠ []) : mixed (run u k v) := by
  constructor
  · cases k with
    | nil => contradiction
    | cons h k => exact ⟨h, by simp [run, hole]⟩
  · rcases hctx with hu | hv
    · cases u with
      | nil => contradiction
      | cons f u => exact ⟨f, by simp [run, free]⟩
    · cases v with
      | nil => contradiction
      | cons f v => exact ⟨f, by simp [run, free]⟩

-- A factorization containing one mixed word cannot equal one containing a
-- different mixed word, with all other factors homogeneous.
theorem one_mixed_unique {F H : Type} {x y : W F H}
    {a b c d : List (W F H)} (hm : mixed x)
    (hc : PureList c) (hd : PureList d)
    (he : a ++ [x] ++ b = c ++ [y] ++ d) : x = y := by
  have hx : x ∈ a ++ [x] ++ b := by simp
  rw [he] at hx
  simp only [List.mem_append, List.mem_singleton] at hx
  rcases hx with (hx | hxy) | hx
  · exact False.elim (not_pure_of_mixed hm (hc x hx))
  · exact hxy
  · exact False.elim (not_pure_of_mixed hm (hd x hx))

-- Every H-string whose length is a multiple of r is a product of the
-- literal r-hole codewords. This is a finite induction, not a census.
theorem block_factors {F H : Type} {C : Code F H} {r : Nat}
    (hb : ∀ k : List H, k.length = r → C (hole k))
    (m : Nat) (k : List H) (hlen : k.length = r * m) :
    ∃ xs : List (W F H), Good C xs ∧ PureList xs ∧ xs.flatten = hole k := by
  induction m generalizing k with
  | zero =>
    have he : k = [] := List.length_eq_zero_iff.mp (by simpa using hlen)
    subst k
    refine ⟨[],?_,?_,rfl⟩ <;> simp [Good, PureList]
  | succ m ih =>
    let p := k.take r
    let q := k.drop r
    have hr : r ≤ k.length := by rw [hlen,Nat.mul_succ]; omega
    have hp : p.length = r := by simp [p, Nat.min_eq_left hr]
    have hq : q.length = r*m := by simp [q, hlen, Nat.mul_succ]
    obtain ⟨ys,hyg,hyp,hy⟩ := ih q hq
    refine ⟨hole p :: ys, ?_, ?_, ?_⟩
    · exact good_append (good_single (hb p hp)) hyg
    · apply pure_append (xs := [hole p]) (ys := ys) ?_ hyp
      intro w hw
      have he := List.mem_singleton.mp hw
      rw [he]; exact pure_hole p
    · simp [hy, hole, p, q]

theorem block_factors_mod {F H : Type} {C : Code F H} {r : Nat}
    (hb : ∀ k : List H, k.length = r → C (hole k))
    (k : List H) (hm : k.length % r = 0) :
    ∃ xs : List (W F H), Good C xs ∧ PureList xs ∧ xs.flatten = hole k := by
  apply block_factors hb (k.length / r) k
  have h := Nat.mod_add_div k.length r
  omega

theorem divisible_core_forbidden {F H : Type} {C : Code F H} {r : Nat}
    (ud : UD C) (hf : ∀ f : F, C [Sum.inl f])
    (hb : ∀ k : List H, k.length = r → C (hole k))
    (u : List F) (k : List H) (v : List F) (hk : k ≠ [])
    (hctx : u ≠ [] ∨ v ≠ []) (hw : C (run u k v)) : k.length % r ≠ 0 := by
  intro hm
  obtain ⟨xs,hxg,hxp,hx⟩ := block_factors_mod hb k hm
  let ys := freeFactors u ++ xs ++ freeFactors v
  have hgy : Good C ys := good_append (good_append (good_free hf u) hxg) (good_free hf v)
  have hpy : PureList ys := pure_append (pure_append (pure_free u) hxp) (pure_free v)
  have hflat : [run u k v].flatten = ys.flatten := by simp [ys, free_flat, hx, run]
  have he := ud [run u k v] ys (good_single hw) hgy hflat
  have hmem : run u k v ∈ ys := by rw [← he]; simp
  exact not_pure_of_mixed (mixed_run u k v hk hctx) (hpy _ hmem)

-- Full generalization: exteriors may contain arbitrary products of the
-- free singleton factors AND the uniform hole blocks.
theorem residue_bridge_exists {H : Type} (r : Nat) (hr : 0 < r)
    (k l : List H) (hk : k ≠ []) (heq : k.length % r = l.length % r) :
    ∃ z : List H, (z ++ l).length % r = 0 ∧ (k ++ z).length % r = 0 := by
  obtain ⟨h,t,ht⟩ : ∃ h t, k = h :: t := by
    cases k with
    | nil => contradiction
    | cons h t => exact ⟨h,t,rfl⟩
  let z := List.replicate (r - k.length % r) h
  have hm : k.length % r < r := Nat.mod_lt _ hr
  have hz : z.length = r-k.length%r := by simp [z]
  refine ⟨z,?_,?_⟩
  · rw [List.length_append, hz, Nat.add_mod, ← heq]
    by_cases h0 : k.length % r = 0
    · simp [h0]
    · have hlt : r-k.length%r < r := by omega
      rw [Nat.mod_eq_of_lt hlt]
      have hsum : r-k.length%r + k.length%r = r := by omega
      rw [hsum,Nat.mod_self]
  · rw [List.length_append, hz, Nat.add_comm, Nat.add_mod]
    by_cases h0 : k.length % r = 0
    · simp [h0]
    · have hlt : r-k.length%r < r := by omega
      rw [Nat.mod_eq_of_lt hlt]
      have hsum : r-k.length%r + k.length%r = r := by omega
      rw [hsum,Nat.mod_self]

theorem opposite_full_context {F H : Type} {C : Code F H} {r : Nat}
    (hr : 0 < r) (ud : UD C)
    (hb : ∀ k : List H, k.length = r → C (hole k))
    (U V : List (W F H)) (k l : List H) (hk : k ≠ [])
    (hUg : Good C U) (hVg : Good C V) (hUp : PureList U) (_hVp : PureList V)
    (hw : C (U.flatten ++ hole k)) (hw' : C (hole l ++ V.flatten))
    (hMixed : mixed (U.flatten ++ hole k))
    (hDistinct : U.flatten ++ hole k ≠ hole l ++ V.flatten)
    (heq : k.length % r = l.length % r) : False := by
  obtain ⟨z,h1,h2⟩ := residue_bridge_exists r hr k l hk heq
  obtain ⟨xs,hxg,hxp,hx⟩ := block_factors_mod hb (z ++ l) h1
  obtain ⟨ys,hyg,hyp,hy⟩ := block_factors_mod hb (k ++ z) h2
  let a := [U.flatten ++ hole k] ++ xs ++ V
  let b := U ++ ys ++ [hole l ++ V.flatten]
  have ha : Good C a := good_append (good_append (good_single hw) hxg) hVg
  have hb' : Good C b := good_append (good_append hUg hyg) (good_single hw')
  have hflat : a.flatten = b.flatten := by simp [a,b,hx,hy,hole,List.append_assoc]
  have he := ud a b ha hb' hflat
  have he' : [] ++ [U.flatten ++ hole k] ++ (xs ++ V) =
      (U ++ ys) ++ [hole l ++ V.flatten] ++ [] := by simpa [a,b,List.append_assoc] using he
  exact hDistinct (one_mixed_unique hMixed (pure_append hUp hyp) (by simp [PureList]) he')

def Comp {A : Type} (a b : List A) : Prop := a <+: b ∨ b <+: a

theorem comp_cons {A : Type} {a b : A} {u v : List A} (h : Comp (a::u) (b::v)) :
    a = b ∧ Comp u v := by
  rcases h with h | h
  · have hh := List.cons_prefix_cons.mp h
    exact ⟨hh.1,Or.inl hh.2⟩
  · have hh := List.cons_prefix_cons.mp h
    exact ⟨hh.1.symm,Or.inr hh.2⟩

theorem comp_cancel {A : Type} {a u v : List A} (h : Comp (a++u) (a++v)) : Comp u v := by
  rcases h with h | h
  · exact Or.inl ((List.prefix_append_right_inj a).mp h)
  · exact Or.inr ((List.prefix_append_right_inj a).mp h)

theorem comp_front {A : Type} {a b u v : List A} (h : Comp (a++u) (b++v)) : Comp a b := by
  rcases h with h | h
  · exact List.prefix_or_prefix_of_prefix ((List.prefix_append a u).trans h) (List.prefix_append b v)
  · exact List.prefix_or_prefix_of_prefix (List.prefix_append a u) ((List.prefix_append b v).trans h)

theorem align_left_context {F H : Type} {C : Code F H} (U U' : List (W F H))
    (hU : Good C U) (hU' : Good C U') (hp : PureList U) (hp' : PureList U')
    (h : Comp U.reverse U'.reverse) :
    ∃ A A' : List (W F H), Good C A ∧ Good C A' ∧ PureList A ∧ PureList A' ∧ A ++ U = A' ++ U' := by
  rcases h with ⟨t,ht⟩ | ⟨t,ht⟩
  · have he : t.reverse ++ U = U' := by simpa using congrArg List.reverse ht
    have hmem : ∀ w ∈ t.reverse, w ∈ U' := by intro w hw; rw [← he]; exact List.mem_append_left _ hw
    exact ⟨t.reverse,[],fun w hw => hU' _ (hmem w hw),by simp [Good],fun w hw => hp' _ (hmem w hw),by simp [PureList],by simpa using he⟩
  · have he : t.reverse ++ U' = U := by simpa using congrArg List.reverse ht
    have hmem : ∀ w ∈ t.reverse, w ∈ U := by intro w hw; rw [← he]; exact List.mem_append_left _ hw
    exact ⟨[],t.reverse,by simp [Good],fun w hw => hU _ (hmem w hw),by simp [PureList],fun w hw => hp _ (hmem w hw),by simpa using he.symm⟩

theorem align_right_context {F H : Type} {C : Code F H} (V V' : List (W F H))
    (hV : Good C V) (hV' : Good C V') (hp : PureList V) (hp' : PureList V')
    (h : Comp V V') :
    ∃ B B' : List (W F H), Good C B ∧ Good C B' ∧ PureList B ∧ PureList B' ∧ V ++ B = V' ++ B' := by
  rcases h with ⟨t,ht⟩ | ⟨t,ht⟩
  · have hmem : ∀ w ∈ t, w ∈ V' := by intro w hw; rw [← ht]; exact List.mem_append_right _ hw
    exact ⟨t,[],fun w hw => hV' _ (hmem w hw),by simp [Good],fun w hw => hp' _ (hmem w hw),by simp [PureList],by simpa using ht⟩
  · have hmem : ∀ w ∈ t, w ∈ V := by intro w hw; rw [← ht]; exact List.mem_append_right _ hw
    exact ⟨[],t,by simp [Good],fun w hw => hV _ (hmem w hw),by simp [PureList],fun w hw => hp _ (hmem w hw),by simpa using ht.symm⟩

-- Same literal tag, arbitrary fully parsed exteriors over the free
-- dictionary: simultaneous rectangle comparison forces literal equality.
theorem core_rectangle_collision {F H : Type} {C : Code F H}
    (ud : UD C) (U V U' V' : List (W F H)) (p : W F H)
    (hUg : Good C U) (hVg : Good C V) (hU'g : Good C U') (hV'g : Good C V')
    (hUp : PureList U) (hVp : PureList V) (hU'p : PureList U') (hV'p : PureList V')
    (hw : C (U.flatten ++ p ++ V.flatten)) (hw' : C (U'.flatten ++ p ++ V'.flatten))
    (hm : mixed (U.flatten ++ p ++ V.flatten))
    (hL : Comp U.reverse U'.reverse) (hR : Comp V V') :
    U.flatten ++ p ++ V.flatten = U'.flatten ++ p ++ V'.flatten := by
  obtain ⟨A,A',hAg,hA'g,hAp,hA'p,heA⟩ := align_left_context U U' hUg hU'g hUp hU'p hL
  obtain ⟨B,B',hBg,hB'g,hBp,hB'p,heB⟩ := align_right_context V V' hVg hV'g hVp hV'p hR
  let a := A ++ [U.flatten ++ p ++ V.flatten] ++ B
  let b := A' ++ [U'.flatten ++ p ++ V'.flatten] ++ B'
  have ha : Good C a := good_append (good_append hAg (good_single hw)) hBg
  have hb : Good C b := good_append (good_append hA'g (good_single hw')) hB'g
  have hA := congrArg List.flatten heA
  have hB := congrArg List.flatten heB
  simp only [List.flatten_append] at hA hB
  have hflat : a.flatten = b.flatten := by
    simp only [a,b,List.flatten_append,List.flatten_cons,List.flatten_nil,List.append_nil]
    calc
      A.flatten ++ (U.flatten ++ p ++ V.flatten) ++ B.flatten =
          (A.flatten ++ U.flatten) ++ p ++ (V.flatten ++ B.flatten) := by simp only [List.append_assoc]
      _ = (A'.flatten ++ U'.flatten) ++ p ++ (V'.flatten ++ B'.flatten) := by rw [hA,hB]
      _ = A'.flatten ++ (U'.flatten ++ p ++ V'.flatten) ++ B'.flatten := by simp only [List.append_assoc]
  exact one_mixed_unique hm hA'p hB'p (ud a b ha hb hflat)

-- Token alphabet for the actual prefix dictionary F + H^r.
abbrev FT (F H : Type) (r : Nat) := Sum F {k : List H // k.length = r}

def render {F H : Type} {r : Nat} : FT F H r → W F H
  | .inl f => [Sum.inl f]
  | .inr k => hole k.val

def expand {F H : Type} {r : Nat} (xs : List (FT F H r)) : W F H := (xs.map render).flatten

@[simp] theorem expand_nil {F H : Type} {r : Nat} : expand ([] : List (FT F H r)) = [] := rfl
@[simp] theorem expand_cons {F H : Type} {r : Nat} (x : FT F H r) (xs : List (FT F H r)) :
    expand (x::xs) = render x ++ expand xs := rfl
@[simp] theorem expand_append {F H : Type} {r : Nat} (xs ys : List (FT F H r)) :
    expand (xs++ys) = expand xs ++ expand ys := by simp [expand]

theorem render_nonempty {F H : Type} {r : Nat} (hr : 0 < r) (x : FT F H r) : render x ≠ [] := by
  cases x with
  | inl f => simp [render]
  | inr k =>
    intro he
    have h := congrArg List.length he
    simp [render,hole,k.property] at h
    omega

theorem render_compare {F H : Type} {r : Nat} (hr : 0 < r) (x y : FT F H r)
    (hc : Comp (render x) (render y)) : x = y := by
  cases x with
  | inl f =>
    cases y with
    | inl g =>
      have hh := (comp_cons (u := []) (v := []) hc).1
      exact congrArg Sum.inl (Sum.inl.inj hh)
    | inr k =>
      obtain ⟨ks,hk⟩ := k
      cases ks with
      | nil => simp at hk; omega
      | cons h ks =>
        have hh := (comp_cons (a := Sum.inl f) (b := Sum.inr h) (u := []) (v := ks.map Sum.inr) hc).1
        cases hh
  | inr k =>
    cases y with
    | inl f =>
      obtain ⟨ks,hk⟩ := k
      cases ks with
      | nil => simp at hk; omega
      | cons h ks =>
        have hh := (comp_cons (a := Sum.inr h) (b := Sum.inl f) (u := ks.map Sum.inr) (v := []) hc).1
        cases hh
    | inr l =>
      have hl : (render (F:=F) (H:=H) (.inr k)).length = (render (F:=F) (H:=H) (.inr l)).length := by simp [render,hole,k.property,l.property]
      have he : render (F:=F) (.inr k) = render (.inr l) := hc.elim (fun h => h.eq_of_length hl) (fun h => (h.eq_of_length hl.symm).symm)
      have hkl : k.val = l.val := by
        have hh : k.val.map (Sum.inr : H → Sum F H) = l.val.map Sum.inr := he
        exact (List.map_inj_right (fun _ _ h => Sum.inr.inj h)).mp hh
      exact congrArg Sum.inr (Subtype.ext hkl)

theorem expand_compare {F H : Type} {r : Nat} (hr : 0 < r)
    (xs ys : List (FT F H r)) (h : Comp (expand xs) (expand ys)) : Comp xs ys := by
  induction xs generalizing ys with
  | nil => exact Or.inl List.nil_prefix
  | cons x xs ih =>
    cases ys with
    | nil => exact Or.inr List.nil_prefix
    | cons y ys =>
      have hxy : x = y := render_compare hr x y (comp_front (by simpa only [expand_cons] using h))
      subst y
      have ht : Comp (expand xs) (expand ys) := comp_cancel (a := render x) (by simpa only [expand_cons] using h)
      exact (ih ys ht).elim (fun h => Or.inl (List.cons_prefix_cons.mpr ⟨rfl,h⟩)) (fun h => Or.inr (List.cons_prefix_cons.mpr ⟨rfl,h⟩))

-- A short hole tag followed by a free singleton uniquely fixes the tag,
-- even when distinct tags have unequal lengths.
theorem tag_compare {F H : Type} (p q : List H) (f g : F) (s t : W F H)
    (hc : Comp (hole p ++ [Sum.inl f] ++ s) (hole q ++ [Sum.inl g] ++ t)) :
    p = q ∧ f = g ∧ Comp s t := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil =>
      have hh := comp_cons (a := Sum.inl f) (b := Sum.inl g) (u := s) (v := t) (by simpa [hole] using hc)
      exact ⟨rfl,Sum.inl.inj hh.1,hh.2⟩
    | cons h q =>
      have hh := (comp_cons (a := Sum.inl f) (b := Sum.inr h) (u := s) (v := hole q ++ [Sum.inl g] ++ t) (by simpa [hole] using hc)).1
      cases hh
  | cons h p ih =>
    cases q with
    | nil =>
      have hh := (comp_cons (a := Sum.inr h) (b := Sum.inl g) (u := hole p ++ [Sum.inl f] ++ s) (v := t) (by simpa [hole] using hc)).1
      cases hh
    | cons h' q =>
      have hh := comp_cons (a := Sum.inr h) (b := Sum.inr h') (u := hole p ++ [Sum.inl f] ++ s) (v := hole q ++ [Sum.inl g] ++ t) (by simpa [hole] using hc)
      obtain ⟨he,hfg,hst⟩ := ih q hh.2
      exact ⟨by rw [Sum.inr.inj hh.1,he],hfg,hst⟩

theorem tag_avoids_free {F H : Type} {r : Nat} (p : List H) (f : F) (s : W F H)
    (hp : p ≠ []) (hl : p.length < r) (x : FT F H r) :
    ¬ Comp (hole p ++ [Sum.inl f] ++ s) (render x) := by
  intro hc
  cases x with
  | inl g =>
    cases p with
    | nil => contradiction
    | cons h p =>
      have hh := (comp_cons (a := Sum.inr h) (b := Sum.inl g) (u := hole p ++ [Sum.inl f] ++ s) (v := []) (by simpa [hole,render] using hc)).1
      cases hh
  | inr k =>
    -- Compare the first |p|+1 symbols; the output has an F token there,
    -- whereas the pure block has only H tokens and is longer than p.
    have hpref : hole p ++ [Sum.inl f] <+: hole k.val := by
      have h1 : hole p ++ [Sum.inl f] <+: (hole p ++ [Sum.inl f] ++ s) := List.prefix_append _ _
      have h2 : render (F:=F) (.inr k : FT F H r) = hole k.val := rfl
      rcases hc with h | h
      · exact h1.trans h
      · have hh : hole p ++ [Sum.inl f] <+: render (F:=F) (.inr k : FT F H r) :=
          List.prefix_of_prefix_length_le h1 h (by simp [render,hole,k.property]; omega)
        exact hh
    have hmem : (Sum.inl f : Sum F H) ∈ hole k.val := by
      rcases hpref with ⟨t,ht⟩
      rw [← ht]
      simp
    exact (pure_hole (F:=F) k.val).elim
      (fun hh => by
        -- k is nonempty since |p| < r.
        obtain ⟨a,as,ha⟩ : ∃ a as, k.val = a::as := by
          cases hk : k.val with
          | nil => have h := k.property; simp [hk] at h; omega
          | cons a as => exact ⟨a,as,rfl⟩
        exact hh a (by simp [hole,ha]))
      (fun hh => hh f hmem)

theorem tagged_output_compare {F H : Type} {r : Nat} (hr : 0 < r)
    (p q : List H) (f g : F) (s t : List (FT F H r))
    (hc : Comp (hole p ++ expand (Sum.inl f :: s)) (hole q ++ expand (Sum.inl g :: t))) :
    p = q ∧ Comp (Sum.inl f :: s) (Sum.inl g :: t) := by
  have ht := tag_compare p q f g (expand s) (expand t) (by simpa [render] using hc)
  obtain ⟨he,hfg,hst⟩ := ht
  subst g
  exact ⟨he,(expand_compare hr s t hst).elim (fun h => Or.inl (List.cons_prefix_cons.mpr ⟨rfl,h⟩)) (fun h => Or.inr (List.cons_prefix_cons.mpr ⟨rfl,h⟩))⟩

-- Rectangle packing permutes whole free words. Expansion and moving the
-- literal tag to the front preserve the full token multiset.
theorem output_perm {F H : Type} {r : Nat} (U V T : List (FT F H r)) (p : W F H)
    (h : T.Perm (U.reverse ++ V)) :
    (p ++ expand T).Perm (expand U ++ p ++ expand V) := by
  have hh : T.Perm (U ++ V) := h.trans ((List.reverse_perm U).append_right V)
  have he : (expand T).Perm (expand U ++ expand V) := by
    simpa [expand] using (hh.map render).flatten
  have ha := he.append_left p
  exact ha.trans (by simpa [List.append_assoc] using (List.perm_append_comm (l₁:=p) (l₂:=expand U)).append_right (expand V))

#print axioms block_factors
#print axioms divisible_core_forbidden
#print axioms residue_bridge_exists
#print axioms opposite_full_context
#print axioms core_rectangle_collision
#print axioms render_compare
#print axioms expand_compare
#print axioms tag_compare
#print axioms tag_avoids_free
#print axioms tagged_output_compare
#print axioms output_perm
end UniformHoleBlocks23
