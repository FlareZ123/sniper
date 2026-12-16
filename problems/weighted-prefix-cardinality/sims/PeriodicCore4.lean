import Std

/-! Agent 4: exact packing of arbitrarily mixed periodic hole cores.
The alphabet is `Option A`: `none` is the hole token, and each `some a`
is a freely available singleton.  All UD hypotheses refer to arbitrary
finite factor lists, not to bounded searches. -/
namespace PeriodicCore4

abbrev W (A : Type) := List (Option A)
abbrev Code (A : Type) := W A → Prop

def pref {A : Type} (u v : List A) : Prop := ∃ t, v = u ++ t
def comp {A : Type} (u v : List A) : Prop := pref u v ∨ pref v u

theorem pref_nil {A : Type} (v : List A) : pref [] v := ⟨v, by simp⟩
theorem pref_app {A : Type} (u v : List A) : pref u (u ++ v) := ⟨v,rfl⟩
theorem pref_trans {A : Type} {u v w : List A} (h : pref u v) (g : pref v w) : pref u w := by
  rcases h with ⟨x,rfl⟩; rcases g with ⟨y,rfl⟩
  exact ⟨x++y, by simp [List.append_assoc]⟩

theorem pref_cancel {A : Type} {u v w : List A} (h : pref (u++v) (u++w)) : pref v w := by
  rcases h with ⟨t,ht⟩
  rw [List.append_assoc] at ht
  exact ⟨t,List.append_cancel_left ht⟩

theorem comp_cancel {A : Type} {u v w : List A} (h : comp (u++v) (u++w)) : comp v w :=
  h.elim (fun h => Or.inl (pref_cancel h)) (fun h => Or.inr (pref_cancel h))

theorem comp_symm {A : Type} {u v : List A} (h : comp u v) : comp v u := h.elim Or.inr Or.inl

theorem comp_head {A : Type} {a b : A} {u v : List A} (h : comp (a::u) (b::v)) : a = b := by
  rcases h with ⟨t,ht⟩ | ⟨t,ht⟩
  · have hh : b = a := by simpa using congrArg List.head? ht
    exact hh.symm
  · simpa using congrArg List.head? ht

theorem comp_cons {A : Type} {a : A} {u v : List A} : comp (a::u) (a::v) ↔ comp u v := by
  constructor
  · exact fun h => comp_cancel (u := [a]) h
  · rintro (⟨t,ht⟩ | ⟨t,ht⟩)
    · exact Or.inl ⟨t,by simp [ht]⟩
    · exact Or.inr ⟨t,by simp [ht]⟩

theorem comp_map_some {A : Type} {u v : List A} (h : comp (u.map some) (v.map some)) : comp u v := by
  have aux (u v : List A) (h : pref (u.map some) (v.map some)) : pref u v := by
    induction u generalizing v with
    | nil => exact pref_nil _
    | cons a u ih =>
      cases v with
      | nil => rcases h with ⟨t,ht⟩; simp at ht
      | cons b v =>
        have he : a = b := Option.some.inj (comp_head (Or.inl h))
        subst b
        have htail : pref (u.map some) (v.map some) := pref_cancel (u := [some a]) h
        obtain ⟨t,ht⟩ := ih v htail
        exact ⟨t,by simp [ht]⟩
  exact h.elim (fun h => Or.inl (aux u v h)) (fun h => Or.inr (aux v u h))

def sep {A I : Type} (L R : I → List A) : Prop :=
  ∀ i j, i ≠ j → ¬ (comp (L i) (L j) ∧ comp (R i) (R j))
def packed {A I : Type} (L R P : I → List A) : Prop :=
  (∀ i, (P i).Perm (L i ++ R i)) ∧ (∀ i j, i ≠ j → ¬ comp (P i) (P j))
def packing {A I : Type} (L R : I → List A) : Prop := ∃ P, packed L R P

theorem packed_swap {A I : Type} {L R P : I → List A} (h : packed L R P) : packed R L P :=
  ⟨fun i => (h.1 i).trans List.perm_append_comm,h.2⟩

theorem sep_swap {A I : Type} {L R : I → List A} (h : sep L R) : sep R L :=
  fun i j hij hc => h i j hij ⟨hc.2,hc.1⟩

-- If the left side is nonempty for every rectangle, the packing may be
-- required to keep that side's first symbol.  This extra constraint is
-- what makes different periodic ranks compatible in the marker case.
theorem split_left {A : Type} {n : Nat}
    (ih : ∀ (I : Type) (L R : I → List A),
      (∀ i, (L i).length + (R i).length ≤ n) → sep L R → packing L R)
    {I : Type} (L R : I → List A)
    (hb : ∀ i, (L i).length + (R i).length ≤ n+1)
    (hs : sep L R) (hn : ∀ i, L i ≠ []) :
    ∃ P, packed L R P ∧ ∀ i, (P i).head? = (L i).head? := by
  classical
  have hex : ∀ i, ∃ a, (L i).head? = some a := by
    intro i
    cases h : L i with
    | nil => exact False.elim (hn i h)
    | cons a tail => exact ⟨a,rfl⟩
  let J (a : A) := {i : I // (L i).head? = some a}
  have hcons (a : A) (i : J a) : L i.val = a :: (L i.val).tail := by
    have hi := i.property
    cases hh : L i.val with
    | nil => simp [hh] at hi
    | cons b tail => simp [hh] at hi; simp [hi]
  have hpack (a : A) : packing (fun i : J a => (L i.val).tail) (fun i : J a => R i.val) := by
    apply ih
    · intro i
      have hh := hb i.val
      have hc := congrArg List.length (hcons a i)
      simp only [List.length_cons] at hc
      omega
    · intro i j hij hc
      have hne : i.val ≠ j.val := fun h => hij (Subtype.ext h)
      apply hs i.val j.val hne
      refine ⟨?_,hc.2⟩
      rw [hcons a i,hcons a j]
      exact comp_cons.mpr hc.1
  let P (a : A) : J a → List A := Classical.choose (hpack a)
  have hm (a : A) := (Classical.choose_spec (hpack a)).1
  have hp (a : A) := (Classical.choose_spec (hpack a)).2
  let aOf (i : I) := Classical.choose (hex i)
  let ji (i : I) : J (aOf i) := ⟨i,Classical.choose_spec (hex i)⟩
  let out (i : I) := aOf i :: P (aOf i) (ji i)
  refine ⟨out,⟨?_,?_⟩,?_⟩
  · intro i
    have hh := hm (aOf i) (ji i)
    change (P (aOf i) (ji i)).Perm ((L i).tail ++ R i) at hh
    have hc := hcons (aOf i) (ji i)
    change L i = aOf i :: (L i).tail at hc
    change (aOf i :: P (aOf i) (ji i)).Perm (L i ++ R i)
    rw [hc]
    exact List.Perm.cons _ hh
  · have aux (a b : A) (i : J a) (j : J b) (hne : i.val ≠ j.val) :
        ¬ comp (a :: P a i) (b :: P b j) := by
      intro hc
      have heq : a = b := comp_head hc
      subst b
      exact hp a i j (fun h => hne (congrArg Subtype.val h)) (comp_cons.mp hc)
    intro i j hij
    exact aux (aOf i) (aOf j) (ji i) (ji j) hij
  · intro i
    exact (Classical.choose_spec (hex i)).symm

theorem rectangle_packing (A : Type) (n : Nat) : ∀ (I : Type) (L R : I → List A),
    (∀ i, (L i).length + (R i).length ≤ n) → sep L R → packing L R := by
  induction n with
  | zero =>
    intro I L R hb hs
    have hnil (i : I) : L i = [] ∧ R i = [] := by
      have h := hb i
      exact ⟨List.length_eq_zero_iff.mp (by omega),List.length_eq_zero_iff.mp (by omega)⟩
    refine ⟨fun _ => [],⟨?_,?_⟩⟩
    · intro i; simp [(hnil i).1,(hnil i).2]
    · intro i j hij
      exact False.elim (hs i j hij ⟨Or.inl (by rw [(hnil i).1]; exact pref_nil _),
        Or.inl (by rw [(hnil i).2]; exact pref_nil _)⟩)
  | succ n ih =>
    intro I L R hb hs
    classical
    by_cases hfull : ∃ i, L i = [] ∧ R i = []
    · obtain ⟨i,hiL,hiR⟩ := hfull
      have heq : ∀ j, j = i := by
        intro j
        by_cases hn : j = i
        · exact hn
        · exact False.elim (hs j i hn ⟨Or.inr (by rw [hiL]; exact pref_nil _),
            Or.inr (by rw [hiR]; exact pref_nil _)⟩)
      refine ⟨fun _ => [],⟨?_,?_⟩⟩
      · intro j; rw [heq j]; simp [hiL,hiR]
      · intro i j hij; exact False.elim (hij ((heq i).trans (heq j).symm))
    · by_cases hL : ∀ i, L i ≠ []
      · obtain ⟨P,hP,_⟩ := split_left ih L R hb hs hL
        exact ⟨P,hP⟩
      · have hR : ∀ i, R i ≠ [] := by
          intro i hi
          obtain ⟨j,hj⟩ := Classical.not_forall.mp hL
          have hj : L j = [] := Classical.not_not.mp hj
          have hij : i ≠ j := by
            intro heq; subst i; exact hfull ⟨j,hj,hi⟩
          exact hs i j hij ⟨Or.inr (by rw [hj]; exact pref_nil _),
            Or.inl (by rw [hi]; exact pref_nil _)⟩
        obtain ⟨P,hP,_⟩ := split_left ih R L (fun i => by simpa [Nat.add_comm] using hb i)
          (sep_swap hs) hR
        exact ⟨P,packed_swap hP⟩

theorem rectangle_left {A I : Type} (n : Nat) (L R : I → List A)
    (hb : ∀ i, (L i).length + (R i).length ≤ n) (hs : sep L R)
    (hn : ∀ i,L i ≠ []) : ∃ P, packed L R P ∧ ∀ i,(P i).head? = (L i).head? :=
  split_left (rectangle_packing A n) L R (fun i => Nat.le_succ_of_le (hb i)) hs hn

theorem rectangle_right {A I : Type} (n : Nat) (L R : I → List A)
    (hb : ∀ i, (L i).length + (R i).length ≤ n) (hs : sep L R)
    (hn : ∀ i,R i ≠ []) : ∃ P, packed L R P ∧ ∀ i,(P i).head? = (R i).head? := by
  obtain ⟨P,hP,hh⟩ := rectangle_left n R L (fun i => by simpa [Nat.add_comm] using hb i) (sep_swap hs) hn
  exact ⟨P,packed_swap hP,hh⟩


def pure {A : Type} (n : Nat) : W A := List.replicate n none
def run {A : Type} (u : List A) (n : Nat) (v : List A) : W A :=
  u.map some ++ pure n ++ v.map some

def Good {A : Type} (C : Code A) (xs : List (W A)) : Prop := ∀ w ∈ xs,C w
def UD {A : Type} (C : Code A) : Prop :=
  ∀ xs ys : List (W A), Good C xs → Good C ys → xs.flatten = ys.flatten → xs = ys

def freeFactors {A : Type} (u : List A) : List (W A) := u.map (fun a => [some a])

theorem free_flat {A : Type} (u : List A) : (freeFactors u).flatten = u.map some := by
  induction u with
  | nil => rfl
  | cons a u ih => simp [freeFactors] at ih ⊢; exact ih

theorem good_append {A : Type} {C : Code A} {xs ys : List (W A)} (hx : Good C xs) (hy : Good C ys) :
    Good C (xs ++ ys) := by
  intro w hw; exact (List.mem_append.mp hw).elim (hx w) (hy w)

theorem good_single {A : Type} {C : Code A} {w : W A} (h : C w) : Good C [w] := by
  intro x hx; simpa using (List.mem_singleton.mp hx).symm ▸ h

theorem good_free {A : Type} {C : Code A} (hfree : ∀ a,C [some a]) (u : List A) : Good C (freeFactors u) := by
  intro w hw
  obtain ⟨a,_,he⟩ := List.mem_map.mp hw
  rw [← he]; exact hfree a

theorem good_rep {A : Type} {C : Code A} (w : W A) (k : Nat) (hc : C w) :
    Good C (List.replicate k w) := by
  intro v hv; exact (List.eq_of_mem_replicate hv) ▸ hc

theorem pure_add {A : Type} (m n : Nat) : (pure m : W A) ++ pure n = pure (m+n) := by
  simp [pure]

theorem pure_flat {A : Type} (r k : Nat) : (List.replicate k (pure r : W A)).flatten = pure (r*k) := by
  induction k with
  | zero => simp [pure]
  | succ k ih => rw [List.replicate_succ,List.flatten_cons,ih,pure_add,Nat.mul_succ,Nat.add_comm]

theorem none_in_run {A : Type} (u v : List A) {n : Nat} (hn : 0 < n) : none ∈ run u n v := by
  simp [run,pure,Nat.ne_of_gt hn]

theorem run_not_free {A : Type} (u v : List A) {n : Nat} (hn : 0 < n) (a : A) : run u n v ≠ [some a] := by
  intro he; have h := none_in_run u v hn; rw [he] at h; simp at h

theorem align_left {A : Type} {u u' : List A} (h : comp u.reverse u'.reverse) :
    ∃ p p', p ++ u = p' ++ u' := by
  rcases h with ⟨t,ht⟩ | ⟨t,ht⟩
  · have he : u' = t.reverse ++ u := by simpa using congrArg List.reverse ht
    exact ⟨t.reverse,[],by simp [he]⟩
  · have he : u = t.reverse ++ u' := by simpa using congrArg List.reverse ht
    exact ⟨[],t.reverse,by simp [he]⟩

theorem align_right {A : Type} {v v' : List A} (h : comp v v') : ∃ q q',v ++ q = v' ++ q' := by
  rcases h with ⟨t,ht⟩ | ⟨t,ht⟩
  · exact ⟨t,[],by simp [ht]⟩
  · exact ⟨[],t,by simp [ht]⟩

-- All alignment is literal: reverse only the sequence of free tokens.
-- The marked factor w appears in the left factor list but not the right.
theorem aligned_collision {A : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    {xs ys : List (W A)} {w : W A} {u v u' v' : List A} {n : Nat}
    (hx : Good C xs) (hy : Good C ys)
    (hflatx : xs.flatten = run u n v) (hflaty : ys.flatten = run u' n v')
    (hwx : w ∈ xs) (hwy : w ∉ ys) (hnf : ∀ a,w ≠ [some a])
    (hl : comp u.reverse u'.reverse) (hr : comp v v') : False := by
  obtain ⟨p,p',hp⟩ := align_left hl
  obtain ⟨q,q',hq⟩ := align_right hr
  have hpx : Good C (freeFactors p ++ xs ++ freeFactors q) :=
    good_append (good_append (good_free hfree p) hx) (good_free hfree q)
  have hpy : Good C (freeFactors p' ++ ys ++ freeFactors q') :=
    good_append (good_append (good_free hfree p') hy) (good_free hfree q')
  have hflat : (freeFactors p ++ xs ++ freeFactors q).flatten =
      (freeFactors p' ++ ys ++ freeFactors q').flatten := by
    simp only [List.flatten_append,free_flat,hflatx,hflaty,run]
    have hp' := congrArg (List.map (some : A → Option A)) hp
    have hq' := congrArg (List.map (some : A → Option A)) hq
    simp only [List.map_append] at hp' hq'
    calc
      _ = (p.map some ++ u.map some) ++ pure n ++ (v.map some ++ q.map some) := by simp [List.append_assoc]
      _ = (p'.map some ++ u'.map some) ++ pure n ++ (v'.map some ++ q'.map some) := by rw [hp',hq']
      _ = _ := by simp [List.append_assoc]
  have he := hud _ _ hpx hpy hflat
  have hw : w ∈ freeFactors p' ++ ys ++ freeFactors q' := by rw [← he]; simp [hwx]
  have hn (l : List A) : w ∉ freeFactors l := by
    intro hm; obtain ⟨a,_,ha⟩ := List.mem_map.mp hm; exact hnf a ha.symm
  simp only [List.mem_append,hn,hwy,or_false] at hw

theorem same_rank_sep {A : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    {u v u' v' : List A} {n : Nat} (hn : 0 < n)
    (hc : C (run u n v)) (hc' : C (run u' n v')) (hne : run u n v ≠ run u' n v')
    (hl : comp u.reverse u'.reverse) (hr : comp v v') : False := by
  apply aligned_collision hud hfree (xs := [run u n v]) (ys := [run u' n v']) (w := run u n v) (n := n)
    (good_single hc) (good_single hc') (by simp) (by simp) (by simp) (by simpa using hne)
    (run_not_free u v hn) hl hr

-- A smaller one-sided run can absorb any number of copies of the pure
-- marker on its empty side.  It then obeys the same rectangle obstruction.
theorem one_sided_expand_sep {A : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    {u v u' v' : List A} {n m r k : Nat} (hn : 0 < n) (hm : m = n + r*k)
    (hmarker : C (pure r)) (hc : C (run u n v)) (hc' : C (run u' m v'))
    (hne : run u n v ≠ run u' m v') (hside : u = [] ∨ v = [])
    (hl : comp u.reverse u'.reverse) (hr : comp v v') : False := by
  rcases hside with hu | hv
  · have hf : (List.replicate k (pure r : W A) ++ [run u n v]).flatten = run u m v := by
      simp only [List.flatten_append,pure_flat,List.flatten_cons,List.flatten_nil,List.append_nil,run,hu,List.map_nil,List.nil_append]
      rw [← List.append_assoc,pure_add,hm,Nat.add_comm (r*k) n]
    exact aligned_collision hud hfree (xs := List.replicate k (pure r) ++ [run u n v])
      (ys := [run u' m v']) (w := run u n v) (good_append (good_rep _ _ hmarker) (good_single hc))
      (good_single hc') hf (by simp) (by simp) (by simpa using hne) (run_not_free u v hn) hl hr
  · have hf : ([run u n v] ++ List.replicate k (pure r : W A)).flatten = run u m v := by
      simp [run,hv,pure_flat,pure_add,hm,List.append_assoc]
    exact aligned_collision hud hfree (xs := [run u n v] ++ List.replicate k (pure r))
      (ys := [run u' m v']) (w := run u n v) (good_append (good_single hc) (good_rep _ _ hmarker))
      (good_single hc') hf (by simp) (by simp) (by simpa using hne) (run_not_free u v hn) hl hr


theorem some_in_run {A : Type} (u v : List A) (n : Nat) (hc : u ≠ [] ∨ v ≠ []) :
    ∃ a,some a ∈ run u n v := by
  rcases hc with h | h
  · cases hu : u with
    | nil => exact False.elim (h hu)
    | cons a t => exact ⟨a,by simp [run]⟩
  · cases hv : v with
    | nil => exact False.elim (h hv)
    | cons a t => exact ⟨a,by simp [run]⟩

theorem run_not_pure {A : Type} (u v : List A) (n r : Nat) (hc : u ≠ [] ∨ v ≠ []) :
    run u n v ≠ pure r := by
  intro he
  obtain ⟨a,ha⟩ := some_in_run u v n hc
  rw [he] at ha
  simp [pure] at ha

theorem nonzero_residue {A : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    {u v : List A} {n r : Nat} (hn : 0 < n) (hctx : u ≠ [] ∨ v ≠ [])
    (hc : C (run u n v)) (hm : C (pure r)) : n % r ≠ 0 := by
  intro hz
  have hn' : n = r * (n/r) := by have h := Nat.mod_add_div n r; omega
  let xs := freeFactors u ++ List.replicate (n/r) (pure r : W A) ++ freeFactors v
  have hg : Good C xs := good_append (good_append (good_free hfree u) (good_rep _ _ hm)) (good_free hfree v)
  have hf : xs.flatten = ([run u n v]).flatten := by
    simp only [xs,List.flatten_append,free_flat,pure_flat,List.flatten_cons,List.flatten_nil,List.append_nil,run]
    rw [← hn']
  have he := hud _ _ hg (good_single hc) hf
  have hmem : run u n v ∈ xs := by rw [he]; simp
  have hno (t : List A) : run u n v ∉ freeFactors t := by
    intro h; obtain ⟨a,_,ha⟩ := List.mem_map.mp h; exact run_not_free u v hn a ha.symm
  simp only [xs,List.mem_append,hno,false_or,or_false] at hmem
  exact run_not_pure u v n r hctx (List.eq_of_mem_replicate hmem)

theorem mod_expand {n m r : Nat} (hle : n ≤ m) (he : n % r = m % r) :
    ∃ k,m = n + r*k := by
  refine ⟨m/r-n/r,?_⟩
  have h1 := Nat.mod_add_div n r
  have h2 := Nat.mod_add_div m r
  have hd : n/r ≤ m/r := Nat.div_le_div_right hle
  have h3 := Nat.mul_le_mul_left r hd
  rw [Nat.mul_sub_left_distrib]
  omega

theorem nonempty_pair {A : Type} {u v : List A} (h : u ≠ [] ∨ v ≠ []) : 0 < u.length + v.length := by
  rcases h with h | h
  · have := List.length_pos_iff.mpr h; omega
  · have := List.length_pos_iff.mpr h; omega

-- A prefix whose first non-hole symbol appears earlier cannot compare
-- with a word that is still in a hole run at that position.
theorem run_boundary {A : Type} {n m : Nat} {t s : W A} {a : A}
    (hlt : n < m) : ¬ comp ((pure n : W A) ++ some a :: t) (pure m ++ s) := by
  intro hc
  have hm : m = n+(m-n) := by omega
  rw [hm,← pure_add,List.append_assoc] at hc
  have ht := comp_cancel hc
  have hpos : 0 < m-n := by omega
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hpos)
  rw [hk] at ht
  change comp (some a :: t) ((List.replicate (k+1) none : W A) ++ s) at ht
  rw [List.replicate_succ,List.cons_append] at ht
  have h := comp_head ht
  simp at h

theorem pure_avoid_free {A : Type} {h : Nat} {a : A} {t : W A} (hh : 0 < h) :
    ∀ b : A, ¬ comp ((pure h : W A) ++ some a :: t) [some b] := by
  intro b hc
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hh)
  rw [hk] at hc
  change comp ((List.replicate (k+1) none : W A) ++ some a :: t) [some b] at hc
  rw [List.replicate_succ,List.cons_append] at hc
  have h := comp_head hc
  simp at h

def weave {A : Type} (h q : Nat) (t : List A) : W A :=
  match t with
  | [] => pure (h+q)
  | a::v => pure h ++ some a :: (pure q ++ v.map some)

theorem weave_perm {A : Type} (h q : Nat) (t : List A) :
    (weave h q t).Perm ((pure (h+q) : W A) ++ t.map some) := by
  cases t with
  | nil => simp [weave]
  | cons a v =>
    unfold weave
    rw [← pure_add,List.map_cons,List.append_assoc]
    apply List.Perm.append_left
    change ([some a] ++ (pure q ++ v.map some)).Perm (pure q ++ ([some a] ++ v.map some))
    exact List.perm_append_comm_assoc _ _ _

theorem weave_run_perm {A : Type} {h q n : Nat} {t u v : List A} (he : h+q = n)
    (hp : t.Perm (u.reverse ++ v)) : (weave h q t).Perm (run u n v) := by
  have h1 := hp.trans ((List.reverse_perm u).append_right v)
  have h2 := h1.map (some : A → Option A)
  rw [List.map_append] at h2
  apply (weave_perm h q t).trans
  rw [he]
  apply (h2.append_left _).trans
  simpa [run,List.append_assoc] using (List.perm_append_comm_assoc (pure n : W A) (u.map some) (v.map some))

theorem weave_diff_h {A : Type} {h h' q q' : Nat} {t t' : List A}
    (hlt : h < h') (ht : t ≠ []) (ht' : t' ≠ []) : ¬ comp (weave h q t) (weave h' q' t') := by
  cases t with
  | nil => exact False.elim (ht rfl)
  | cons a v =>
    cases t' with
    | nil => exact False.elim (ht' rfl)
    | cons b w => exact run_boundary hlt

theorem weave_equal_rank {A : Type} {h q : Nat} {t t' : List A}
    (ht : t ≠ []) (ht' : t' ≠ []) (hc : comp (weave h q t) (weave h q t')) : comp t t' := by
  cases t with
  | nil => exact False.elim (ht rfl)
  | cons a v =>
    cases t' with
    | nil => exact False.elim (ht' rfl)
    | cons b w =>
      have hc' : comp (some a :: ((pure q : W A) ++ v.map some))
          (some b :: (pure q ++ w.map some)) := comp_cancel hc
      have he := Option.some.inj (comp_head hc')
      subst b
      exact comp_cons.mpr (comp_map_some (comp_cancel (comp_cons.mp hc')))

theorem weave_shorter_block {A : Type} {h q q' : Nat} {t t' : List A}
    (hlt : q < q') (ht : t ≠ []) (ht' : t' ≠ [])
    (hc : comp (weave h q t) (weave h q' t')) : ∃ a,t = [a] ∧ t'.head? = some a := by
  cases t with
  | nil => exact False.elim (ht rfl)
  | cons a v =>
    cases t' with
    | nil => exact False.elim (ht' rfl)
    | cons b w =>
      have hc' : comp (some a :: ((pure q : W A) ++ v.map some))
          (some b :: (pure q' ++ w.map some)) := comp_cancel hc
      have he := Option.some.inj (comp_head hc')
      subst b
      have hh := comp_cons.mp hc'
      cases v with
      | nil => exact ⟨a,rfl,rfl⟩
      | cons c z => exact False.elim (run_boundary hlt hh)

theorem weave_avoid_free {A : Type} {h q : Nat} {t : List A} (hh : 0 < h) (ht : t ≠ []) :
    ∀ a : A, ¬ comp (weave h q t) [some a] := by
  cases t with
  | nil => exact False.elim (ht rfl)
  | cons a v => exact pure_avoid_free hh

theorem weave_avoid_marker {A : Type} {h q r : Nat} {t : List A} (hh : h < r) (ht : t ≠ []) :
    ¬ comp (weave h q t) (pure r) := by
  cases t with
  | nil => exact False.elim (ht rfl)
  | cons a v => simpa [weave] using (run_boundary (A := A) (t := pure q ++ v.map some) (s := []) (a := a) hh)


def leftSmall {A I : Type} (U V : I → List A) (N : I → Nat) (r h : Nat) : Prop :=
  ∃ i, N i % r = h ∧ (U i).length = 1 ∧ V i = []
def rightSmall {A I : Type} (U V : I → List A) (N : I → Nat) (r h : Nat) : Prop :=
  ∃ i, N i % r = h ∧ U i = [] ∧ (V i).length = 1

theorem lower_collision {A I : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (run (U i) (N i) (V i)))
    (hinj : ∀ i j,run (U i) (N i) (V i) = run (U j) (N j) (V j) → i = j)
    {r : Nat} (hm : C (pure r)) {i j : I} (hne : i ≠ j) (hle : N i ≤ N j)
    (he : N i % r = N j % r) (hs : U i = [] ∨ V i = [])
    (hl : comp (U i).reverse (U j).reverse) (hr : comp (V i) (V j)) : False := by
  obtain ⟨k,hk⟩ := mod_expand hle he
  exact one_sided_expand_sep hud hfree (hn i) hk hm (hc i) (hc j) (fun h => hne (hinj i j h)) hs hl hr

theorem opposite_sides {A I : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (run (U i) (N i) (V i)))
    (hinj : ∀ i j,run (U i) (N i) (V i) = run (U j) (N j) (V j) → i = j)
    {r : Nat} (hm : C (pure r)) {i j : I} (he : N i % r = N j % r)
    (hi : U i ≠ []) (hi' : V i = []) (hj : U j = []) (hj' : V j ≠ []) : False := by
  have hne : i ≠ j := by intro h; subst j; exact hi hj
  have hl : comp (U i).reverse (U j).reverse := by rw [hj,List.reverse_nil]; exact Or.inr (pref_nil _)
  have hv : comp (V i) (V j) := by rw [hi']; exact Or.inl (pref_nil _)
  rcases Nat.le_total (N i) (N j) with h | h
  · exact lower_collision hud hfree U V N hn hc hinj hm hne h he (Or.inr hi') hl hv
  · exact lower_collision hud hfree U V N hn hc hinj hm (Ne.symm hne) h he.symm (Or.inl hj) (comp_symm hl) (comp_symm hv)

theorem context_nonempty {A I : Type} (U V T : I → List A)
    (hp : ∀ i,(T i).Perm ((U i).reverse ++ V i)) (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) :
    ∀ i,T i ≠ [] := by
  intro i he
  have h := (hp i).length_eq
  rw [he,List.length_nil,List.length_append,List.length_reverse] at h
  have h' := nonempty_pair (hctx i)
  omega

theorem rank_pack {A I : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (run (U i) (N i) (V i)))
    (hinj : ∀ i j,run (U i) (N i) (V i) = run (U j) (N j) (V j) → i = j)
    (B : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ B) :
    ∃ T : I → List A, (∀ i,(T i).Perm ((U i).reverse ++ V i)) ∧
       (∀ i j,i ≠ j → N i = N j → ¬ comp (T i) (T j)) := by
  classical
  let J (k : Nat) := {i : I // N i = k}
  have hpack (k : Nat) : packing (fun i : J k => (U i.val).reverse) (fun i : J k => V i.val) := by
    apply rectangle_packing A B
    · intro i; simpa using hb i.val
    · intro i j hne hcomp
      have he := i.property.trans j.property.symm
      apply same_rank_sep hud hfree (hn i.val) (hc i.val) (hc' := by rw [he]; exact hc j.val)
        (hne := ?_) hcomp.1 hcomp.2
      intro h; apply hne; apply Subtype.ext; apply hinj; simpa [he] using h
  let P (k : Nat) := Classical.choose (hpack k)
  have hp (k : Nat) := Classical.choose_spec (hpack k)
  let T (i : I) := P (N i) ⟨i,rfl⟩
  refine ⟨T,fun i => (hp (N i)).1 ⟨i,rfl⟩,?_⟩
  have aux (k l : Nat) (i : J k) (j : J l) (he : k = l) (hne : i.val ≠ j.val) : ¬ comp (P k i) (P l j) := by
    subst l
    exact (hp k).2 i j (fun h => hne (congrArg Subtype.val h))
  intro i j hne he
  exact aux (N i) (N j) ⟨i,rfl⟩ ⟨j,rfl⟩ he hne

theorem marker_rank_pack {A I : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (run (U i) (N i) (V i)))
    (hinj : ∀ i j,run (U i) (N i) (V i) = run (U j) (N j) (V j) → i = j)
    (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) {r : Nat} (hm : C (pure r))
    (B : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ B) :
    ∃ T : I → List A, (∀ i,(T i).Perm ((U i).reverse ++ V i)) ∧
       (∀ i j,i ≠ j → N i = N j → ¬ comp (T i) (T j)) ∧
       (∀ i j a,N i < N j → N i % r = N j % r → T i = [a] → (T j).head? ≠ some a) := by
  classical
  have hlNon (h : Nat) (hl : leftSmall U V N r h) : ∀ j,N j % r = h → U j ≠ [] := by
    obtain ⟨i,hi,hiL,hiR⟩ := hl
    intro j hj hjL
    have hiN : U i ≠ [] := by intro he; simp [he] at hiL
    have hjN : V j ≠ [] := (hctx j).resolve_left (by simp [hjL])
    exact opposite_sides hud hfree U V N hn hc hinj hm (hi.trans hj.symm) hiN hiR hjL hjN
  have hrNon (h : Nat) (hr : rightSmall U V N r h) : ∀ j,N j % r = h → V j ≠ [] := by
    obtain ⟨i,hi,hiL,hiR⟩ := hr
    intro j hj hjR
    have hiN : V i ≠ [] := by intro he; simp [he] at hiR
    have hjN : U j ≠ [] := (hctx j).resolve_right (by simp [hjR])
    exact opposite_sides hud hfree U V N hn hc hinj hm (hj.trans hi.symm) hjN hjR hiL hiN
  let J (k : Nat) := {i : I // N i = k}
  have hpack (k : Nat) : ∃ T : J k → List A,
      packed (fun i : J k => (U i.val).reverse) (fun i : J k => V i.val) T ∧
      (leftSmall U V N r (k % r) → ∀ i,(T i).head? = (U i.val).reverse.head?) ∧
      (rightSmall U V N r (k % r) → ∀ i,(T i).head? = (V i.val).head?) := by
    let L (i : J k) := (U i.val).reverse
    let R (i : J k) := V i.val
    have hbound : ∀ i,(L i).length + (R i).length ≤ B := by intro i; simpa [L,R] using hb i.val
    have hsep : sep L R := by
      intro i j hne hcomp
      have he := i.property.trans j.property.symm
      apply same_rank_sep hud hfree (hn i.val) (hc i.val) (hc' := by rw [he]; exact hc j.val)
        (hne := ?_) hcomp.1 hcomp.2
      intro h; apply hne; apply Subtype.ext; apply hinj; simpa [he] using h
    by_cases hleft : leftSmall U V N r (k % r)
    · have hnot : ¬ rightSmall U V N r (k % r) := by
        rintro ⟨j,hj,hjL,_⟩; exact hlNon _ hleft j hj hjL
      have hnon : ∀ i,L i ≠ [] := by
        intro i he; apply hlNon _ hleft i.val (by rw [i.property]); simpa [L] using he
      obtain ⟨T,hT,hhead⟩ := rectangle_left B L R hbound hsep hnon
      exact ⟨T,hT,fun _ => hhead,fun h => False.elim (hnot h)⟩
    · by_cases hright : rightSmall U V N r (k % r)
      · have hnon : ∀ i,R i ≠ [] := by intro i; exact hrNon _ hright i.val (by rw [i.property])
        obtain ⟨T,hT,hhead⟩ := rectangle_right B L R hbound hsep hnon
        exact ⟨T,hT,fun h => False.elim (hleft h),fun _ => hhead⟩
      · obtain ⟨T,hT⟩ := rectangle_packing A B (J k) L R hbound hsep
        exact ⟨T,hT,fun h => False.elim (hleft h),fun h => False.elim (hright h)⟩
  let P (k : Nat) := Classical.choose (hpack k)
  have hp (k : Nat) := Classical.choose_spec (hpack k)
  let T (i : I) := P (N i) ⟨i,rfl⟩
  have hperm (i : I) : (T i).Perm ((U i).reverse ++ V i) := (hp (N i)).1.1 ⟨i,rfl⟩
  have hleft (i : I) (h : leftSmall U V N r (N i % r)) : (T i).head? = (U i).reverse.head? :=
    (hp (N i)).2.1 h ⟨i,rfl⟩
  have hright (i : I) (h : rightSmall U V N r (N i % r)) : (T i).head? = (V i).head? :=
    (hp (N i)).2.2 h ⟨i,rfl⟩
  refine ⟨T,hperm,?_,?_⟩
  · have aux (k l : Nat) (i : J k) (j : J l) (he : k = l) (hne : i.val ≠ j.val) : ¬ comp (P k i) (P l j) := by
      subst l
      exact (hp k).1.2 i j (fun h => hne (congrArg Subtype.val h))
    intro i j hne he; exact aux (N i) (N j) ⟨i,rfl⟩ ⟨j,rfl⟩ he hne
  · intro i j a hlt he hsingle hhead
    have hlen := (hperm i).length_eq
    rw [hsingle,List.length_singleton,List.length_append,List.length_reverse] at hlen
    have hne : i ≠ j := by intro h; subst j; omega
    by_cases hi : U i = []
    · have hv : (V i).length = 1 := by simp [hi] at hlen; exact hlen.symm
      have hr : rightSmall U V N r (N i % r) := ⟨i,rfl,hi,hv⟩
      have hr' : rightSmall U V N r (N j % r) := he ▸ hr
      obtain ⟨b,hb'⟩ := List.length_eq_one_iff.mp hv
      have hb : a = b := by have h := hright i hr; simpa [hsingle,hb'] using h
      subst b
      have hj := (hright j hr').symm.trans hhead
      have hpr : comp (V i) (V j) := by
        rw [hb']; cases h : V j with
        | nil => simp [h] at hj
        | cons b l =>
          have he' : b = a := by simpa [h] using hj
          subst b
          exact Or.inl ⟨l,rfl⟩
      have hpl : comp (U i).reverse (U j).reverse := by rw [hi,List.reverse_nil]; exact Or.inl (pref_nil _)
      exact lower_collision hud hfree U V N hn hc hinj hm hne (Nat.le_of_lt hlt) he (Or.inl hi) hpl hpr
    · have hpos := List.length_pos_iff.mpr hi
      have hv : V i = [] := List.length_eq_zero_iff.mp (by omega)
      have hu : (U i).length = 1 := by omega
      have hl : leftSmall U V N r (N i % r) := ⟨i,rfl,hu,hv⟩
      have hl' : leftSmall U V N r (N j % r) := he ▸ hl
      obtain ⟨b,hb'⟩ := List.length_eq_one_iff.mp hu
      have hb : a = b := by have h := hleft i hl; simpa [hsingle,hb'] using h
      subst b
      have hj := (hleft j hl').symm.trans hhead
      have hpl : comp (U i).reverse (U j).reverse := by
        rw [hb',List.reverse_singleton]; cases h : (U j).reverse with
        | nil => simp [h] at hj
        | cons b l =>
          have he' : b = a := by simpa [h] using hj
          subst b
          exact Or.inl ⟨l,rfl⟩
      have hpr : comp (V i) (V j) := by rw [hv]; exact Or.inl (pref_nil _)
      exact lower_collision hud hfree U V N hn hc hinj hm hne (Nat.le_of_lt hlt) he (Or.inr hv) hpl hpr


theorem weave_begins {A : Type} {h q : Nat} {t : List A} (hh : 0 < h) :
    pref [none] (weave h q t) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hh)
  cases t with
  | nil =>
    rw [weave,hk]
    change pref [none] (List.replicate (k+1+q) none)
    have he : k+1+q = (k+q)+1 := by omega
    rw [he,List.replicate_succ]
    exact pref_app [none] _
  | cons a t =>
    rw [weave,hk]
    change pref [none] ((List.replicate (k+1) none : W A) ++ some a :: (pure q ++ t.map some))
    rw [List.replicate_succ,List.cons_append]
    exact pref_app [none] _

/-- The non-marker version: all words have a positive run and some free
context. Their ranks are completely unrestricted. -/
theorem periodic_pack_no_marker {A I : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (run (U i) (N i) (V i)))
    (hinj : ∀ i j,run (U i) (N i) (V i) = run (U j) (N j) (V j) → i = j)
    (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) (B : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ B) :
    ∃ P : I → W A, (∀ i,(P i).Perm (run (U i) (N i) (V i))) ∧
      (∀ i j,i ≠ j → ¬ comp (P i) (P j)) ∧ (∀ i a,¬ comp (P i) [some a]) ∧
      (∀ i,pref [none] (P i)) := by
  obtain ⟨T,hT,hsep⟩ := rank_pack hud hfree U V N hn hc hinj B hb
  have hnon := context_nonempty U V T hT hctx
  refine ⟨fun i => weave (N i) 0 (T i),?_,?_,?_,?_⟩
  · intro i; exact weave_run_perm (Nat.add_zero _) (hT i)
  · intro i j hne hcomp
    rcases Nat.lt_trichotomy (N i) (N j) with h | h | h
    · exact weave_diff_h h (hnon i) (hnon j) hcomp
    · exact hsep i j hne h (weave_equal_rank (hnon i) (hnon j) (by simpa [h] using hcomp))
    · exact weave_diff_h h (hnon j) (hnon i) (comp_symm hcomp)
  · intro i; exact weave_avoid_free (hn i) (hnon i)
  · intro i; exact weave_begins (hn i)

/-- The marker version retains the literal pure power, including when
arbitrarily many distinct ranks lie in the same residue class. -/
theorem periodic_pack_marker {A I : Type} {C : Code A} (hud : UD C) (hfree : ∀ a,C [some a])
    (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (run (U i) (N i) (V i)))
    (hinj : ∀ i j,run (U i) (N i) (V i) = run (U j) (N j) (V j) → i = j)
    (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) {r : Nat} (hr : 0 < r) (hm : C (pure r))
    (B : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ B) :
    ∃ P : I → W A, (∀ i,(P i).Perm (run (U i) (N i) (V i))) ∧
      (∀ i j,i ≠ j → ¬ comp (P i) (P j)) ∧
      (∀ i a,¬ comp (P i) [some a]) ∧ (∀ i,¬ comp (P i) (pure r)) ∧
      (∀ i,pref [none] (P i)) := by
  obtain ⟨T,hT,hsep,hshort⟩ := marker_rank_pack hud hfree U V N hn hc hinj hctx hm B hb
  have hnon := context_nonempty U V T hT hctx
  let H (i : I) := N i % r
  let Q (i : I) := N i - H i
  have hH (i : I) : 0 < H i := Nat.pos_of_ne_zero (nonzero_residue hud hfree (hn i) (hctx i) (hc i) hm)
  have hHr (i : I) : H i < r := Nat.mod_lt _ hr
  have heq (i : I) : H i + Q i = N i := Nat.add_sub_of_le (Nat.mod_le _ _)
  refine ⟨fun i => weave (H i) (Q i) (T i),?_,?_,?_,?_,?_⟩
  · intro i; exact weave_run_perm (heq i) (hT i)
  · have aux (i j : I) (h : H i = H j) (hlt : N i < N j)
        (hcomp : comp (weave (H i) (Q i) (T i)) (weave (H j) (Q j) (T j))) : False := by
      have hq : Q i < Q j := by have hi := heq i; have hj := heq j; omega
      rw [← h] at hcomp
      obtain ⟨a,hs,hh⟩ := weave_shorter_block hq (hnon i) (hnon j) hcomp
      exact hshort i j a hlt h hs hh
    intro i j hne hcomp
    change comp (weave (H i) (Q i) (T i)) (weave (H j) (Q j) (T j)) at hcomp
    rcases Nat.lt_trichotomy (H i) (H j) with h | h | h
    · exact weave_diff_h h (hnon i) (hnon j) hcomp
    · rcases Nat.lt_trichotomy (N i) (N j) with hn' | hn' | hn'
      · exact aux i j h hn' hcomp
      · have hq : Q i = Q j := by have hi := heq i; have hj := heq j; omega
        rw [← h,← hq] at hcomp
        exact hsep i j hne hn' (weave_equal_rank (hnon i) (hnon j) hcomp)
      · exact aux j i h.symm hn' (comp_symm hcomp)
    · exact weave_diff_h h (hnon j) (hnon i) (comp_symm hcomp)
  · intro i; exact weave_avoid_free (hH i) (hnon i)
  · intro i; exact weave_avoid_marker (hHr i) (hnon i)
  · intro i; exact weave_begins (hH i)


-- The literal bridge does not assume that a hole is a single letter.
-- Any nonempty prefix dictionary of macro-words can serve as the alphabet.
def expand {A B : Type} (e : A → List B) (s : List A) : List B := s.flatMap e

theorem pref_iff {A : Type} {x y : List A} : pref x y ↔ x <+: y := by
  constructor
  · rintro ⟨t,rfl⟩; exact List.prefix_append _ _
  · intro h; exact ⟨_,(List.prefix_iff_eq_append.mp h).symm⟩

theorem comp_common {A : Type} {x y z : List A} (hx : pref x z) (hy : pref y z) : comp x y := by
  rcases List.prefix_or_prefix_of_prefix (pref_iff.mp hx) (pref_iff.mp hy) with h | h
  · exact Or.inl (pref_iff.mpr h)
  · exact Or.inr (pref_iff.mpr h)

theorem expand_prefix_reflect {A B : Type} (e : A → List B)
    (hn : ∀ a,e a ≠ []) (hs : ∀ a b,comp (e a) (e b) → a = b)
    (x y : List A) (hp : pref (expand e x) (expand e y)) : pref x y := by
  induction x generalizing y with
  | nil => exact pref_nil _
  | cons a x ih =>
    cases y with
    | nil =>
      obtain ⟨t,ht⟩ := hp
      have he : e a = [] := by
        simp [expand] at ht
        exact ht.1
      exact False.elim (hn a he)
    | cons b y =>
      change pref (e a ++ expand e x) (e b ++ expand e y) at hp
      have hab := hs a b (comp_common (pref_trans (pref_app _ _) hp) (pref_app _ _))
      subst b
      obtain ⟨t,ht⟩ := ih y (pref_cancel hp)
      exact ⟨t,by simp [ht]⟩

theorem expand_comp_reflect {A B : Type} (e : A → List B)
    (hn : ∀ a,e a ≠ []) (hs : ∀ a b,comp (e a) (e b) → a = b)
    {x y : List A} (hp : comp (expand e x) (expand e y)) : comp x y :=
  hp.elim (fun h => Or.inl (expand_prefix_reflect e hn hs x y h))
    (fun h => Or.inr (expand_prefix_reflect e hn hs y x h))

theorem expand_inj {A B : Type} (e : A → List B)
    (hn : ∀ a,e a ≠ []) (hs : ∀ a b,comp (e a) (e b) → a = b)
    {x y : List A} (he : expand e x = expand e y) : x = y := by
  have hx : pref x y := expand_prefix_reflect e hn hs x y ⟨[],by simpa using he.symm⟩
  have hy : pref y x := expand_prefix_reflect e hn hs y x ⟨[],by simpa using he⟩
  exact (pref_iff.mp hx).eq_of_length (Nat.le_antisymm (pref_iff.mp hx).length_le (pref_iff.mp hy).length_le)

theorem expand_flatten {A B : Type} (e : A → List B) (xs : List (List A)) :
    (xs.map (expand e)).flatten = expand e xs.flatten := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change expand e x ++ (xs.map (expand e)).flatten = expand e (x ++ xs.flatten)
    rw [ih]
    exact List.flatMap_append.symm

def LiteralUD {B : Type} (C : List B → Prop) : Prop :=
  ∀ xs ys : List (List B), (∀ w ∈ xs,C w) → (∀ w ∈ ys,C w) → xs.flatten = ys.flatten → xs = ys

theorem macro_ud {A B : Type} {C : List B → Prop} (hud : LiteralUD C) (e : Option A → List B)
    (hn : ∀ a,e a ≠ []) (hs : ∀ a b,comp (e a) (e b) → a = b) :
    UD (fun w => C (expand e w)) := by
  intro xs ys hx hy he
  have hg (zs : List (W A)) (hz : Good (fun w => C (expand e w)) zs) : ∀ w ∈ zs.map (expand e),C w := by
    intro w hw; obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hw; exact hz v hv
  have hl := hud _ _ (hg xs hx) (hg ys hy) (by rw [expand_flatten,expand_flatten,he])
  induction xs generalizing ys with
  | nil => simpa using hl.symm
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.map_cons,List.cons.injEq] at hl
      have hxy := expand_inj e hn hs hl.1
      have htail := ih ys (fun w hw => hx w (List.mem_cons_of_mem _ hw))
        (fun w hw => hy w (List.mem_cons_of_mem _ hw)) (by simp [hxy] at he; exact he) hl.2
      simp [hxy,htail]

/-- A fully literal, arbitrary-alphabet, exact Parikh theorem.  The high
words consist of a positive power of a hole macro-word between products
of free dictionary words. All free dictionary words are retained. -/
theorem periodic_literal_no_marker {A B I : Type} {C : List B → Prop} (hud : LiteralUD C)
    (e : Option A → List B) (hne : ∀ a,e a ≠ []) (hcode : ∀ a b,comp (e a) (e b) → a = b)
    (hfree : ∀ a,C (e (some a))) (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (expand e (run (U i) (N i) (V i))))
    (hinj : ∀ i j,expand e (run (U i) (N i) (V i)) = expand e (run (U j) (N j) (V j)) → i = j)
    (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) (M : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ M) :
    ∃ P : I → List B, (∀ i,(P i).Perm (expand e (run (U i) (N i) (V i)))) ∧
      (∀ i j,i ≠ j → ¬ comp (P i) (P j)) ∧ (∀ i a,¬ comp (P i) (e (some a))) ∧
      (∀ i,pref (e none) (P i)) := by
  obtain ⟨Q,hQ,hsep,hF,hfirst⟩ := periodic_pack_no_marker (macro_ud hud e hne hcode)
    (fun a => by simpa [expand] using hfree a) U V N hn hc
    (fun i j he => hinj i j (congrArg (expand e) he)) hctx M hb
  refine ⟨fun i => expand e (Q i),fun i => (hQ i).flatMap_right e,?_,?_,?_⟩
  · intro i j hn' h; exact hsep i j hn' (expand_comp_reflect e hne hcode h)
  · intro i a h
    have h' : comp (Q i) [some a] := expand_comp_reflect e hne hcode (by simpa [expand] using h)
    exact hF i a h'
  · intro i
    obtain ⟨t,ht⟩ := hfirst i
    exact ⟨expand e t,by simp [ht,expand]⟩

/-- Literal retained-marker version, with both UD and prefix relations
on unencoded words. -/
theorem periodic_literal_marker {A B I : Type} {C : List B → Prop} (hud : LiteralUD C)
    (e : Option A → List B) (hne : ∀ a,e a ≠ []) (hcode : ∀ a b,comp (e a) (e b) → a = b)
    (hfree : ∀ a,C (e (some a))) (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (expand e (run (U i) (N i) (V i))))
    (hinj : ∀ i j,expand e (run (U i) (N i) (V i)) = expand e (run (U j) (N j) (V j)) → i = j)
    (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) {r : Nat} (hr : 0 < r) (hm : C (expand e (pure r)))
    (M : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ M) :
    ∃ P : I → List B, (∀ i,(P i).Perm (expand e (run (U i) (N i) (V i)))) ∧
      (∀ i j,i ≠ j → ¬ comp (P i) (P j)) ∧ (∀ i a,¬ comp (P i) (e (some a))) ∧
      (∀ i,¬ comp (P i) (expand e (pure r))) ∧ (∀ i,pref (e none) (P i)) := by
  obtain ⟨Q,hQ,hsep,hF,hmarker,hfirst⟩ := periodic_pack_marker (macro_ud hud e hne hcode)
    (fun a => by simpa [expand] using hfree a) U V N hn hc
    (fun i j he => hinj i j (congrArg (expand e) he)) hctx hr hm M hb
  refine ⟨fun i => expand e (Q i),fun i => (hQ i).flatMap_right e,?_,?_,?_,?_⟩
  · intro i j hn' h; exact hsep i j hn' (expand_comp_reflect e hne hcode h)
  · intro i a h
    have h' : comp (Q i) [some a] := expand_comp_reflect e hne hcode (by simpa [expand] using h)
    exact hF i a h'
  · intro i h; exact hmarker i (expand_comp_reflect e hne hcode h)
  · intro i
    obtain ⟨t,ht⟩ := hfirst i
    exact ⟨expand e t,by simp [ht,expand]⟩


-- Multiple mutually incomparable bases.  A base may itself contain many
-- literal letters and need not be a primitive word.
def dictionary {A B J : Type} (F : A → List B) (K : J → List B) (j : J) : Option A → List B
  | none => K j
  | some a => F a

theorem dictionary_nonempty {A B J : Type} (F : A → List B) (K : J → List B)
    (hf : ∀ a,F a ≠ []) (hk : ∀ j,K j ≠ []) (j : J) : ∀ a,dictionary F K j a ≠ [] := by
  intro a; cases a with
  | none => exact hk j
  | some a => exact hf a

theorem dictionary_prefix {A B J : Type} (F : A → List B) (K : J → List B)
    (hf : ∀ a b,comp (F a) (F b) → a = b) (hd : ∀ j a,¬ comp (K j) (F a)) (j : J) :
    ∀ a b,comp (dictionary F K j a) (dictionary F K j b) → a = b := by
  intro a b h
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some b => exact False.elim (hd j b h)
  | some a =>
    cases b with
    | none => exact False.elim (hd j a (comp_symm h))
    | some b => exact congrArg some (hf a b h)

def powWord {A B J : Type} (F : A → List B) (K : J → List B) (j : J) (r : Nat) : List B :=
  expand (dictionary F K j) (pure r)

theorem powWord_prefix {A B J : Type} (F : A → List B) (K : J → List B) (j : J) {r : Nat} (hr : 0 < r) :
    pref (K j) (powWord F K j r) := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hr)
  rw [hk,powWord,pure,List.replicate_succ]
  exact pref_app _ _

theorem prefix_separate {A : Type} {k l x y : List A} (hk : pref k x) (hl : pref l y)
    (hne : ¬ comp k l) : ¬ comp x y := by
  intro h; apply hne
  exact h.elim (fun h => comp_common (pref_trans hk h) hl)
    (fun h => comp_common hk (pref_trans hl h))

/-- Multiple base theorem: arbitrary mix of hole bases and ranks, optional
retained pure marker for each base, literal source UD.  `I` indexes all
nonpure high words; `mark j` specifies the optional pure power at base j.
The output contains one literal word per high index, retaining all F and
all markers, and all words are pairwise prefix-incomparable. -/
theorem periodic_families {A B I J : Type} {C : List B → Prop} (hud : LiteralUD C)
    (F : A → List B) (K : J → List B) (hFnon : ∀ a,F a ≠ []) (hKnon : ∀ j,K j ≠ [])
    (hF : ∀ a b,comp (F a) (F b) → a = b) (hK : ∀ j k,comp (K j) (K k) → j = k)
    (hFK : ∀ j a,¬ comp (K j) (F a)) (hfree : ∀ a,C (F a))
    (base : I → J) (U V : I → List A) (N : I → Nat) (hn : ∀ i,0 < N i)
    (hc : ∀ i,C (expand (dictionary F K (base i)) (run (U i) (N i) (V i))))
    (hinj : ∀ i j,expand (dictionary F K (base i)) (run (U i) (N i) (V i)) =
      expand (dictionary F K (base j)) (run (U j) (N j) (V j)) → i = j)
    (hctx : ∀ i,U i ≠ [] ∨ V i ≠ []) (mark : J → Option Nat)
    (hm : ∀ j r,mark j = some r → 0 < r ∧ C (powWord F K j r))
    (M : Nat) (hb : ∀ i,(U i).length + (V i).length ≤ M) :
    ∃ P : I → List B,
      (∀ i,(P i).Perm (expand (dictionary F K (base i)) (run (U i) (N i) (V i)))) ∧
      (∀ i j,i ≠ j → ¬ comp (P i) (P j)) ∧ (∀ i a,¬ comp (P i) (F a)) ∧
      (∀ i j r,mark j = some r → ¬ comp (P i) (powWord F K j r)) ∧
      (∀ j r a,mark j = some r → ¬ comp (powWord F K j r) (F a)) ∧
      (∀ j k r s,mark j = some r → mark k = some s →
        comp (powWord F K j r) (powWord F K k s) → j = k ∧ r = s) := by
  classical
  let L (j : J) := {i : I // base i = j}
  have localPack (j : J) : ∃ P : L j → List B,
      (∀ i,(P i).Perm (expand (dictionary F K j) (run (U i.val) (N i.val) (V i.val)))) ∧
      (∀ i k,i ≠ k → ¬ comp (P i) (P k)) ∧ (∀ i a,¬ comp (P i) (F a)) ∧
      (∀ r,mark j = some r → ∀ i,¬ comp (P i) (powWord F K j r)) ∧ (∀ i,pref (K j) (P i)) := by
    let e := dictionary F K j
    have heN := dictionary_nonempty F K hFnon hKnon j
    have heP := dictionary_prefix F K hF hFK j
    have hC (i : L j) : C (expand e (run (U i.val) (N i.val) (V i.val))) := by
      simpa [e,i.property] using hc i.val
    have hI (i k : L j) (he : expand e (run (U i.val) (N i.val) (V i.val)) =
        expand e (run (U k.val) (N k.val) (V k.val))) : i = k := by
      apply Subtype.ext; apply hinj; simpa [e,i.property,k.property] using he
    cases hmark : mark j with
    | none =>
      obtain ⟨P,hP,hsep,hF',hpref⟩ := periodic_literal_no_marker hud e heN heP hfree
        (fun i : L j => U i.val) (fun i => V i.val) (fun i => N i.val) (fun i => hn i.val)
        hC hI (fun i => hctx i.val) M (fun i => hb i.val)
      exact ⟨P,hP,hsep,hF',fun r h => by simp at h,hpref⟩
    | some r =>
      have hr := hm j r hmark
      obtain ⟨P,hP,hsep,hF',hm',hpref⟩ := periodic_literal_marker hud e heN heP hfree
        (fun i : L j => U i.val) (fun i => V i.val) (fun i => N i.val) (fun i => hn i.val)
        hC hI (fun i => hctx i.val) hr.1 hr.2 M (fun i => hb i.val)
      refine ⟨P,hP,hsep,hF',?_,hpref⟩
      intro s hs i
      have he : r = s := Option.some.inj hs
      subst s; exact hm' i
  let Pj (j : J) := Classical.choose (localPack j)
  have hs (j : J) := Classical.choose_spec (localPack j)
  let P (i : I) := Pj (base i) ⟨i,rfl⟩
  have hp (i : I) : pref (K (base i)) (P i) := (hs (base i)).2.2.2.2 ⟨i,rfl⟩
  refine ⟨P,fun i => (hs (base i)).1 ⟨i,rfl⟩,?_,?_,?_,?_,?_⟩
  · intro i j hne
    by_cases h : base i = base j
    · have aux (k l : J) (i : L k) (j : L l) (he : k = l) (hne : i.val ≠ j.val) : ¬ comp (Pj k i) (Pj l j) := by
        subst l; exact (hs k).2.1 i j (fun h => hne (congrArg Subtype.val h))
      exact aux _ _ ⟨i,rfl⟩ ⟨j,rfl⟩ h hne
    · exact prefix_separate (hp i) (hp j) (fun he => h (hK _ _ he))
  · intro i a; exact (hs (base i)).2.2.1 ⟨i,rfl⟩ a
  · intro i j r hmark
    by_cases h : base i = j
    · subst j; exact (hs (base i)).2.2.2.1 r hmark ⟨i,rfl⟩
    · exact prefix_separate (hp i) (powWord_prefix F K j (hm j r hmark).1) (fun he => h (hK _ _ he))
  · intro j r a hmark
    exact prefix_separate (powWord_prefix F K j (hm j r hmark).1) (show pref (F a) (F a) from ⟨[],by simp⟩) (hFK j a)
  · intro j k r s hj hk hc'
    have hpj := powWord_prefix F K j (hm j r hj).1
    have hpk := powWord_prefix F K k (hm k s hk).1
    have he : j = k := hK j k (hc'.elim (fun h => comp_common (pref_trans hpj h) hpk)
      (fun h => comp_common hpj (pref_trans hpk h)))
    subst k; exact ⟨rfl,Option.some.inj (hj.symm.trans hk)⟩


theorem pure_power_unique {A : Type} {C : Code A} (hud : UD C) {r s : Nat}
    (hr : C (pure r)) (hs : C (pure s)) : r = s := by
  have h := hud [pure r,pure s] [pure s,pure r]
    (by simpa [Good] using And.intro hr hs) (by simpa [Good] using And.intro hs hr)
    (by simp only [List.flatten_cons,List.flatten_nil,List.append_nil,pure_add,Nat.add_comm])
  have he : (pure r : W A) = pure s := by simpa using congrArg List.head? h
  simpa [pure] using congrArg List.length he

def contribution (k : Nat) (w : List Bool) : Nat := if w.length = k then 2^(w.count true) else 0

theorem perm_contribution {x y : List Bool} (h : x.Perm y) (k : Nat) : contribution k x = contribution k y := by
  simp [contribution,h.length_eq,h.count_eq true]

/-- The actual weight-2 profile and number of words, not only a polynomial
proxy. Distinct indices with prefix-incomparable outputs enumerate a code
without duplicates. Fixing the free words and markers is a special case. -/
theorem profile_transport {I : Type} (src out : I → List Bool) (ids : List I)
    (hp : ∀ i,(out i).Perm (src i)) (hs : ∀ i j,i ≠ j → ¬ comp (out i) (out j))
    (hd : ids.Nodup) :
    (ids.map out).length = (ids.map src).length ∧ (ids.map out).Nodup ∧
      (∀ k,((ids.map out).map (contribution k)).sum = ((ids.map src).map (contribution k)).sum) := by
  have hinj : ∀ i j,out i = out j → i = j := by
    intro i j he
    classical
    by_cases hn : i = j
    · exact hn
    · exact False.elim (hs i j hn (Or.inl ⟨[],by simpa using he.symm⟩))
  refine ⟨by simp,?_,?_⟩
  · induction ids with
    | nil => simp
    | cons i ids ih =>
      rw [List.nodup_cons] at hd
      simp only [List.map_cons,List.nodup_cons]
      constructor
      · intro he; obtain ⟨j,hj,hij⟩ := List.mem_map.mp he
        exact hd.1 ((hinj j i hij) ▸ hj)
      · exact ih hd.2
  · intro k
    rw [List.map_map,List.map_map]
    have he : (ids.map (contribution k ∘ out)) = (ids.map (contribution k ∘ src)) := by
      apply List.map_eq_map_iff.mpr
      intro i _; exact perm_contribution (hp i) k
    rw [he]

end PeriodicCore4
#print axioms PeriodicCore4.periodic_pack_no_marker
#print axioms PeriodicCore4.periodic_pack_marker
#print axioms PeriodicCore4.periodic_literal_no_marker
#print axioms PeriodicCore4.periodic_literal_marker
#print axioms PeriodicCore4.periodic_families
#print axioms PeriodicCore4.pure_power_unique
#print axioms PeriodicCore4.profile_transport
